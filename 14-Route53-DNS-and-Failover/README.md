# Project 14: Route 53 DNS and Failover

> Status: 🔲 Planned · Track: Hybrid Connectivity

## Objective

Run public and private DNS on Route 53, add health-check-based failover and resolve names
across the hybrid link.

## Tasks

- [ ] Public hosted zone for your domain, NS delegation at the registrar
- [ ] Alias record → ALB (Project 03)
- [ ] Health check on the ALB; failover record to an S3 static "maintenance" site
- [ ] Weighted and latency routing policies: test and document behaviour
- [ ] Private hosted zone `lab.internal` attached to the VPC
- [ ] Route 53 Resolver inbound endpoint: on-prem MikroTik forwards `lab.internal` to AWS
- [ ] Resolver outbound endpoint + rule: AWS resolves the on-prem domain
- [ ] DNSSEC signing on the public zone
- [ ] Route 53 Resolver query logging

## Skills

Routing policies, health checks, hybrid DNS with Resolver endpoints, DNSSEC
