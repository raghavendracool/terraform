# Module 05 — Environment Configuration

## Previous State

The custom dev environment is managed by one state.

## Enhancement

Add dev, QA, and production tfvars. Apply only one environment to preserve one state. Explain workspaces without using them in the main project.

## Code Used In This Module

- `stage/config/dev.tfvars`, `qa.tfvars`, `prod.tfvars`: Environment-specific variable sets.
- Root and child modules remain similar to Module 04, but now behavior can be compared across env plans.
- The one-state model is preserved by applying only one selected environment to the same state.

## Files In This Module

- `README.md`: Module objective and usage.
- `WORKSPACES-EXPLAINED.md`: Explanation of workspace behavior and why the course avoids multi-state workspace usage.
- `stage/config/dev.tfvars`, `stage/config/qa.tfvars`, `stage/config/prod.tfvars`: Env files.
- `stage/main.tf`: Network/compute/storage composition.
- `stage/modules/network/*`, `stage/modules/compute/*`, `stage/modules/storage/*`: Child module code.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend resources and migration continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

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
