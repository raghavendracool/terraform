# Module 02 — Remote State and Locking

## Previous State

The EC2 application is managed by terraform-live/terraform.tfstate.

## Enhancement

Add the S3 state bucket and DynamoDB legacy lock table to the same local state, then migrate that exact state to S3.

## Code Used In This Module

- Keeps Module 01 compute resources intact.
- `stage/backend-resources.tf`: Adds backend infrastructure (S3 bucket, encryption, versioning, public access block, DynamoDB lock table).
- `stage/backend-outputs.tf`: Exposes backend names and key details used by migration scripts.
- After apply, migration script moves local state to S3 without creating a new project state.

## Files In This Module

- `README.md`: Module objective and expected plan.
- `MIGRATION-STEPS.md`: State migration reference steps.
- `stage/backend-resources.tf`: Remote-state resources.
- `stage/backend-outputs.tf`: Backend output values.
- `stage/main.tf`: Existing compute resources from prior stage.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`: Core root configuration files.
- `stage/user-data.sh`: EC2 bootstrap script.
- `stage/outputs-common.tf` and `stage/outputs.tf`: Output values.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 2
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

The EC2 should remain unchanged. S3 backend resources and DynamoDB table are added.
