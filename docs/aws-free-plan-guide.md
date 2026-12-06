# Running This Lab on the AWS Free Plan

This lab is designed to run on the **AWS Free plan** (new accounts created after 15 July 2025).

## Free plan rules that matter here

| Rule | What it means for the lab |
|---|---|
| $100 credit at sign-up, up to $100 more for completing console activities | Anything not "always free" spends credits |
| Plan ends after **6 months or when credits run out**, whichever is first | Finish the AWS projects inside that window |
| After it ends the account is suspended; data is kept 90 days, then deleted unless you upgrade | Keep everything in this repo: scripts, templates, screenshots, notes |
| No charges unless you upgrade to the Paid plan | Services outside the Free plan list are blocked, not billed |
| Some services are not available on the Free plan | Replaced with alternatives below |

Source: [AWS Free Tier](https://aws.amazon.com/free/), [Supported services for the new sign-up](https://docs.aws.amazon.com/accounts/latest/reference/supported-services-sign-up-new.html).
Check these pages yourself, because AWS changes the list.

## Project compatibility

| # | Project | Free plan | Change made for the Free plan |
|---|---|---|---|
| 01 | Account Baseline | ✅ | Access Analyzer policy validation instead of the account analyzer |
| 02 | Secure VPC | ✅ | NAT instance instead of NAT Gateway |
| 03 | HA Web Tier | ✅ credits | ALB and EC2 hours use credits; stop after each session |
| 04 | Data Tier | ✅ credits | Single-AZ by default, Multi-AZ only for the failover test |
| 05 | CloudFormation | ✅ | None |
| 06 – 11 | Proxmox + Ceph | ✅ no AWS | Runs on your own hardware |
| 12 | Hybrid IPsec + BGP | ✅ | EC2 strongSwan + FRR gateway instead of Site-to-Site VPN / Transit Gateway |
| 13 | Proxmox ↔ AWS | ✅ | VM Import moved to optional |
| 14 | Route 53 | ✅ credits | Hosted zone and domain cost credits / money |
| 15 | SES | ✅ | Deliverability dashboard not available |
| 16 | CloudFront + WAF | ✅ | Shield Advanced and Lambda@Edge not used |
| 17 | CloudTrail + Config | ✅ | None |
| 18 | Threat Detection | ✅ | CloudTrail + EventBridge + CloudWatch + Config instead of GuardDuty / Security Hub / Detective |
| 19 | IAM Deep Dive | ✅ | Single-account roles and boundaries; Organizations / Identity Center optional |
| 20 | Incident Response | ✅ | Triggers from Project 18 instead of GuardDuty |
| 21 | Data Protection | ✅ | Macie optional |
| 22 | Capstone SIEM | ✅ | GuardDuty log source optional |

## Saving credits

1. Keep the Project 01 budget: it tracks credit burn as usage
2. Check **Billing and Cost Management → Credits** weekly
3. Build, screenshot, write notes, then tear down the same day
4. Release Elastic IPs and delete load balancers when you stop
5. Do the Free Tier "earn credits" activities early to get the extra $100
6. Order: 01 → 02 → 05 (IaC) first, so later rebuilds are one command
