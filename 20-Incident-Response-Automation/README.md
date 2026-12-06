# Project 20: Incident Response Automation

> Status: 🔲 Planned · Track: Security Operations

## Objective

Write IR playbooks for common AWS incidents and automate the first containment steps, triggered
by the detections from Project 18. Everything here runs on the AWS Free plan
(EventBridge, Lambda, Systems Manager, SNS).

## Playbooks

| Scenario | Trigger (Project 18) | Automated containment |
|---|---|---|
| Leaked IAM access key | `CreateAccessKey` by an unexpected principal, or burst of `AccessDenied` | Deactivate key, attach deny-all policy, notify |
| Compromised EC2 | Wazuh agent alert / unusual outbound traffic in VPC Flow Logs | Swap to isolation SG, snapshot EBS, tag `quarantine` |
| Public S3 bucket | Config rule non-compliant | Re-apply Block Public Access, notify |
| SG opened to the world | `AuthorizeSecurityGroupIngress` with 0.0.0.0/0 | Revoke the rule, notify |
| Root user login | EventBridge rule on `ConsoleLogin` by root | Notify immediately |

## Design

```mermaid
flowchart LR
    CT["CloudTrail / Config event"] --> EB[EventBridge rule]
    EB --> L["Lambda / SSM Automation<br/>containment"]
    EB --> SNS["SNS → email"]
    L --> ACT["Revoke · isolate · snapshot · tag"]
```

## Tasks

- [ ] Isolation security group (no inbound, no outbound)
- [ ] EventBridge rules reused from Project 18, targets added
- [ ] Containment with SSM Automation runbooks (no-code option) and one Lambda version
- [ ] Forensic snapshot + memory capture procedure for EC2
- [ ] Run each playbook end to end and record timings
- [ ] Post-incident report template

### Paid plan extension (optional)
- [ ] Trigger the same playbooks from GuardDuty findings

## Skills

Cloud IR, event-driven automation, evidence preservation, playbook writing
