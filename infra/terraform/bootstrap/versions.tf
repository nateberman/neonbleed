terraform {
  required_version = ">= 1.10.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.70"
    }
  }
}

provider "aws" {
  region  = "us-east-1"
  profile = "nateberman"

  default_tags {
    tags = {
      Project   = "neonbleed"
      ManagedBy = "terraform"
      Module    = "bootstrap"
    }
  }
}
