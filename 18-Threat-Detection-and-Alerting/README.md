# Project 18: Threat Detection and Alerting

> Status: 🔲 Planned · Track: Security Operations

## Objective

Detect suspicious activity in the AWS account in near real time.

GuardDuty, Security Hub and Detective are **not available on the AWS Free plan**, so the main build
uses services the Free plan includes: **CloudTrail + EventBridge + CloudWatch + AWS Config + SNS**.
This is detection engineering by hand, which shows more skill than turning on a managed detector.

## Design

```mermaid
flowchart LR
    CT[CloudTrail events] --> EB["EventBridge rules<br/>(event patterns)"]
    CT --> CWL[CloudWatch Logs]
    CWL --> MF["Metric filters → alarms"]
    CFG["AWS Config rules"] --> EB
    EB --> SNS["SNS → email"]
    MF --> SNS
```

## Detections to build

| # | Detection | Source | MITRE ATT&CK |
|---|---|---|---|
| 1 | Root user console login | CloudTrail `ConsoleLogin`, `userIdentity.type = Root` | T1078.004 |
| 2 | Console login without MFA | CloudTrail `ConsoleLogin`, `MFAUsed = No` | T1078 |
| 3 | Access key created | `iam:CreateAccessKey` | T1098.001 |
| 4 | IAM policy attached / admin granted | `AttachUserPolicy`, `PutUserPolicy` | T1098 |
| 5 | Security group opened to 0.0.0.0/0 | `AuthorizeSecurityGroupIngress` | T1562.007 |
| 6 | CloudTrail stopped or deleted | `StopLogging`, `DeleteTrail` | T1562.008 |
| 7 | Burst of `AccessDenied` from one principal | CloudWatch Logs metric filter | T1580 (discovery) |
| 8 | S3 bucket made public | Config `s3-bucket-public-read-prohibited` | T1530 |
| 9 | Login from unexpected country | CloudWatch Logs Insights query on `sourceIPAddress` | T1078 |

## Tasks

- [ ] EventBridge rule per detection 1–6 with an event pattern JSON (saved in `rules/`)
- [ ] CloudWatch metric filter + alarm for detection 7
- [ ] Config rule → EventBridge for detection 8
- [ ] Saved Logs Insights queries for hunting (detection 9 and others)
- [ ] Simulate each detection safely and screenshot the alert email
- [ ] Triage notes per detection: what, why it matters, false positives, response

### Paid plan extension (optional)
- [ ] Enable GuardDuty, Security Hub, Inspector, Detective and compare coverage with the hand-built rules

## Skills

Detection engineering, event pattern writing, alert triage, MITRE ATT&CK mapping
