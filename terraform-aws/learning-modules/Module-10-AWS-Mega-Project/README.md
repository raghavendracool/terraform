# Module 10 — AWS Mega Project

## Previous State

The single state manages one EC2 application, custom VPC, S3 buckets, monitoring, imports, and drift controls.

## Enhancement

Transform the web tier into a Multi-AZ Application Load Balancer and Auto Scaling Group while retaining the same VPC, backend, storage resources, and state file.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 10
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

The standalone EC2 and its Security Group are removed. ALB, Launch Template, Auto Scaling Group, second subnet, and scaling policy are added.
