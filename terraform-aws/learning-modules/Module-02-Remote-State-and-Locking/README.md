# Module 02 — Remote State and Locking

## Previous State

The EC2 application is managed by terraform-live/terraform.tfstate.

## Enhancement

Add the S3 state bucket and DynamoDB legacy lock table to the same local state, then migrate that exact state to S3.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 2
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

The EC2 should remain unchanged. S3 backend resources and DynamoDB table are added.
