output "state_bucket_name" {
  value = aws_s3_bucket.state.bucket
}

output "legacy_dynamodb_table_name" {
  value = aws_dynamodb_table.legacy_lock.name
}

output "aws_region" {
  value = data.aws_region.current.name
}

output "application_state_key" {
  value = "terraform-zero-to-hero/application/terraform.tfstate"
}
