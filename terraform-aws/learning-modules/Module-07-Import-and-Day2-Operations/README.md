# Module 07 — Import and Day2 Operations

## Previous State

The state contains modular application resources, extra buckets, and monitoring.

## Enhancement

Declare an optional existing S3 bucket, import it into the same state, and practice replace, refresh-only, state list/show/mv/rm.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 7
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

After import, Terraform should manage the existing bucket instead of creating another one.
