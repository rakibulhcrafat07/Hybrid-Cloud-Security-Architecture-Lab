# Project 17: Centralized Logging with CloudTrail and AWS Config

> Status: 🔲 Planned · Track: Security Operations

## Objective

Build a tamper-resistant log archive and continuous compliance checks that the detection and
response projects depend on.

## Tasks

### CloudTrail
- [ ] Multi-Region trail, management events, log file validation on
- [ ] Dedicated S3 log bucket: versioning, SSE-KMS, Object Lock (governance mode), deny-delete policy
- [ ] Trail → CloudWatch Logs
- [ ] Metric filters + alarms: root login, console login without MFA, IAM policy change,
      SG change, CloudTrail stopped
- [ ] Validate log integrity with `aws cloudtrail validate-logs`

### AWS Config
- [ ] Recorder for all supported resources, delivery to the log bucket
- [ ] Managed rules: `restricted-ssh`, `s3-bucket-public-read-prohibited`, `encrypted-volumes`,
      `root-account-mfa-enabled`, `iam-password-policy`, `cloudtrail-enabled`
- [ ] Conformance pack: Operational Best Practices for CIS AWS Foundations
- [ ] Auto-remediation with SSM Automation for one rule

### Analysis
- [ ] Athena table over CloudTrail logs, queries for who-did-what

## Skills

Audit logging, log integrity, detective controls, compliance as code, Athena log analysis
