output "state_bucket" {
  description = "Terraform state bucket name"
  value       = aws_s3_bucket.state.bucket
}
