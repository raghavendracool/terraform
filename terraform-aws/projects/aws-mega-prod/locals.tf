locals {
  effective_environment = coalesce(var.environment, terraform.workspace)
  name_prefix           = "${var.project_name}-${local.effective_environment}"

  common_tags = {
    Project     = var.project_name
    Environment = local.effective_environment
    ManagedBy   = "Terraform"
    Course      = "AWS-Terraform"
  }
}
