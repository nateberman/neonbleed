output "state_bucket_name" {
  description = "Name of the S3 bucket holding Terraform state for the main module."
  value       = aws_s3_bucket.tf_state.id
}
