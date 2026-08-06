variable "bucket_name" { type = string }
variable "enable_versioning" { type = bool default = true }
variable "common_tags" { type = map(string) default = {} }
variable "force_destroy" { type = bool default = true }
