aws_region   = "ap-south-1"
project_name = "sdhub-terraform"
environment  = "prod"

instance_type = "t3.small"

vpc_cidr            = "10.51.0.0/16"
public_subnet_cidrs = ["10.51.1.0/24", "10.51.2.0/24"]

asg_min_size         = 2
asg_desired_capacity = 2
asg_max_size         = 4
cpu_target           = 60

additional_buckets = {
  logs = {
    enable_versioning = true
    purpose           = "Logs"
  }
  backups = {
    enable_versioning = true
    purpose           = "Backups"
  }
  artifacts = {
    enable_versioning = true
    purpose           = "Artifacts"
  }
}

# Keep null unless you are importing an existing external bucket.
imported_bucket_name = null
