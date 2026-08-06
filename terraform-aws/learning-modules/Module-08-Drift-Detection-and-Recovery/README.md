# Module 08 — Drift Detection and Recovery

## Previous State

The single state includes imported and Terraform-created resources.

## Enhancement

Change the EC2 Environment tag outside Terraform, detect detailed exit code 2, and reconcile the state/code/AWS difference.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 8
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Terraform should propose restoring the EC2 Environment tag to the value declared by the single-state configuration.
