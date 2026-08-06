variable "name_prefix" { type = string }
variable "instance_id" { type = string }
variable "enable_cpu_alarm" { type = bool }
variable "cpu_threshold" { type = number default = 70 }
variable "common_tags" { type = map(string) }
