output "workspace" {
  value = terraform.workspace
}

output "environment" {
  value = local.environment
}

output "instance_id" {
  value = module.compute.instance_id
}

output "website_url" {
  value = "http://${module.compute.public_ip}"
}

output "application_bucket" {
  value = module.storage.bucket_name
}

output "additional_bucket_names" {
  value = {
    for key, storage_module in module.additional_storage :
    key => storage_module.bucket_name
  }
}

output "cpu_alarm_name" {
  value = module.monitoring.alarm_name
}
