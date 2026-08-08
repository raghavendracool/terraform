output "aws_region" {
  value = var.aws_region
}

output "environment" {
  value = local.effective_environment
}

output "terraform_workspace" {
  value = terraform.workspace
}
