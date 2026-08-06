# Module 09 — CI Security and Testing

## Previous State

Drift can be detected locally against the single S3 state.

## Enhancement

Add formatting, validation, TFLint, Checkov, tfsec, Terraform tests, GitHub Actions, Azure DevOps, OIDC, and scheduled drift detection.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 9
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Infrastructure addresses remain the same. This stage mainly adds quality and automation assets.
