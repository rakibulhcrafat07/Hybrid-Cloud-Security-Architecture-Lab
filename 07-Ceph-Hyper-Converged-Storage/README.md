# Project 07: Ceph Hyper-Converged Storage

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Run Ceph on the Proxmox nodes as self-healing shared storage for VM disks (RBD) and files (CephFS),
and prove it survives disk and node loss.

## Design

```mermaid
flowchart LR
    subgraph pve1
        M1[MON] & G1[MGR] & O1[OSD x2]
    end
    subgraph pve2
        M2[MON] & G2[MGR] & O2[OSD x2]
    end
    subgraph pve3
        M3[MON] & O3[OSD x2]
    end
    O1 <-->|"cluster network"| O2 <--> O3
    VM["VM disks (RBD pool)"] --> O1 & O2 & O3
```

## Tasks

- [ ] Install Ceph from the Proxmox UI / `pveceph install`
- [ ] Separate Ceph public and cluster networks
- [ ] 3 monitors, 2 managers, at least 2 OSDs per node
- [ ] Replicated RBD pool: `size 3`, `min_size 2`, PG autoscaler on
- [ ] Use the pool as Proxmox VM storage; create VMs on it
- [ ] CephFS for ISO images and templates (MDS on 2 nodes)
- [ ] CRUSH rule: separate HDD and SSD device classes into different pools
- [ ] Failure tests: stop one OSD → watch recovery; stop a whole node → `HEALTH_WARN`, data still served
- [ ] Monitoring: Ceph dashboard / `ceph -s`, `ceph osd tree`, `ceph df`, health alerts by email
- [ ] Optional: RADOS Gateway (RGW) for S3-compatible object storage

## Skills

Distributed storage, replication and failure domains, CRUSH, Ceph operations and recovery
