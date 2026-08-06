output "vpc_id" { value = module.network.vpc_id }
output "instance_id" { value = module.compute.instance_id }
output "website_url" { value = "http://${module.compute.public_ip}" }
output "application_bucket" { value = module.application_storage.bucket_name }
