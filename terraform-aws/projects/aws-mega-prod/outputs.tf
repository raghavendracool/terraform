output "alb_url" {
  value = "http://${module.load_balancer.alb_dns_name}"
}

output "autoscaling_group_name" {
  value = module.autoscaling.autoscaling_group_name
}

output "application_bucket" {
  value = module.application_storage.bucket_name
}
