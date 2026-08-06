# Module 06 — Iteration and Lifecycle

## Previous State

The single dev environment uses custom network, compute, and storage modules.

## Enhancement

Add dynamic ingress blocks, extra S3 modules with for_each, an optional CloudWatch alarm with count, conditional values, for expressions, and lifecycle behavior.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 6
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Two additional S3 buckets and one optional CPU alarm are added. Existing core resources remain.
