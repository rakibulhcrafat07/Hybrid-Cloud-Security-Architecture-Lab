# Cost Management

## AWS rules for this lab

On the AWS Free plan, usage spends credits instead of money. See [aws-free-plan-guide.md](./aws-free-plan-guide.md).

1. Project 01 budget alerts stay on for the whole lab
2. Build → screenshot → document → **clean up the same day** for hourly-billed resources
3. Use one Region for everything (except ACM for CloudFront, which must be `us-east-1`)
4. Use Free Tier instance types (`t3.micro` / `t4g.micro`, `db.t3.micro` / `db.t4g.micro`) where eligible
5. Check **Billing → Bills** and **Cost Explorer** at the end of each project

## AWS resources that bill while idle

| Resource | Project | Note |
|---|---|---|
| NAT instance + Elastic IP | 02 | Instance hours + public IPv4 (NAT Gateway not on Free plan) |
| Public IPv4 addresses | 02, 03 | Charged per hour per address |
| Application Load Balancer | 03 | Hourly + LCU |
| RDS instance | 04 | Stop it between sessions (auto-restarts after 7 days) |
| EC2 VPN gateway + Elastic IP | 12, 13 | Instance hours + public IPv4 |
| S3 storage + Glacier retrieval | 13 | Offsite backup volume grows over time |
| Route 53 hosted zone | 14 | Monthly per zone |
| Route 53 Resolver endpoints | 14 | Hourly per ENI |
| GuardDuty, Security Hub, Detective, Macie | 18, 21 | Paid plan extensions only (not on the Free plan) |
| KMS customer managed key | 21 | Monthly per key, deletion waits 7–30 days |

Check current pricing on each service's AWS pricing page before building.

## Private cloud (Projects 06 – 11)

| Item | Cost |
|---|---|
| Proxmox VE, Ceph, Proxmox Backup Server | Free (no-subscription repository); paid subscription only for enterprise repo and support |
| Hardware | 3 nodes + disks, or one strong host running nested Proxmox VMs |
| Power | Shut the lab down between sessions |

Nested lab sizing: about 8 GB RAM and 2 extra virtual disks per Proxmox VM is a workable minimum
for Ceph testing; performance numbers from a nested lab are not representative of production.
