# Project 10: Proxmox Security Hardening and SDN Multi-Tenancy

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Harden the private cloud the way the AWS account was hardened in Project 01, and isolate tenants
the way a VPC does.

## Mapping to AWS

| AWS (Projects 01 – 02) | Proxmox equivalent |
|---|---|
| Root user lockdown + MFA | `root@pam` with TOTP/WebAuthn, daily work as named users |
| IAM groups and policies | Proxmox users, groups, roles, ACLs on paths (`/vms`, `/storage`) |
| Access keys | API tokens with privilege separation |
| Security groups | Proxmox firewall (datacenter / node / VM level), security groups, IP sets |
| VPC + subnets | SDN zones (VLAN / VXLAN) and VNets |

## Tasks

### Access
- [ ] TOTP or WebAuthn 2FA for every admin
- [ ] Named admin users in the `pve` realm or LDAP/AD realm; stop using `root@pam` for daily work
- [ ] Least-privilege roles: `TenantOperator`, `BackupOperator`, `Auditor`; ACLs on resource pools
- [ ] API tokens with privilege separation for automation (Project 11)

### Host hardening
- [ ] SSH: key-only, no password auth
- [ ] Management interface only on the management VLAN, not on the internet
- [ ] Datacenter firewall on, default drop inbound, allow 8006/22 only from the admin subnet
- [ ] Automatic security updates policy, unattended-upgrades for Debian security repo

### Tenant isolation
- [ ] SDN VLAN zone and VNets per tenant
- [ ] VM-level firewall with security groups (web, db) and IP sets
- [ ] Prove tenant A cannot reach tenant B
- [ ] Optional: SDN VXLAN zone across nodes, IPAM and DHCP

## Skills

Hypervisor hardening, RBAC, host firewalling, network multi-tenancy
