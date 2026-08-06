# Application — Same EC2, Remote State Added

The EC2 configuration is deliberately unchanged from Module 01.

Use the migration backend first. After demonstrating both lock methods, switch to the modern S3-only lock configuration:

```bash
terraform init -backend-config=backend-modern.hcl -reconfigure
```
