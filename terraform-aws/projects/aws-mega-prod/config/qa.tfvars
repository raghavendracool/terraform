aws_region   = "ap-south-1"
project_name = "sdhub-terraform"
environment  = "qa"

instance_type = "t3.small"

vpc_cidr            = "10.62.0.0/16"
public_subnet_cidrs = ["10.62.1.0/24", "10.62.2.0/24"]

asg_min_size         = 1
asg_desired_capacity = 2
asg_max_size         = 3
cpu_target           = 65

additional_buckets = {
  logs = {
    enable_versioning = true
    purpose           = "Logs"
  }
  backups = {
    enable_versioning = true
    purpose           = "Backups"
  }
  qa-reports = {
    enable_versioning = true
    purpose           = "QAReports"
  }
}

imported_bucket_name = null
