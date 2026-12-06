# Project 19: IAM Least Privilege Deep Dive

> Status: 🔲 Planned · Track: Security Operations

## Objective

Move from admin-everywhere to role-based, least-privilege access with guardrails that hold even
when a policy is too broad.

AWS Organizations and IAM Identity Center are **not available on the AWS Free plan**, so the main
build is single-account IAM. Multi-account work is an optional Paid plan extension.

## Tasks

### Roles instead of users (Free plan)
- [ ] Roles `ReadOnly`, `NetworkAdmin`, `SecurityAuditor` with trust policies that require MFA
      (`aws:MultiFactorAuthPresent`) to assume
- [ ] Named CLI profiles that assume roles (`role_arn`, `mfa_serial`); no admin access keys in daily use
- [ ] Short session durations and session tags

### Guardrails (Free plan)
- [ ] Permission boundary that lets a developer create roles without escalating privilege
- [ ] Tag-based access control (ABAC) on EC2 by `Project` tag
- [ ] Region restriction with an explicit deny on `aws:RequestedRegion` in an identity policy
- [ ] Validate every policy with `aws accessanalyzer validate-policy`
- [ ] Test with the IAM policy simulator (`aws iam simulate-principal-policy`)

### Attack path (Free plan)
- [ ] Privilege escalation demo: `iam:PassRole` + `ec2:RunInstances` → admin role on an instance
- [ ] Block it with a permission boundary and a `iam:PassedToService` condition
- [ ] Credential report and last-accessed data: remove unused users, keys and permissions

### Paid plan extension (optional)
- [ ] AWS Organizations with OUs, SCPs (deny leaving org, deny disabling CloudTrail, Region lock)
- [ ] IAM Identity Center permission sets and `aws sso login`
- [ ] Access Analyzer unused-access and external-access analyzers

## Skills

IAM roles and trust policies, permission boundaries, ABAC, privilege escalation paths
