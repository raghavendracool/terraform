variable "aws_region" {
  description = "AWS Region used by the course."
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Lowercase project name used in resource names."
  type        = string
  default     = "sdhub-terraform"

  validation {
    condition     = can(regex("^[a-z0-9-]+$", var.project_name))
    error_message = "project_name must contain only lowercase letters, numbers, and hyphens."
  }
}

variable "environment" {
  description = "Optional environment override. If null, terraform.workspace is used."
  type        = string
  default     = null
  nullable    = true

  validation {
    condition     = var.environment == null || contains(["dev", "qa", "prod"], var.environment)
    error_message = "environment must be null, dev, qa, or prod."
  }
}

variable "instance_type" {
  description = "EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "vpc_cidr" {
  type    = string
  default = "10.41.0.0/16"
}

variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.41.1.0/24", "10.41.2.0/24"]
}

variable "asg_min_size" {
  type    = number
  default = 1
}

variable "asg_desired_capacity" {
  type    = number
  default = 2
}

variable "asg_max_size" {
  type    = number
  default = 3
}

variable "cpu_target" {
  type    = number
  default = 70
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

variable "imported_bucket_name" {
  type     = string
  default  = null
  nullable = true
}
