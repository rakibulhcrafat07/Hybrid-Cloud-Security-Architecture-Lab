# Project 15: SES Email Authentication and Relay

> Status: 🔲 Planned · Track: Hybrid Connectivity

## Objective

Send mail through Amazon SES with full SPF, DKIM and DMARC alignment, and use SES as an
outbound smart host for an on-prem Zimbra / Carbonio server.

## Design

```mermaid
flowchart LR
    Z["Zimbra / Carbonio"] -->|"SMTP 587 STARTTLS<br/>SES SMTP credentials"| SES["Amazon SES"]
    SES --> R["Recipient MX"]
    SES -->|"bounce / complaint"| SNS["SNS topic"]
```

## Tasks

- [ ] Verify the domain identity in SES with Easy DKIM (3 CNAME records)
- [ ] Custom MAIL FROM domain so SPF aligns
- [ ] SPF record including `amazonses.com`
- [ ] DMARC record: start with `p=none` + `rua`, move to `quarantine`
- [ ] Request production access (leave the SES sandbox)
- [ ] Create SES SMTP credentials with a least-privilege IAM user
- [ ] Configure Zimbra / Carbonio relay host `email-smtp.<region>.amazonaws.com:587`
- [ ] Bounce and complaint notifications → SNS → email
- [ ] Configuration set with event publishing to CloudWatch
- [ ] Check headers: `spf=pass`, `dkim=pass`, `dmarc=pass`

## Skills

Email authentication, SES identity and reputation, SMTP relay, deliverability monitoring
