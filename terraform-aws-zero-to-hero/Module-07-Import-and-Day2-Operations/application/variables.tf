variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "tf-zero-to-hero"
}

variable "default_environment" {
  type    = string
  default = "foundation"
}

variable "environment_settings" {
  type = map(object({
    vpc_cidr           = string
    public_subnet_cidr = string
    instance_type      = string
    enable_cpu_alarm   = bool
    cpu_threshold      = number
  }))

  default = {
    foundation = {
      vpc_cidr           = "10.40.0.0/16"
      public_subnet_cidr = "10.40.1.0/24"
      instance_type      = "t3.micro"
      enable_cpu_alarm   = false
      cpu_threshold      = 80
    }
    dev = {
      vpc_cidr           = "10.41.0.0/16"
      public_subnet_cidr = "10.41.1.0/24"
      instance_type      = "t3.micro"
      enable_cpu_alarm   = true
      cpu_threshold      = 70
    }
    qa = {
      vpc_cidr           = "10.42.0.0/16"
      public_subnet_cidr = "10.42.1.0/24"
      instance_type      = "t3.micro"
      enable_cpu_alarm   = true
      cpu_threshold      = 75
    }
    prod = {
      vpc_cidr           = "10.43.0.0/16"
      public_subnet_cidr = "10.43.1.0/24"
      instance_type      = "t3.small"
      enable_cpu_alarm   = true
      cpu_threshold      = 70
    }
  }
}

variable "additional_buckets" {
  type = map(object({
    enable_versioning = bool
    purpose           = string
  }))

  default = {
    logs = {
      enable_versioning = true
      purpose           = "Logs"
    }
    backups = {
      enable_versioning = true
      purpose           = "Backups"
    }
  }
}

variable "enable_versioning" {
  type    = bool
  default = true
}
