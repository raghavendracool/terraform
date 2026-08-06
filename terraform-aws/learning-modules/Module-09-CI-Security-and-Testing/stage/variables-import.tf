variable "imported_bucket_name" {
  type        = string
  default     = null
  nullable    = true
  description = "Existing S3 bucket imported into the single course state."
}
