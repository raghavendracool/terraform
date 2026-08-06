locals {
  environment = terraform.workspace == "default" ? var.default_environment : terraform.workspace
  settings    = var.environment_settings[local.environment]
  name_prefix = "${var.project_name}-${local.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = local.environment
    ManagedBy   = "Terraform"
    Training    = "ZeroToHero"
    Workspace   = terraform.workspace
  }

  web_ingress_rules = [
    {
      description = "Public HTTP"
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
