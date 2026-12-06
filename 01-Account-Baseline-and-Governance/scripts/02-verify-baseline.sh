#!/usr/bin/env bash
# Project 01: verify each baseline control and print PASS / FAIL.
# pass() only echoes and cannot fail, so "A && pass || fail" is safe here.
# shellcheck disable=SC2015
set -uo pipefail

export AWS_PROFILE="${AWS_PROFILE:-lab}"
AWS_REGION="${AWS_REGION:-ap-southeast-1}"
ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
FAILS=0

pass() { echo "[PASS] $1"; }
fail() { echo "[FAIL] $1"; FAILS=$((FAILS + 1)); }

# 1. Password policy
MINLEN="$(aws iam get-account-password-policy --query 'PasswordPolicy.MinimumPasswordLength' --output text 2>/dev/null || echo 0)"
[[ "${MINLEN}" -ge 14 ]] && pass "Password policy: min length ${MINLEN}" || fail "Password policy missing or min length < 14"

# 2. Root MFA and root access keys
ROOT_MFA="$(aws iam get-account-summary --query 'SummaryMap.AccountMFAEnabled' --output text)"
[[ "${ROOT_MFA}" == "1" ]] && pass "Root account MFA enabled" || fail "Root account MFA NOT enabled"

ROOT_KEYS="$(aws iam get-account-summary --query 'SummaryMap.AccountAccessKeysPresent' --output text)"
[[ "${ROOT_KEYS}" == "0" ]] && pass "Root account has no access keys" || fail "Root account HAS access keys"

# 3. S3 Block Public Access
BPA="$(aws s3control get-public-access-block --account-id "${ACCOUNT_ID}" \
  --query 'PublicAccessBlockConfiguration.[BlockPublicAcls,IgnorePublicAcls,BlockPublicPolicy,RestrictPublicBuckets]' \
  --output text 2>/dev/null || echo "")"
[[ "$(echo "${BPA}" | tr '\t' '\n' | grep -c True)" -eq 4 ]] \
  && pass "S3 Block Public Access: all 4 settings on" || fail "S3 Block Public Access incomplete: ${BPA:-not set}"

# 4. EBS default encryption
EBS="$(aws ec2 get-ebs-encryption-by-default --region "${AWS_REGION}" --query EbsEncryptionByDefault --output text)"
[[ "${EBS}" == "True" ]] && pass "EBS encryption by default (${AWS_REGION})" || fail "EBS encryption by default OFF (${AWS_REGION})"

# 5. Access Analyzer: policy validation (Free plan) + account analyzer (Paid plan only, informational)
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
VF="$(aws accessanalyzer validate-policy --policy-type IDENTITY_POLICY \
  --policy-document "file://${SCRIPT_DIR}/../policies/force-mfa-policy.json" --region "${AWS_REGION}" \
  --query "length(findings[?findingType=='ERROR' || findingType=='SECURITY_WARNING'])" --output text 2>/dev/null || echo "ERR")"
[[ "${VF}" == "0" ]] && pass "ForceMFA policy validates with no errors or security warnings" || fail "ForceMFA policy validation: ${VF}"

AA="$(aws accessanalyzer list-analyzers --region "${AWS_REGION}" \
  --query "analyzers[?status=='ACTIVE'].name | [0]" --output text 2>/dev/null)"
if [[ -n "${AA}" && "${AA}" != "None" ]]; then
  pass "Access Analyzer active: ${AA}"
else
  echo "[INFO] No account analyzer (expected on the AWS Free plan)"
fi

# 6. Budget
aws budgets describe-budget --account-id "${ACCOUNT_ID}" --budget-name lab-monthly-budget >/dev/null 2>&1 \
  && pass "Budget exists: lab-monthly-budget" || fail "Budget lab-monthly-budget not found"

# 7. Security alternate contact
aws account get-alternate-contact --alternate-contact-type SECURITY >/dev/null 2>&1 \
  && pass "Security alternate contact set" || fail "Security alternate contact not set"

echo
if [[ "${FAILS}" -eq 0 ]]; then
  echo "All checks passed."
else
  echo "${FAILS} check(s) failed."
  exit 1
fi
