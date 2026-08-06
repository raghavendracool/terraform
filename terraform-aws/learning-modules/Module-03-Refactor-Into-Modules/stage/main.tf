module "compute" {
  source = "./modules/compute"

  name_prefix   = local.name_prefix
  vpc_id        = data.aws_vpc.default.id
  subnet_id     = sort(data.aws_subnets.default.ids)[0]
  ami_id        = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  tags          = local.common_tags
}

module "application_storage" {
  source = "./modules/storage"

  bucket_name       = "${local.name_prefix}-app-${data.aws_caller_identity.current.account_id}"
  enable_versioning = true
  force_destroy     = true
  tags              = merge(local.common_tags, { Purpose = "ApplicationStorage" })
}
