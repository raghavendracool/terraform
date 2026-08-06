module "network" {
  source = "./modules/network"

  name_prefix        = local.name_prefix
  vpc_cidr           = var.vpc_cidr
  public_subnet_cidr = var.public_subnet_cidr
  availability_zone  = data.aws_availability_zones.available.names[0]
  tags               = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  name_prefix   = local.name_prefix
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.public_subnet_id
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = var.environment == "prod" ? "t3.small" : var.instance_type
  ingress_rules = local.ingress_rules
  tags          = local.common_tags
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

module "monitoring" {
  source = "./modules/monitoring"

  name_prefix  = local.name_prefix
  instance_id  = module.compute.instance_id
  enable_alarm = var.enable_cpu_alarm
  threshold    = 70
  tags         = local.common_tags
}
