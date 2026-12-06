# Project 03: Highly Available Web Tier

> Status: 🔲 Planned · Track: Public Cloud (AWS)

## Objective

Run a web application on EC2 behind an Application Load Balancer with Auto Scaling across two AZs,
and prove it survives an instance and an AZ failure.

## Design

```mermaid
flowchart LR
    U[Users] --> ALB["ALB (public subnets)"]
    ALB --> TG[Target group]
    TG --> E1["EC2 · AZ-a"]
    TG --> E2["EC2 · AZ-b"]
    ASG[Auto Scaling group<br/>min 2 · max 4] -.-> E1 & E2
```

## Tasks

- [ ] Launch template: Amazon Linux 2023, IMDSv2 required, encrypted EBS, user-data installs Nginx
- [ ] IAM instance profile with only `AmazonSSMManagedInstanceCore`
- [ ] ALB in public subnets, target group with `/health` check
- [ ] Auto Scaling group in Private-App subnets, target tracking on CPU 50%
- [ ] Load test (`ab` or `hey`) and watch scale-out in CloudWatch
- [ ] Terminate an instance → confirm self-healing
- [ ] HTTPS listener with an ACM certificate, HTTP → HTTPS redirect

## Skills

ALB, Auto Scaling policies, launch templates, IMDSv2, health checks, failure testing

## Cleanup

Delete ASG → ALB → target group → launch template.
