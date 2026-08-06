output "instance_id" {
  value = module.compute.instance_id
}

output "public_ip" {
  value = module.compute.public_ip
}

output "website_url" {
  value = "http://${module.compute.public_ip}"
}

output "application_bucket" {
  value = module.storage.bucket_name
}
