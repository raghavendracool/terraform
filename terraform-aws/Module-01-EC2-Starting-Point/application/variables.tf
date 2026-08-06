variable "aws_region" {
  type        = string
  description = "AWS Region."
  default     = "ap-south-1"
}

variable "project_name" {
  type        = string
  description = "Project name."
  default     = "tf-zero-to-hero"
}

variable "environment" {
  type        = string
  description = "Environment name."
  default     = "foundation"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}
