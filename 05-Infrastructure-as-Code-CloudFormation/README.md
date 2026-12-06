# Project 05: Infrastructure as Code with CloudFormation

> Status: 🔲 Planned · Track: Public Cloud (AWS)

## Objective

Rebuild Projects 02 – 04 as CloudFormation so the whole environment deploys and tears down with one command.

## Structure

```
templates/
├── main.yaml          # parent stack
├── network.yaml       # Project 02
├── web-tier.yaml      # Project 03
└── data-tier.yaml     # Project 04
```

## Tasks

- [ ] Parameterize CIDRs, instance types and environment name
- [ ] Nested stacks with cross-stack outputs (`Export` / `Fn::ImportValue`)
- [ ] `cfn-lint` and `cfn-guard` checks before every deploy
- [ ] Change sets: review before applying
- [ ] Drift detection: change an SG in the console, detect it, fix it
- [ ] Stack policy to protect the RDS resource from replacement
- [ ] GitHub Actions workflow that runs `cfn-lint` on every push

## Skills

CloudFormation, nested stacks, change sets, drift detection, policy-as-code
