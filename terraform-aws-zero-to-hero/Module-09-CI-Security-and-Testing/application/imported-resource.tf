resource "aws_s3_bucket" "imported" {
  count = var.imported_bucket_name == null ? 0 : 1

  bucket = var.imported_bucket_name

  tags = merge(local.common_tags, {
    Purpose  = "ImportedResourceLab"
    Imported = "true"
  })
}

resource "aws_s3_bucket_public_access_block" "imported" {
  count = var.imported_bucket_name == null ? 0 : 1

  bucket = aws_s3_bucket.imported[0].id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
