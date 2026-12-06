# Project 06: Proxmox VE Cluster Build

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Build a three-node Proxmox VE cluster with separated networks, the foundation for Ceph storage,
HA and the rest of the private cloud track.

## Design

| Network | Purpose | Example subnet |
|---|---|---|
| Management | Web UI, SSH, API | 10.20.10.0/24 |
| Corosync (link0 + link1) | Cluster heartbeat, low latency, redundant | 10.20.20.0/24, 10.20.21.0/24 |
| Ceph public | Client ↔ Ceph traffic | 10.20.30.0/24 |
| Ceph cluster | OSD replication | 10.20.31.0/24 |
| VM traffic | VLAN-aware bridge, customer VLANs | trunk |

```mermaid
flowchart TB
    subgraph Cluster["Proxmox VE cluster (pve-lab)"]
        N1["pve1"] --- N2["pve2"] --- N3["pve3"] --- N1
    end
    SW["Core switch / MikroTik<br/>VLAN trunk"] --- N1 & N2 & N3
```

## Tasks

- [ ] Install Proxmox VE on 3 nodes (physical or nested VMs), static IPs, NTP in sync
- [ ] Switch to the no-subscription repository, full update
- [ ] Linux bond (LACP 802.3ad or active-backup) + VLAN-aware bridge `vmbr0`
- [ ] Create the cluster (`pvecm create`), join the other nodes (`pvecm add`)
- [ ] Two corosync links for redundancy; check with `pvecm status` and `corosync-cfgtool -s`
- [ ] Quorum test: power off one node, confirm the cluster stays quorate
- [ ] Document the 2-node case: why it needs a QDevice
- [ ] Trusted TLS certificate for the web UI via ACME (Let's Encrypt)

## Deliverables

- `network/interfaces` examples per node, cluster status screenshots, network diagram

## Skills

Proxmox clustering, corosync and quorum, Linux bonding and VLANs, network separation
