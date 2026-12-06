#!/usr/bin/env bash
# Project 01: remove the resources the apply script created.
# Password policy, S3 Block Public Access and EBS encryption are intentionally KEPT.
set -uo pipefail

export AWS_PROFILE="${AWS_PROFILE:-lab}"
AWS_REGION="${AWS_REGION:-ap-southeast-1}"
ADMIN_USER="lab-admin"
ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
FORCE_MFA_ARN="arn:aws:iam::${ACCOUNT_ID}:policy/ForceMFA"

read -r -p "This removes the Admins group, ForceMFA policy, analyzer and budget. Continue? [y/N] " ans
[[ "${ans}" == "y" || "${ans}" == "Y" ]] || exit 0

echo "Make sure ${ADMIN_USER} has AdministratorAccess attached directly before removing the group,"
echo "or you will lock yourself out."
read -r -p "Confirmed? [y/N] " ans2
[[ "${ans2}" == "y" || "${ans2}" == "Y" ]] || exit 0

aws budgets delete-budget --account-id "${ACCOUNT_ID}" --budget-name lab-monthly-budget
aws accessanalyzer delete-analyzer --analyzer-name account-analyzer --region "${AWS_REGION}" 2>/dev/null || true

aws iam remove-user-from-group --group-name Admins --user-name "${ADMIN_USER}"
aws iam detach-group-policy --group-name Admins --policy-arn arn:aws:iam::aws:policy/AdministratorAccess
aws iam detach-group-policy --group-name Admins --policy-arn "${FORCE_MFA_ARN}"
aws iam delete-group --group-name Admins
aws iam delete-policy --policy-arn "${FORCE_MFA_ARN}"

aws account delete-alternate-contact --alternate-contact-type SECURITY

echo "Cleanup done."
