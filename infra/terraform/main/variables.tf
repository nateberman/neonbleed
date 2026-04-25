variable "aws_region" {
  description = "AWS region for all regional resources. CloudFront and ACM-for-CloudFront require us-east-1, so keep this here."
  type        = string
  default     = "us-east-1"
}

variable "aws_profile" {
  description = "Local AWS CLI profile used by Terraform on the operator's machine."
  type        = string
  default     = "nateberman"
}

variable "domain_name" {
  description = "Apex domain. The site will be served here, and www.<domain> will 301 to it."
  type        = string
  default     = "neonbleed.com"
}

variable "github_owner" {
  description = "GitHub org/user that owns the deploy repo. Used in the OIDC trust policy."
  type        = string
  default     = "nateberman"
}

variable "github_repo" {
  description = "GitHub repository name for the site. Used in the OIDC trust policy."
  type        = string
  default     = "neonbleed"
}

variable "deploy_branch" {
  description = "Only pushes to this branch may assume the deploy role via OIDC."
  type        = string
  default     = "production"
}
