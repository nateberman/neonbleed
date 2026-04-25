# Neon Bleed — AWS infrastructure

Terraform for `neonbleed.com`: S3 + CloudFront + Route 53 + ACM, plus a GitHub OIDC role so Actions can deploy on push to `production`.

## Layout

- `bootstrap/` — one-time apply, creates the S3 bucket that holds Terraform state for the main module. Local state, committed to repo.
- `main/` — everything else. Remote state in the bucket created by bootstrap.

## Prerequisites

- Terraform `>= 1.10.0` (uses S3 native state locking, no DynamoDB needed)
- AWS CLI profile `nateberman` already configured locally
- Domain `neonbleed.com` registered at Namecheap

## First-time apply

### 1. Bootstrap (one time, ever)

```bash
cd infra/terraform/bootstrap
terraform init
terraform apply
```

This creates `s3://neonbleed-tf-state-234850913261`. Bootstrap state stays local on the operator's machine (it's `.gitignore`d). The bucket has `prevent_destroy = true`, so even if state is lost, the bucket survives — you'd just `terraform import` it back into a fresh state file.

### 2. Main module

```bash
cd ../main
terraform init
terraform apply
```

Expect ~5 minutes; ACM cert validation and CloudFront distribution creation are the slow parts.

### 3. Update Namecheap nameservers

After apply, copy the four nameservers from `terraform output route53_name_servers`. In Namecheap:

1. Domain List → `neonbleed.com` → **Manage**
2. **Nameservers** → switch to **Custom DNS**
3. Paste the four AWS nameservers (one per row), save

DNS propagation: typically 15 minutes, sometimes a few hours.

While waiting, you can hit the raw CloudFront domain (`terraform output cloudfront_domain_name`) to confirm the distribution works.

### 4. GitHub Actions setup

Take these outputs and add them to the GitHub repo (`nateberman/neonbleed`) as **repository variables** (Settings → Secrets and variables → Actions → Variables tab):

| Variable | Value |
|---|---|
| `AWS_DEPLOY_ROLE_ARN` | `terraform output github_deploy_role_arn` |
| `AWS_REGION` | `us-east-1` |
| `SITE_BUCKET` | `terraform output site_bucket_name` |
| `CLOUDFRONT_DISTRIBUTION_ID` | `terraform output cloudfront_distribution_id` |

These are *variables*, not secrets — none of them are sensitive. The OIDC trust policy is already scoped to `repo:nateberman/neonbleed:ref:refs/heads/production`, so only pushes to `production` can assume the role.

## Day-2 changes

Edit any `*.tf` file under `main/`, then `terraform plan` and `terraform apply`. Bootstrap should not need to change again.

## Cost

Steady state with low traffic:

- Route 53 hosted zone — $0.50/month
- CloudFront — pennies until you have real traffic
- S3 — pennies (game bundle is small)
- ACM cert — free
- IAM / OIDC — free

Realistic monthly cost: **$1–3** until the album drops and traffic ramps.
