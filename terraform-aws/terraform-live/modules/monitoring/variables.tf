variable "name_prefix" { type = string }
variable "instance_id" { type = string }
variable "enable_alarm" { type = bool }

variable "threshold" {
  type    = number
  default = 70
}

variable "tags" { type = map(string) }
