# Project 21: Data Protection with KMS and Secrets Manager

> Status: 🔲 Planned · Track: Security Operations

## Objective

Control who can decrypt data, remove hard-coded secrets, and protect data in S3.

KMS and Secrets Manager are on the AWS Free plan. Macie is not, so sensitive-data discovery is an
optional Paid plan extension.

## Tasks

### KMS
- [ ] Customer managed key with separate key administrators and key users in the key policy
- [ ] Automatic key rotation on
- [ ] Encrypt S3, EBS and RDS with the CMK
- [ ] Show that S3 read access alone fails without `kms:Decrypt`
- [ ] Encryption context in a `kms:Encrypt` / `kms:Decrypt` call
- [ ] CloudTrail: find every `Decrypt` call on the key and who made it

### Secrets Manager
- [ ] Move the RDS password (Project 04) into Secrets Manager with automatic rotation
- [ ] App fetches the secret at runtime through its instance role
- [ ] Resource policy restricting the secret to one role

### S3 data protection
- [ ] Bucket policy: deny non-TLS, deny uploads without SSE-KMS
- [ ] S3 Object Lock on a test bucket (governance mode) and try to delete a locked object

### Paid plan extension (optional)
- [ ] Amazon Macie discovery job on a bucket seeded with synthetic PII test data

## Skills

Envelope encryption, key policies, secret rotation, S3 data protection controls
