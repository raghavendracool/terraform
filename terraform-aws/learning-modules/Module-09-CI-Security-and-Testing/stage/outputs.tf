output "vpc_id" { value = module.network.vpc_id }
output "instance_id" { value = module.compute.instance_id }
output "website_url" { value = "http://${module.compute.public_ip}" }
output "application_bucket" { value = module.application_storage.bucket_name }

output "additional_bucket_names" {
  value = {
    for key, bucket_module in module.additional_storage :
    key => bucket_module.bucket_name
  }
}

output "cpu_alarm_name" {
  value = module.monitoring.alarm_name
}
