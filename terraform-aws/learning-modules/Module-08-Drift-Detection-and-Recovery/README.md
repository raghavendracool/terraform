# Module 08 — Drift Detection and Recovery

## Previous State

The single state includes imported and Terraform-created resources.

## Enhancement

Change the EC2 Environment tag outside Terraform, detect detailed exit code 2, and reconcile the state/code/AWS difference.

## Code Used In This Module

- Reuses Module 07 architecture and emphasizes operational workflow over structural changes.
- Drift is intentionally introduced outside Terraform and then detected via plan behavior.
- Code and state are brought back into alignment through review and apply.

## Files In This Module

- `README.md`: Drift scenario and recovery expectations.
- `stage/main.tf`: Core module composition retained for drift demonstration.
- `stage/modules/network/*`, `stage/modules/compute/*`, `stage/modules/storage/*`, `stage/modules/monitoring/*`: Existing managed infrastructure modules.
- `stage/imported-resource.tf` and `stage/variables-import.tf` (if present in stage): Imported resource handling.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend/state continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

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
