variable "aws_region" { type = string default = "ap-south-1" }
variable "project_name" { type = string default = "tf-zth-mega" }
variable "environment" { type = string default = "dev" }
variable "vpc_cidr" { type = string default = "10.100.0.0/16" }
variable "public_subnet_cidrs" {
  type    = list(string)
  default = ["10.100.1.0/24", "10.100.2.0/24"]
}
variable "instance_type" { type = string default = "t3.micro" }
variable "asg_min_size" { type = number default = 1 }
variable "asg_desired_capacity" { type = number default = 2 }
variable "asg_max_size" { type = number default = 3 }
variable "cpu_target" { type = number default = 70 }
variable "enable_static_website" { type = bool default = true }
