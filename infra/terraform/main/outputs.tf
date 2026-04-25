output "route53_name_servers" {
  description = "Paste these four nameservers into Namecheap's Custom DNS for neonbleed.com."
  value       = aws_route53_zone.site.name_servers
}

output "site_bucket_name" {
  description = "S3 bucket the GitHub Action should sync to."
  value       = aws_s3_bucket.site.id
}

output "cloudfront_distribution_id" {
  description = "CloudFront distribution to invalidate after each deploy."
  value       = aws_cloudfront_distribution.site.id
}

output "cloudfront_domain_name" {
  description = "Raw CloudFront domain (xxxxx.cloudfront.net). Useful for testing before DNS propagates."
  value       = aws_cloudfront_distribution.site.domain_name
}

output "github_deploy_role_arn" {
  description = "IAM role ARN GitHub Actions should assume via OIDC."
  value       = aws_iam_role.github_deploy.arn
}

output "site_url" {
  description = "Canonical site URL."
  value       = "https://${var.domain_name}"
}
