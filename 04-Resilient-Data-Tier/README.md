# Project 04: Resilient Data Tier

> Status: 🔲 Planned · Track: Public Cloud (AWS)

## Objective

Add a managed database and object storage with high availability, backups and tested restore.

## Tasks

### RDS
- [ ] DB subnet group on Private-Data subnets
- [ ] RDS MySQL/PostgreSQL on a micro instance class, encrypted, not publicly accessible
- [ ] Multi-AZ: turn it on only for the failover test, then back to Single-AZ (Multi-AZ uses Free Tier credits much faster)
- [ ] `sg-db` allows the DB port only from `sg-app`
- [ ] Credentials stored in Secrets Manager (rotation covered in Project 21)
- [ ] Force a failover (`reboot-db-instance --force-failover`) and measure downtime
- [ ] Point-in-time restore to a new instance

### S3
- [ ] Bucket with versioning, default encryption, bucket policy denying non-TLS requests
- [ ] Lifecycle: Standard → Standard-IA (30 d) → Glacier Flexible Retrieval (90 d)
- [ ] Recover a deleted object from version history

### AWS Backup
- [ ] Backup plan covering RDS and EBS with a tag-based selection
- [ ] Run an on-demand restore job

## Skills

RDS Multi-AZ vs read replica, RPO/RTO, S3 storage classes, versioning, AWS Backup

## Cleanup

Delete RDS (skip final snapshot for the lab), empty and delete buckets, delete backup vault recovery points.
