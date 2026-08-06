# Module 03 — Refactor Into Modules

## Previous State

EC2 and Security Group are root resources in one remote state.

## Enhancement

Move them into a compute child module with moved blocks and add a secure application S3 module.

## Code Used In This Module

- `stage/main.tf`: Rewires root into `module.compute` and `module.application_storage`.
- `stage/moved.tf`: Preserves state continuity by moving resource addresses from root to module paths.
- `stage/modules/compute/*`: Encapsulates EC2 + security group logic.
- `stage/modules/storage/*`: Encapsulates application S3 bucket and security controls.
- `stage/backend.tf`: Enables backend block for remote S3 state.

## Files In This Module

- `README.md`: Module overview and expected behavior.
- `stage/backend.tf`: S3 backend block.
- `stage/moved.tf`: Address migration rules.
- `stage/main.tf`: Module wiring.
- `stage/modules/compute/main.tf`, `variables.tf`, `outputs.tf`, `user-data.sh`, `versions.tf`: Compute module files.
- `stage/modules/storage/main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`: Storage module files.
- `stage/backend-resources.tf` and `stage/backend-outputs.tf`: Backend resources and outputs retained in state.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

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
