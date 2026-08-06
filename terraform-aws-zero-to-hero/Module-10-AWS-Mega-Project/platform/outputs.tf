output "alb_url" {
  value = "http://${module.load_balancer.alb_dns_name}"
}

output "autoscaling_group_name" {
  value = module.autoscaling.autoscaling_group_name
}

output "static_website_url" {
  value = try(module.static_site[0].website_endpoint, null)
}
