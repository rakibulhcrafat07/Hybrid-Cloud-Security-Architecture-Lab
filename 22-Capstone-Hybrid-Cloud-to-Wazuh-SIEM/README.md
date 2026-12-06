# Project 22: Capstone, Hybrid Cloud Logs into Wazuh SIEM

> Status: 🔲 Planned · Track: Security Operations

## Objective

Bring security telemetry from **both** clouds (AWS and the Proxmox/Ceph private cloud) into one
Wazuh SIEM, write custom detection rules, and run one full attack-to-detection-to-response
scenario across everything built in Projects 01 – 21.

## Design

```mermaid
flowchart LR
    subgraph AWS
        CT[CloudTrail] --> S3[S3 log archive]
        CFG[AWS Config] --> S3
        FL[VPC Flow Logs] --> S3
        WAF[WAF logs] --> S3
    end
    subgraph Private["Private cloud"]
        PVE["Proxmox VE nodes<br/>auth · pveproxy · firewall · tasks"]
        CEPH["Ceph<br/>health · audit log"]
        VMS["Guest VMs<br/>Wazuh agents"]
    end
    S3 -->|"Wazuh aws-s3 module<br/>read-only IAM role"| WZ[Wazuh manager]
    PVE -->|"Wazuh agent / syslog"| WZ
    CEPH -->|"Wazuh agent"| WZ
    VMS --> WZ
    WZ --> DASH[Wazuh dashboard]
```

## Tasks

### AWS side
- [ ] Read-only IAM role / user for Wazuh scoped to the log bucket (and KMS decrypt)
- [ ] Configure the Wazuh `aws-s3` wodle for CloudTrail, AWS Config, VPC Flow Logs, WAF
      (add GuardDuty only on the Paid plan)
- [ ] Custom rules: console login without MFA, access key created for root, SG opened to 0.0.0.0/0,
      CloudTrail `StopLogging`, burst of `AccessDenied`

### Private cloud side
- [ ] Wazuh agent on every Proxmox node (Debian-based) and on guest VMs
- [ ] Collect `/var/log/pveproxy/access.log`, auth logs, Proxmox firewall logs, Ceph cluster log
- [ ] Custom rules: failed Proxmox web UI logins, root login on the GUI, API token created,
      VM deleted, Ceph `HEALTH_ERR`, OSD down
- [ ] File integrity monitoring on `/etc/pve` and `/etc/ceph`

### Correlation
- [ ] One dashboard for AWS + Proxmox + Ceph security events
- [ ] Attack simulation: leaked AWS key → enumeration; brute force on Proxmox GUI → VM tampering
- [ ] Detection timeline: Wazuh alert vs Project 18 EventBridge alert vs Project 20 containment
- [ ] Final write-up: architecture, detections, gaps, lessons learned

## Skills

SIEM integration across public and private cloud, detection engineering, end-to-end purple-team exercise
