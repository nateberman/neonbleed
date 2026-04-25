terraform {
  backend "s3" {
    bucket       = "neonbleed-tf-state-234850913261"
    key          = "main/terraform.tfstate"
    region       = "us-east-1"
    profile      = "nateberman"
    encrypt      = true
    use_lockfile = true
  }
}
