# Project 09: Proxmox Backup Server and Disaster Recovery

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Protect the private cloud with deduplicated, encrypted, verified backups and a tested restore and
offsite copy.

## Design

```mermaid
flowchart LR
    PVE["Proxmox cluster"] -->|"nightly backup"| PBS1["PBS (local)<br/>dedup · encryption"]
    PBS1 -->|"sync job"| PBS2["PBS (offsite)"]
    PBS1 -.->|"offsite option"| S3["Object storage<br/>(AWS S3 / Ceph RGW)"]
```

## Tasks

- [ ] Install Proxmox Backup Server, create a datastore
- [ ] Add PBS as storage in the cluster, client-side encryption key (store the key safely)
- [ ] Backup schedule + retention (keep-daily / weekly / monthly)
- [ ] Verify jobs and garbage collection schedules
- [ ] Restore: full VM, single file (file-level restore), and live-restore
- [ ] Sync job to a second PBS (offsite) with its own retention
- [ ] Offsite to object storage: test the S3-compatible datastore option in your PBS version, or use a second PBS
- [ ] Ransomware angle: separate PBS credentials, backup user can't prune, namespace per tenant
- [ ] DR runbook with measured RPO / RTO

## Skills

Backup design, deduplication and encryption, restore testing, DR planning
