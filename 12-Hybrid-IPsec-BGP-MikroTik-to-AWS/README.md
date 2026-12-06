# Project 12: Hybrid IPsec + BGP, MikroTik to AWS

> Status: 🔲 Planned · Track: Hybrid Connectivity

## Objective

Connect an on-prem MikroTik router to the AWS VPC over IPsec with dynamic routing over BGP.

AWS Site-to-Site VPN and Transit Gateway are **not available on the AWS Free plan**, so this
project builds the AWS end itself: a small EC2 instance running **strongSwan (IPsec) + FRR (BGP)**
acts as the VPC's VPN gateway. This is the same pattern ISPs and many companies use, and it shows
more of the protocol than the managed service does.

## Design

```mermaid
flowchart LR
    LAN["On-prem LAN<br/>192.168.88.0/24"] --- MT["MikroTik RouterOS v7<br/>ASN 65000"]
    MT <-->|"IPsec IKEv2 tunnel<br/>BGP over 169.254.10.0/30"| GW["EC2 VPN gateway<br/>strongSwan + FRR<br/>ASN 65100"]
    GW --- VPC["VPC 10.10.0.0/16<br/>route 192.168.88.0/24 → GW ENI"]
```

## Tasks

### AWS side (Free plan)
- [ ] `t3.micro` / `t4g.micro` in a public subnet with an Elastic IP
- [ ] **Disable source/destination check** on the instance
- [ ] Security group: UDP 500, UDP 4500 (and ESP) only from the MikroTik public IP
- [ ] Enable IP forwarding (`net.ipv4.ip_forward=1`)
- [ ] strongSwan (`swanctl.conf`): IKEv2, AES-256-GCM, route-based tunnel (XFRM/VTI interface)
- [ ] FRR `bgpd`: eBGP to MikroTik over the tunnel addresses, advertise `10.10.0.0/16`
- [ ] VPC route tables: on-prem prefix → the gateway instance ENI

### MikroTik side
- [ ] `/ip ipsec profile`, `proposal`, `peer`, `identity` (IKEv2, matching ciphers)
- [ ] Tunnel interface + 169.254.10.1/30
- [ ] `/routing bgp connection` to the EC2 gateway, advertise the LAN prefix
- [ ] Route filters: accept only `10.10.0.0/16` from AWS

### Tests
- [ ] BGP established both sides (`show bgp summary` / `/routing bgp session print`)
- [ ] Ping a private EC2 instance from the LAN, and back
- [ ] Restart strongSwan and measure reconvergence time
- [ ] Packet capture on the gateway: ESP on the outside, clear traffic on the tunnel interface

### Paid plan extension (optional)
- [ ] Replace the EC2 gateway with managed Site-to-Site VPN (two tunnels, VGW/TGW) and compare

## Deliverables

- `aws/` instance setup script, `swanctl.conf`, `frr.conf`
- `mikrotik/` RouterOS export (secrets removed)
- BGP status and packet capture screenshots

## Skills

IPsec IKEv2, route-based VPN, eBGP, Linux routing, hybrid failover

## Cleanup

Terminate the instance and **release the Elastic IP** (public IPv4 is billed per hour).
