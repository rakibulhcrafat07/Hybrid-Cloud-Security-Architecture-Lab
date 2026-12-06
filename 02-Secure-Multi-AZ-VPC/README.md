# Project 02: Secure Multi-AZ VPC

> Status: 🔲 Planned · Track: Public Cloud (AWS)

## Objective

Build a custom two-AZ VPC with public, private-app and private-data subnets, layered network
controls and flow logging. Every later project runs inside this VPC.

## Design

| Subnet | AZ-a | AZ-b | Route |
|---|---|---|---|
| Public | 10.10.1.0/24 | 10.10.2.0/24 | 0.0.0.0/0 → Internet Gateway |
| Private-App | 10.10.11.0/24 | 10.10.12.0/24 | 0.0.0.0/0 → NAT instance ENI |
| Private-Data | 10.10.21.0/24 | 10.10.22.0/24 | No internet route |

```mermaid
flowchart TB
    IGW[Internet Gateway] --- PUB["Public subnets<br/>ALB · NAT instance"]
    PUB --- APP["Private-App subnets<br/>EC2"]
    APP --- DATA["Private-Data subnets<br/>RDS"]
    APP -.-> S3EP["S3 Gateway Endpoint"]
```

## Tasks

- [ ] VPC `10.10.0.0/16`, DNS hostnames + DNS resolution on
- [ ] 6 subnets across 2 AZs, Internet Gateway, route tables
- [ ] Outbound internet for private subnets with a **NAT instance** (`t3.micro`/`t4g.micro`, source/dest check off, iptables MASQUERADE).
      NAT Gateway is not on the AWS Free plan's service list; document the NAT Gateway per-AZ HA pattern as the production design
- [ ] Security groups by tier: `sg-alb`, `sg-app`, `sg-db` (reference SG IDs, not CIDRs)
- [ ] NACLs as a stateless second layer on the data subnets
- [ ] S3 Gateway Endpoint so private subnets reach S3 without NAT
- [ ] VPC Flow Logs → CloudWatch Logs; query rejected traffic with Logs Insights
- [ ] Session Manager access to private EC2: no bastion host, no port 22 open

## Deliverables

- `diagrams/vpc.png`, `scripts/` CLI build, Flow Logs Insights queries, screenshots

## Skills

VPC design, CIDR planning, SG vs NACL, VPC endpoints, flow log analysis

## Cleanup

Stop or terminate the NAT instance and release its Elastic IP when not in use (public IPv4 bills hourly and uses Free Tier credits).
