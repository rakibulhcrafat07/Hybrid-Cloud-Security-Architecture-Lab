#!/usr/bin/env bash
# Project 01: apply the AWS account security baseline.
# Run as an IAM admin user (NOT root) after Steps 1 and 2 of the README.
set -euo pipefail

# ----- edit these -----
export AWS_PROFILE="${AWS_PROFILE:-lab}"
AWS_REGION="${AWS_REGION:-ap-southeast-1}"
ADMIN_USER="lab-admin"
ALERT_EMAIL="you@example.com"
SEC_CONTACT_NAME="Your Name"
SEC_CONTACT_TITLE="Security Contact"
SEC_CONTACT_PHONE="+8801XXXXXXXXX"
# ----------------------

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
POLICY_DIR="${SCRIPT_DIR}/../policies"
ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
CALLER_ARN="$(aws sts get-caller-identity --query Arn --output text)"

if [[ "${CALLER_ARN}" == *":root" ]]; then
  echo "Refusing to run as root. Use an IAM admin user." >&2
  exit 1
fi

echo "Account: ${ACCOUNT_ID} | Caller: ${CALLER_ARN} | Region: ${AWS_REGION}"

echo "[1/8] Password policy"
aws iam update-account-password-policy \
  --minimum-password-length 14 \
  --require-symbols \
  --require-numbers \
  --require-uppercase-characters \
  --require-lowercase-characters \
  --allow-users-to-change-password \
  --max-password-age 90 \
  --password-reuse-prevention 24

echo "[2/8] ForceMFA managed policy"
FORCE_MFA_ARN="arn:aws:iam::${ACCOUNT_ID}:policy/ForceMFA"
if ! aws iam get-policy --policy-arn "${FORCE_MFA_ARN}" >/dev/null 2>&1; then
  aws iam create-policy \
    --policy-name ForceMFA \
    --description "Deny all actions except MFA self-setup until signed in with MFA" \
    --policy-document "file://${POLICY_DIR}/force-mfa-policy.json" >/dev/null
fi

echo "[3/8] Admins group"
aws iam get-group --group-name Admins >/dev/null 2>&1 || aws iam create-group --group-name Admins >/dev/null
aws iam attach-group-policy --group-name Admins --policy-arn arn:aws:iam::aws:policy/AdministratorAccess
aws iam attach-group-policy --group-name Admins --policy-arn "${FORCE_MFA_ARN}"
aws iam add-user-to-group --group-name Admins --user-name "${ADMIN_USER}"

echo "[4/8] S3 Block Public Access (account level)"
aws s3control put-public-access-block \
  --account-id "${ACCOUNT_ID}" \
  --public-access-block-configuration \
  BlockPublicAcls=true,IgnorePublicAcls=true,BlockPublicPolicy=true,RestrictPublicBuckets=true

echo "[5/8] EBS encryption by default (${AWS_REGION})"
aws ec2 enable-ebs-encryption-by-default --region "${AWS_REGION}" >/dev/null

echo "[6/8] IAM Access Analyzer (${AWS_REGION})"
# Policy validation works on the AWS Free plan; the account analyzer needs the Paid plan.
FINDINGS="$(aws accessanalyzer validate-policy \
  --policy-type IDENTITY_POLICY \
  --policy-document "file://${POLICY_DIR}/force-mfa-policy.json" \
  --region "${AWS_REGION}" \
  --query "length(findings[?findingType=='ERROR' || findingType=='SECURITY_WARNING'])" \
  --output text)"
echo "      ForceMFA policy validation: ${FINDINGS} error/security findings"
if ! aws accessanalyzer get-analyzer --analyzer-name account-analyzer --region "${AWS_REGION}" >/dev/null 2>&1; then
  if aws accessanalyzer create-analyzer \
       --analyzer-name account-analyzer \
       --type ACCOUNT \
       --region "${AWS_REGION}" >/dev/null 2>&1; then
    echo "      Account analyzer created"
  else
    echo "      Account analyzer not available on this account plan (Free plan) - skipped"
  fi
fi

echo "[7/8] Monthly budget"
TMP_NOTIF="$(mktemp)"
sed "s/REPLACE_WITH_YOUR_EMAIL/${ALERT_EMAIL}/g" "${POLICY_DIR}/budget-notifications.json" > "${TMP_NOTIF}"
if ! aws budgets describe-budget --account-id "${ACCOUNT_ID}" --budget-name lab-monthly-budget >/dev/null 2>&1; then
  aws budgets create-budget \
    --account-id "${ACCOUNT_ID}" \
    --budget "file://${POLICY_DIR}/budget.json" \
    --notifications-with-subscribers "file://${TMP_NOTIF}"
fi
rm -f "${TMP_NOTIF}"

echo "[8/8] Security alternate contact"
aws account put-alternate-contact \
  --alternate-contact-type SECURITY \
  --name "${SEC_CONTACT_NAME}" \
  --title "${SEC_CONTACT_TITLE}" \
  --email-address "${ALERT_EMAIL}" \
  --phone-number "${SEC_CONTACT_PHONE}"

echo
echo "Baseline applied."
echo "Next: in the console, detach the direct AdministratorAccess policy from ${ADMIN_USER}."
echo "Then run ./02-verify-baseline.sh"
