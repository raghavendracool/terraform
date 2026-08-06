output "state_bucket_name" {
  value = aws_s3_bucket.terraform_state.bucket
}

output "legacy_lock_table_name" {
  value = aws_dynamodb_table.terraform_lock_legacy.name
}

output "state_key" {
  value = "terraform-aws/main/terraform.tfstate"
}
