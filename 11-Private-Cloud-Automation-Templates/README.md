# Project 11: Private Cloud Automation with Cloud-Init and Terraform

> Status: 🔲 Planned · Track: Private Cloud

## Objective

Provision customer VMs on Proxmox in minutes, the same way EC2 launch templates and
CloudFormation do on AWS.

## Tasks

- [ ] Cloud-init golden templates: Ubuntu, Debian, Rocky/AlmaLinux (from official cloud images)
- [ ] Template settings: QEMU guest agent, SSH key injection, no default password, disk resize
- [ ] Clone a VM from the template with `qm clone` + cloud-init settings via `qm set`
- [ ] Terraform with a Proxmox provider: VM module with CPU / RAM / disk / VLAN variables
- [ ] Terraform authenticates with a privilege-separated API token (Project 10)
- [ ] Ansible playbook for post-provision hardening (users, SSH, firewall, Wazuh agent)
- [ ] One command builds a 3-VM tenant (web, app, db) on its own VNet
- [ ] Side-by-side: the same 3-tier stack on AWS (Project 05) vs Proxmox

## Skills

Infrastructure as Code for private cloud, image management, configuration management
