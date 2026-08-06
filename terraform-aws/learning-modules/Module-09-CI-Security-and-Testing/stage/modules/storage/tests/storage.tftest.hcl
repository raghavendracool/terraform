mock_provider "aws" {}

run "secure_storage_plan" {
  command = plan

  variables {
    bucket_name       = "terraform-test-storage"
    enable_versioning = true
    force_destroy     = true
    tags              = {}
  }

  assert {
    condition     = aws_s3_bucket_versioning.this.versioning_configuration[0].status == "Enabled"
    error_message = "Versioning must be enabled."
  }

  assert {
    condition     = aws_s3_bucket_public_access_block.this.block_public_policy
    error_message = "Public bucket policies must be blocked."
  }
}
