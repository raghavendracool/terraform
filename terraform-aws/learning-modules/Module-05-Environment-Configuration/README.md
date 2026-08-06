# Module 05 — Environment Configuration

## Previous State

The custom dev environment is managed by one state.

## Enhancement

Add dev, QA, and production tfvars. Apply only one environment to preserve one state. Explain workspaces without using them in the main project.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 5
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Using dev.tfvars should show no change. QA/prod plans show how the same state would be transformed.
