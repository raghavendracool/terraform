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
  }))

  default = {
    foundation = {
      vpc_cidr           = "10.40.0.0/16"
      public_subnet_cidr = "10.40.1.0/24"
      instance_type      = "t3.micro"
    }
    dev = {
      vpc_cidr           = "10.41.0.0/16"
      public_subnet_cidr = "10.41.1.0/24"
      instance_type      = "t3.micro"
    }
    qa = {
      vpc_cidr           = "10.42.0.0/16"
      public_subnet_cidr = "10.42.1.0/24"
      instance_type      = "t3.micro"
    }
    prod = {
      vpc_cidr           = "10.43.0.0/16"
      public_subnet_cidr = "10.43.1.0/24"
      instance_type      = "t3.small"
    }
  }
}

variable "enable_versioning" {
  type    = bool
  default = true
}
