module "network" {
  source = "./modules/network"

  name_prefix         = local.name_prefix
  vpc_cidr            = var.vpc_cidr
  public_subnet_cidrs = var.public_subnet_cidrs
  availability_zones  = slice(data.aws_availability_zones.available.names, 0, 2)
  tags                = local.common_tags
}

module "security" {
  source = "./modules/security"

  name_prefix = local.name_prefix
  vpc_id      = module.network.vpc_id
  tags        = local.common_tags
}

module "load_balancer" {
  source = "./modules/load-balancer"

  name_prefix           = local.name_prefix
  vpc_id                = module.network.vpc_id
  public_subnet_ids     = module.network.public_subnet_ids
  alb_security_group_id = module.security.alb_security_group_id
  tags                  = local.common_tags
}

module "autoscaling" {
  source = "./modules/autoscaling"

  name_prefix           = local.name_prefix
  ami_id                = data.aws_ami.ubuntu.id
  instance_type         = var.instance_type
  public_subnet_ids     = module.network.public_subnet_ids
  web_security_group_id = module.security.web_security_group_id
  target_group_arn      = module.load_balancer.target_group_arn
  min_size              = var.asg_min_size
  desired_capacity      = var.asg_desired_capacity
  max_size              = var.asg_max_size
  cpu_target            = var.cpu_target
  tags                  = local.common_tags
}

module "application_storage" {
  source = "./modules/storage"

  bucket_name       = "${local.name_prefix}-app-${data.aws_caller_identity.current.account_id}"
  enable_versioning = true
  force_destroy     = true
  tags              = merge(local.common_tags, { Purpose = "ApplicationStorage" })
}

module "additional_storage" {
  for_each = var.additional_buckets
  source   = "./modules/storage"

  bucket_name       = "${local.name_prefix}-${each.key}-${data.aws_caller_identity.current.account_id}"
  enable_versioning = each.value.enable_versioning
  force_destroy     = true
  tags              = merge(local.common_tags, { Purpose = each.value.purpose })
}

resource "aws_s3_bucket" "imported" {
  count = var.imported_bucket_name == null ? 0 : 1

  bucket = var.imported_bucket_name

  tags = merge(local.common_tags, {
    Purpose  = "ImportLab"
    Imported = "true"
  })
}
