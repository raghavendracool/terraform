mock_provider "aws" {}

run "secure_storage_plan" {
  command = plan

  variables {
    bucket_name       = "terraform-test-secure-storage"
    enable_versioning = true
    common_tags       = {
      ManagedBy = "TerraformTest"
    }
    force_destroy = true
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
