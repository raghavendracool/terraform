aws_region   = "ap-south-1"
project_name = "sdhub-terraform"
environment  = "dev"

instance_type = "t3.micro"

vpc_cidr            = "10.61.0.0/16"
public_subnet_cidrs = ["10.61.1.0/24", "10.61.2.0/24"]

asg_min_size         = 1
asg_desired_capacity = 1
asg_max_size         = 2
cpu_target           = 70

additional_buckets = {
  logs = {
    enable_versioning = true
    purpose           = "Logs"
  }
  backups = {
    enable_versioning = true
    purpose           = "Backups"
  }
}

imported_bucket_name = null
