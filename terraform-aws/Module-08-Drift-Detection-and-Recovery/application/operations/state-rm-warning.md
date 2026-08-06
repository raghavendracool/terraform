# State Remove Warning

```bash
terraform state rm 'aws_s3_bucket.imported[0]'
```

This removes the Terraform binding but preserves the S3 bucket.

Only use it when the goal is to stop managing the object or as part of a controlled state repair. Re-import the bucket before continuing the course.
