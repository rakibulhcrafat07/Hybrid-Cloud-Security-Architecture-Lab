# Project 16: Edge Security with CloudFront and AWS WAF

> Status: 🔲 Planned · Track: Hybrid Connectivity

## Objective

Put CloudFront and AWS WAF in front of the web tier, lock the origin so it only accepts
CloudFront traffic, and block common web attacks.

## Tasks

- [ ] ACM certificate in `us-east-1` for CloudFront
- [ ] CloudFront distribution → ALB origin, HTTPS only, TLS 1.2+
- [ ] Origin lock: ALB SG allows only the CloudFront managed prefix list, plus a secret custom header check
- [ ] Separate S3 origin for static assets with Origin Access Control
- [ ] Web ACL with AWS managed rule groups: Core rule set, Known bad inputs, SQLi, IP reputation
- [ ] Rate-based rule (e.g. 500 requests / 5 min per IP)
- [ ] Geo rule: count first, then block
- [ ] Test with SQLi / XSS payloads using `curl` and confirm blocks
- [ ] WAF logs → S3 or CloudWatch Logs, query blocked requests

## Skills

CDN security, WAF rule tuning, origin protection

> AWS Free plan: CloudFront and WAF are available; AWS Shield (Advanced) and Lambda@Edge are not.
