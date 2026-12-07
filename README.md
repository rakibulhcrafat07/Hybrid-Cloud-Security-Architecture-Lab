# Hybrid Cloud Security & Architecture Lab

![AWS](https://img.shields.io/badge/AWS-SAA--C03-FF9900?logo=amazonaws&logoColor=white)
![Proxmox](https://img.shields.io/badge/Proxmox-VE-E57000?logo=proxmox&logoColor=white)
![Ceph](https://img.shields.io/badge/Ceph-Storage-EF5C55?logo=ceph&logoColor=white)
![Hybrid](https://img.shields.io/badge/Hybrid-MikroTik%20%7C%20BGP-blue)
![Security](https://img.shields.io/badge/Focus-Cloud%20Security-red)
![Free Plan](https://img.shields.io/badge/AWS-Free%20Plan%20compatible-success)
![Status](https://img.shields.io/badge/Status-In%20Progress-yellow)

A hands-on lab covering **both sides of cloud**: AWS public cloud and an open-source
**private cloud built on Proxmox VE and Ceph**, the way ISPs and data centers run it. The two
are joined over IPsec + BGP and secured end to end, with one SIEM watching everything.

> **Built for the AWS Free plan.** Services the Free plan blocks (Site-to-Site VPN, GuardDuty,
> Security Hub, Organizations, Macie and others) are replaced with Free plan alternatives, and the
> managed versions are kept as optional Paid plan extensions. See
> [docs/aws-free-plan-guide.md](./docs/aws-free-plan-guide.md).

| Track | Focus | Projects |
|---|---|---|
| **A. Public Cloud (AWS)** | Solutions Architect (SAA-C03) patterns: account baseline, VPC, HA compute, data tier, IaC | 01 – 05 |
| **B. Private Cloud (Proxmox + Ceph)** | Cluster, hyper-converged storage, HA, backup/DR, hardening, multi-tenancy, automation | 06 – 11 |
| **C. Hybrid Connectivity** | MikroTik ↔ AWS IPsec + BGP, Proxmox ↔ AWS integration, DNS, mail relay, edge | 12 – 16 |
| **D. Security Operations** | Logging, threat detection, IAM, incident response, data protection, SIEM capstone | 17 – 22 |

---

## Projects

### A. Public Cloud (AWS)

| # | Project | Key services | Status |
|---|---|---|---|
| 01 | [Account Baseline & Governance](./01-Account-Baseline-and-Governance) | IAM, Budgets, Access Analyzer validation, S3 BPA, EBS encryption | 🟡 Scripts ready, not yet run |
| 02 | [Secure Multi-AZ VPC](./02-Secure-Multi-AZ-VPC) | VPC, NAT instance, NACL, SG, Flow Logs, endpoints | 🔲 Planned |
| 03 | [Highly Available Web Tier](./03-Highly-Available-Web-Tier) | EC2, Launch Template, ALB, Auto Scaling | 🔲 Planned |
| 04 | [Resilient Data Tier](./04-Resilient-Data-Tier) | RDS Multi-AZ, S3, AWS Backup | 🔲 Planned |
| 05 | [Infrastructure as Code](./05-Infrastructure-as-Code-CloudFormation) | CloudFormation, nested stacks | 🔲 Planned |

### B. Private Cloud (Proxmox + Ceph)

| # | Project | Key components | Status |
|---|---|---|---|
| 06 | [Proxmox VE Cluster Build](./06-Proxmox-VE-Cluster-Build) | 3-node cluster, corosync, bonding, VLAN bridges | 🔲 Planned |
| 07 | [Ceph Hyper-Converged Storage](./07-Ceph-Hyper-Converged-Storage) | MON/MGR/OSD, RBD, CephFS, CRUSH | 🔲 Planned |
| 08 | [HA & Live Migration](./08-Proxmox-HA-and-Live-Migration) | HA manager, fencing, live migration | 🔲 Planned |
| 09 | [Proxmox Backup Server & DR](./09-Proxmox-Backup-Server-and-DR) | PBS, dedup, encryption, sync jobs | 🔲 Planned |
| 10 | [Security Hardening & SDN](./10-Proxmox-Security-Hardening-and-SDN) | 2FA, RBAC, PVE firewall, SDN VNets | 🔲 Planned |
| 11 | [Automation: Cloud-Init + Terraform](./11-Private-Cloud-Automation-Templates) | Templates, Terraform, Ansible | 🔲 Planned |

### C. Hybrid Connectivity

| # | Project | Key services | Status |
|---|---|---|---|
| 12 | [Hybrid IPsec + BGP (MikroTik ↔ AWS)](./12-Hybrid-IPsec-BGP-MikroTik-to-AWS) | EC2 strongSwan + FRR, IPsec IKEv2, eBGP | 🔲 Planned |
| 13 | [Proxmox ↔ AWS Integration](./13-Proxmox-to-AWS-Hybrid-Integration) | Hybrid routing, S3 offsite backup, workload portability | 🔲 Planned |
| 14 | [Route 53 DNS & Failover](./14-Route53-DNS-and-Failover) | Route 53, health checks, Resolver endpoints | 🔲 Planned |
| 15 | [SES Email Authentication & Relay](./15-SES-Email-Authentication-and-Relay) | SES, SPF, DKIM, DMARC, Zimbra/Carbonio relay | 🔲 Planned |
| 16 | [Edge Security: CloudFront + WAF](./16-Edge-Security-CloudFront-WAF) | CloudFront, AWS WAF, ACM | 🔲 Planned |

### D. Security Operations

| # | Project | Key services | Status |
|---|---|---|---|
| 17 | [Centralized Logging](./17-Centralized-Logging-CloudTrail-Config) | CloudTrail, AWS Config, Athena | 🔲 Planned |
| 18 | [Threat Detection & Alerting](./18-Threat-Detection-and-Alerting) | CloudTrail, EventBridge, CloudWatch, Config, SNS | 🔲 Planned |
| 19 | [IAM Least Privilege Deep Dive](./19-IAM-Least-Privilege-Deep-Dive) | IAM roles, MFA trust, permission boundaries, ABAC | 🔲 Planned |
| 20 | [Incident Response Automation](./20-Incident-Response-Automation) | EventBridge, Lambda, SSM Automation | 🔲 Planned |
| 21 | [Data Protection](./21-Data-Protection-KMS-and-Secrets) | KMS, Secrets Manager, S3 Object Lock | 🔲 Planned |
| 22 | [Capstone: Hybrid Cloud → Wazuh SIEM](./22-Capstone-Hybrid-Cloud-to-Wazuh-SIEM) | Wazuh, AWS logs, Proxmox/Ceph logs | 🔲 Planned |

---

## Target architecture

```mermaid
flowchart LR
    subgraph Private["Private cloud (ISP data center)"]
        subgraph PVE["Proxmox VE cluster"]
            N1[pve1] --- N2[pve2] --- N3[pve3]
        end
        CEPH["Ceph RBD / CephFS"]
        PBS["Proxmox Backup Server"]
        MAIL["Zimbra / Carbonio"]
        WAZUH["Wazuh SIEM"]
        PVE --- CEPH
        PVE --> PBS
    end

    MT["MikroTik edge<br/>BGP ASN 65000"]

    subgraph AWS["AWS"]
        CF["CloudFront + WAF"]
        subgraph VPC["VPC 10.10.0.0/16 (2 AZ)"]
            ALB["ALB"] --> ASG["EC2 Auto Scaling"] --> RDS["RDS Multi-AZ"]
        end
        VGW["EC2 VPN gateway<br/>strongSwan + FRR"]
        SES["Amazon SES"]
        S3["S3 log archive / offsite backup"]
        SEC["CloudTrail · Config · EventBridge"]
    end

    Users --> CF --> ALB
    PVE --- MT
    MT <-->|"IPsec + BGP"| VGW --- VPC
    MAIL -->|"SMTP relay 587"| SES
    PBS -->|"offsite copy"| S3
    SEC --> S3 --> WAZUH
    PVE --> WAZUH
```

## Public vs private cloud: the same ideas on both sides

| Concept | AWS | Proxmox / Ceph |
|---|---|---|
| Compute | EC2 | KVM VMs, LXC containers |
| Block storage | EBS | Ceph RBD |
| File / object storage | EFS / S3 | CephFS / Ceph RGW |
| Network isolation | VPC, subnets, SG | SDN zones, VNets, PVE firewall |
| High availability | Multi-AZ, Auto Scaling | HA manager, live migration, Ceph replication |
| Backup | AWS Backup, snapshots | Proxmox Backup Server |
| Identity | IAM, Identity Center | Realms, roles, ACLs, API tokens |
| IaC | CloudFormation | Terraform + cloud-init |

---

## Repository layout

```
Hybrid-Cloud-Security-Architecture-Lab/
├── 01-Account-Baseline-and-Governance/
│   ├── README.md
│   ├── policies/        # IAM policy JSON
│   ├── scripts/         # AWS CLI apply + verify + cleanup
│   ├── templates/       # CloudFormation
│   └── screenshots/
├── 02-… 22-…/           # one folder per project, same layout
└── docs/
    ├── aws-free-plan-guide.md
    ├── cost-management.md
    └── naming-conventions.md
```

## Prerequisites

- A new AWS account on the **Free plan** ($100 + up to $100 credits, 6 months): see the [Free plan guide](./docs/aws-free-plan-guide.md)
- AWS CLI v2 with a named profile (`aws configure --profile lab`)
- 3 machines for Proxmox VE (physical, or nested VMs with virtualization extensions on), each with
  at least 2 spare disks for Ceph OSDs
- A MikroTik router or CHR VM on RouterOS v7 (Projects 12 – 13)
- A domain you control (Projects 14 – 16)
- A Wazuh manager (Project 22)

## ⚠️ Cost warning

Proxmox VE, Ceph and Proxmox Backup Server are free and open source; the cost there is hardware
and power. On AWS some resources bill per hour even when idle. Read
[docs/cost-management.md](./docs/cost-management.md) and use each project's **Cleanup** section.

---

## Author

**Rakibul Hoque Chowdhury**: Network Engineer (ISP) · AWS SAA-C03 · Microsoft SC-200 · Microsoft SC-100

GitHub: [@rakibulhcrafat07](https://github.com/rakibulhcrafat07)

## License

[MIT](./LICENSE)
