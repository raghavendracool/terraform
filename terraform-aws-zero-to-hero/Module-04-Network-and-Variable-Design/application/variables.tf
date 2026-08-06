variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "tf-zero-to-hero"
}

variable "environment" {
  type    = string
  default = "foundation"

  validation {
    condition     = contains(["foundation", "dev", "qa", "prod"], var.environment)
    error_message = "Use foundation, dev, qa, or prod."
  }
}

variable "vpc_cidr" {
  type    = string
  default = "10.40.0.0/16"

  validation {
    condition     = can(cidrnetmask(var.vpc_cidr))
    error_message = "vpc_cidr must be a valid IPv4 CIDR."
  }
}

variable "public_subnet_cidr" {
  type    = string
  default = "10.40.1.0/24"

  validation {
    condition     = can(cidrnetmask(var.public_subnet_cidr))
    error_message = "public_subnet_cidr must be a valid IPv4 CIDR."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "enable_versioning" {
  type    = bool
  default = true
}
