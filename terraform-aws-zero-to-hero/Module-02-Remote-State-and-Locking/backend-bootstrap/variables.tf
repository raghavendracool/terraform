variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "state_name_prefix" {
  type    = string
  default = "tf-zero-to-hero"
}

variable "force_destroy_state_bucket" {
  type        = bool
  default     = false
  description = "Enable only during final sandbox cleanup."
}
