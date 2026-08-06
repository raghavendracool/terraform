# Module 01 — EC2 Foundation

## Previous State

No Terraform resources exist.

## Enhancement

Create the first Ubuntu EC2 web server using the default VPC and local state.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 1
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

One Security Group and one EC2 instance should be created.
