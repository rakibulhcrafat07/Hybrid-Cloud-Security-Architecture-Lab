# Project 01: Account Baseline & Governance

> Lock down a fresh AWS account before any workload goes into it.

| | |
|---|---|
| **Track** | A. Public Cloud (AWS), foundation for every other project |
| **Services** | IAM, AWS Budgets, IAM Access Analyzer, S3 Block Public Access, EBS default encryption, AWS Account |
| **Cost** | $0 (all controls here are free; budgets: the first 2 action-free budgets are free) |
| **AWS Free plan** | ✅ Works. The Access Analyzer *account analyzer* needs the Paid plan, so on the Free plan the scripts use Access Analyzer *policy validation* instead |
| **Time** | ~1.5 hours |

---

## Objectives

1. Secure the root user and stop using it for daily work
2. Create an admin group whose members **must** use MFA
3. Enforce a strong IAM password policy
4. Block public S3 access for the whole account
5. Encrypt every new EBS volume by default
6. Validate IAM policies with IAM Access Analyzer (and, on the Paid plan, run the account analyzer to find resources shared outside the account)
7. Get email alerts before the bill grows
8. Set a security alternate contact so AWS can reach the right person

---

## Architecture

```mermaid
flowchart TB
    ROOT["Root user<br/>MFA · no access keys · locked away"]
    subgraph IAM["IAM"]
        PP["Password policy<br/>14+ chars · 90 days · reuse 24"]
        GRP["Group: Admins<br/>AdministratorAccess + ForceMFA"]
        USR["IAM user: lab-admin<br/>MFA enabled"]
        AA["Access Analyzer<br/>policy validation<br/>(+ account analyzer on Paid plan)"]
    end
    subgraph Guardrails["Account-wide guardrails"]
        BPA["S3 Block Public Access"]
        EBS["EBS encryption by default"]
        BUD["Budget: 80% actual / 100% forecast → email"]
        CON["Security alternate contact"]
    end
    ROOT -.->|"used only for initial setup"| GRP
    USR --> GRP
```

---

## Files

| Path | Purpose |
|---|---|
| [`policies/force-mfa-policy.json`](./policies/force-mfa-policy.json) | Denies everything except MFA self-setup until the user signs in with MFA |
| [`policies/budget.json`](./policies/budget.json) | Monthly cost budget definition |
| [`policies/budget-notifications.json`](./policies/budget-notifications.json) | 80% actual and 100% forecast email alerts |
| [`scripts/01-apply-baseline.sh`](./scripts/01-apply-baseline.sh) | Applies the whole baseline with the AWS CLI |
| [`scripts/02-verify-baseline.sh`](./scripts/02-verify-baseline.sh) | Checks each control and prints PASS / FAIL |
| [`scripts/03-cleanup.sh`](./scripts/03-cleanup.sh) | Removes what the apply script created |
| [`templates/account-baseline.yaml`](./templates/account-baseline.yaml) | CloudFormation version of the IAM, Access Analyzer and Budget parts |

---

## Step 1: Secure the root user (console only)

These steps cannot be done from the CLI.

1. Sign in as root → **Security credentials**
2. **Assign MFA device** → use an authenticator app or a hardware key
3. Under **Access keys**, confirm there are none. Delete any that exist
4. **Account** page → turn on **IAM user and role access to Billing information**
   (without this, even an IAM admin cannot see billing)
5. Sign out of root. Root is now used only for tasks that require it

📸 `screenshots/01-root-mfa.png`

## Step 2: Create the first admin (console, one time)

Root creates one IAM user so that everything after this runs as that user.

1. IAM → **Users** → **Create user** → `lab-admin`, console access on
2. Attach `AdministratorAccess` temporarily
3. Sign in as `lab-admin`, assign MFA, create an access key for the CLI
4. Configure the CLI:

```bash
aws configure --profile lab
aws sts get-caller-identity --profile lab
```

Expected: the `Arn` ends in `user/lab-admin`, **not** `root`.

## Step 3: Apply the baseline

Edit the variables at the top of `scripts/01-apply-baseline.sh`, then:

```bash
cd scripts
chmod +x *.sh
./01-apply-baseline.sh
```

What it does, in order:

| # | Control | CLI used |
|---|---|---|
| 1 | Password policy | `aws iam update-account-password-policy` |
| 2 | ForceMFA managed policy | `aws iam create-policy` |
| 3 | `Admins` group + policies, `lab-admin` added | `aws iam create-group`, `attach-group-policy`, `add-user-to-group` |
| 4 | S3 Block Public Access (account) | `aws s3control put-public-access-block` |
| 5 | EBS encryption by default | `aws ec2 enable-ebs-encryption-by-default` |
| 6 | Access Analyzer | `aws accessanalyzer validate-policy` (Free plan); `create-analyzer` is tried and skipped if the plan blocks it |
| 7 | Monthly budget + alerts | `aws budgets create-budget` |
| 8 | Security alternate contact | `aws account put-alternate-contact` |

After it runs, **detach the direct `AdministratorAccess`** from `lab-admin` in the console.
The user now gets admin rights only through the `Admins` group, which carries the MFA rule.

> **Note:** EBS default encryption is a **per-Region** setting. The script applies it to the
> Region in `AWS_REGION`. Repeat for every Region you use.

## Step 4: Verify

```bash
./02-verify-baseline.sh
```

Sample output:

```
[PASS] Password policy: min length 14
[PASS] Root account MFA enabled
[PASS] Root account has no access keys
[PASS] S3 Block Public Access: all 4 settings on
[PASS] EBS encryption by default (ap-southeast-1)
[PASS] ForceMFA policy validates with no errors or security warnings
[INFO] No account analyzer (expected on the AWS Free plan)
[PASS] Budget exists: lab-monthly-budget
[PASS] Security alternate contact set
```

📸 `screenshots/02-verify-output.png`

## Step 5: Test the MFA rule

1. Create a test user `mfa-test`, add it to `Admins`, **do not** assign MFA
2. Sign in as `mfa-test` → open EC2 → every page shows *access denied*
3. Assign MFA, sign out, sign in again with MFA → EC2 works
4. Delete `mfa-test`

📸 `screenshots/03-mfa-denied.png`, `screenshots/04-mfa-allowed.png`

---

## CloudFormation alternative

`templates/account-baseline.yaml` deploys the ForceMFA policy, the `Admins` group, the budget and
(optionally) the Access Analyzer account analyzer as one stack:

```bash
aws cloudformation deploy \
  --profile lab \
  --stack-name lab-account-baseline \
  --template-file templates/account-baseline.yaml \
  --capabilities CAPABILITY_NAMED_IAM \
  --parameter-overrides AlertEmail=you@example.com MonthlyBudgetUSD=10
```

On the Paid plan, add `EnableAccessAnalyzer=true` to also create the account analyzer.

The password policy, S3 Block Public Access, EBS encryption and alternate contact have no
native CloudFormation resource, so they stay in the CLI script.

---

## Cleanup

```bash
./03-cleanup.sh
```

Keep the password policy, S3 Block Public Access and EBS encryption on. They cost nothing
and later projects assume they exist.

---

## Skills shown

- Root user hardening and billing access delegation
- Condition-based IAM deny (`aws:MultiFactorAuthPresent`)
- Account-level preventive guardrails
- Cost governance with AWS Budgets
- Repeatable baseline in both AWS CLI and CloudFormation

## References

- [AWS: Root user best practices](https://docs.aws.amazon.com/IAM/latest/UserGuide/root-user-best-practices.html)
- [AWS: Let IAM users manage only their own MFA device](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_examples_iam_mfa-selfmanage.html)
- [AWS: S3 Block Public Access](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-control-block-public-access.html)
- [AWS: EBS encryption by default](https://docs.aws.amazon.com/ebs/latest/userguide/encryption-by-default.html)
