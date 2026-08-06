check "supported_workspace" {
  assert {
    condition     = contains(keys(var.environment_settings), local.environment)
    error_message = "Unsupported workspace. Use default, dev, qa, or prod."
  }
}

module "network" {
  source = "./modules/network"

  name_prefix        = local.name_prefix
  vpc_cidr           = local.settings.vpc_cidr
  public_subnet_cidr = local.settings.public_subnet_cidr
  availability_zone  = data.aws_availability_zones.available.names[0]
  common_tags        = local.common_tags
}

module "compute" {
  source = "./modules/compute"

  name_prefix   = local.name_prefix
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = local.settings.instance_type
  vpc_id        = module.network.vpc_id
  subnet_id     = module.network.public_subnet_id
  common_tags   = local.common_tags
}

module "storage" {
  source = "./modules/storage"

  bucket_name       = "${local.name_prefix}-app-${data.aws_caller_identity.current.account_id}"
  enable_versioning = var.enable_versioning
  common_tags       = merge(local.common_tags, { Purpose = "ApplicationStorage" })
}
