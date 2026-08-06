# Module 06 — Iteration and Lifecycle

## Previous State

The single dev environment uses custom network, compute, and storage modules.

## Enhancement

Add dynamic ingress blocks, extra S3 modules with for_each, an optional CloudWatch alarm with count, conditional values, for expressions, and lifecycle behavior.

## Code Used In This Module

- `stage/main.tf`: Adds `module.additional_storage` with `for_each` and `module.monitoring` with conditional enablement.
- `stage/modules/compute/*`: Accepts `ingress_rules` for dynamic security group rules.
- `stage/modules/monitoring/*`: Creates optional CloudWatch CPU alarm using `count` behavior.
- Environment-aware conditionals control instance sizing and optional resources.

## Files In This Module

- `README.md`: Module scope and expected additions.
- `stage/main.tf`: Iteration and lifecycle composition.
- `stage/modules/monitoring/main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`: Monitoring module files.
- `stage/modules/network/*`, `stage/modules/compute/*`, `stage/modules/storage/*`: Existing child modules with iterative enhancements.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend/state continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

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
