# Project 08: High Availability and Live Migration

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Keep customer VMs running through planned maintenance and unplanned node failure.

## Tasks

- [ ] Live-migrate a running VM between nodes on Ceph storage; measure ping loss
- [ ] Add critical VMs to HA (`ha-manager add`), set HA groups with node priority
- [ ] Understand fencing: watchdog-based self-fencing, why a node reboots when it loses quorum
- [ ] Unplanned failure test: hard power-off a node → VMs restart on surviving nodes; record time
- [ ] Maintenance mode: drain a node before updates, then bring it back
- [ ] Rolling cluster upgrade procedure (one node at a time)
- [ ] Compare with AWS: HA group vs Auto Scaling group (Project 03), RPO/RTO table

## Skills

Live migration, Proxmox HA manager, fencing, maintenance procedures
