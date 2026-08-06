variable "imported_bucket_name" {
  type        = string
  default     = null
  nullable    = true
  description = "Existing S3 bucket name to import. Null disables the resource."
}
