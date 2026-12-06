# Naming and Tagging Conventions

## Names

`<env>-<project>-<component>-<az?>`

| Example | Meaning |
|---|---|
| `lab-vpc` | Lab VPC |
| `lab-subnet-public-a` | Public subnet, AZ-a |
| `lab-sg-app` | App tier security group |
| `lab-alb-web` | Web ALB |
| `lab-rds-main` | Main database |

## Required tags

| Key | Example |
|---|---|
| `Project` | `hybrid-cloud-security-lab` |
| `Environment` | `lab` |
| `Owner` | `rakibul` |
| `LabProject` | `02` |

Tags drive cost allocation (activate them in Billing), AWS Backup selection (Project 04)
and ABAC (Project 19).
