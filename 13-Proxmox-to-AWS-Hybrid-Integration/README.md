# Project 13: Proxmox ↔ AWS Hybrid Integration

> Status: 🔲 Planned · Track: Hybrid Connectivity

## Objective

Join the private cloud and AWS into one hybrid platform: private routing between them, offsite
backup to AWS, and moving a workload from Proxmox to EC2.

## Design

```mermaid
flowchart LR
    subgraph Private["Private cloud (Proxmox + Ceph)"]
        VNET["Tenant VNets<br/>10.20.0.0/16"]
        PBS["Proxmox Backup Server"]
    end
    MT["MikroTik edge<br/>BGP"]
    subgraph AWS
        VPC["VPC 10.10.0.0/16"]
        S3["S3 (offsite / archive)"]
        EC2["EC2 (migrated VM)"]
    end
    VNET --- MT
    MT <-->|"IPsec + BGP to EC2 gateway (Project 12)"| VPC
    PBS -->|"offsite copy"| S3
    VNET -.->|"VM Import"| EC2
```

## Tasks

- [ ] Advertise the Proxmox tenant VNet prefixes to AWS over the Project 12 BGP session
- [ ] Route filters on MikroTik: only selected tenant prefixes go to AWS
- [ ] VM on Proxmox reaches a private EC2 instance and RDS over the tunnel
- [ ] Offsite backup: copy PBS / `vzdump` archives to S3 with lifecycle to Glacier, encrypted, least-privilege IAM user
- [ ] Rebuild a Proxmox workload on EC2 with the same cloud-init user-data (Project 11) to show portability
- [ ] Paid plan extension (optional): migrate a Proxmox VM disk (raw / VMDK) → S3 → `aws ec2 import-image` (VM Import is not on the Free plan service list)
- [ ] Cloud-bursting scenario write-up: when to run a workload on Proxmox vs AWS (cost, latency, data residency)
- [ ] Single monitoring view: Proxmox / Ceph metrics + CloudWatch (e.g. Grafana)

## Skills

Hybrid routing, prefix filtering, cloud migration, offsite backup, hybrid cost decisions
