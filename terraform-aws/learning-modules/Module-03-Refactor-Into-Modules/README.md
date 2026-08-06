# Module 03 — Refactor Into Modules

## Previous State

EC2 and Security Group are root resources in one remote state.

## Enhancement

Move them into a compute child module with moved blocks and add a secure application S3 module.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 3
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Terraform should move resource addresses without recreating EC2. One application S3 bucket is added.
