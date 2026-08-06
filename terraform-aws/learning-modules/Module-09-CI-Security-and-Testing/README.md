# Module 09 — CI Security and Testing

## Previous State

Drift can be detected locally against the single S3 state.

## Enhancement

Add formatting, validation, TFLint, Checkov, tfsec, Terraform tests, GitHub Actions, Azure DevOps, OIDC, and scheduled drift detection.

## Code Used In This Module

- Infrastructure composition remains aligned with earlier modules to preserve one-state continuity.
- Adds CI/CD automation assets and security/testing workflows around the Terraform codebase.
- Includes examples for pipeline validation, scanning, and recurring drift checks.

## Files In This Module

- `README.md`: Module objective and quality-automation expectations.
- `github-actions/`: GitHub Actions workflow examples.
- `azure-devops/`: Azure DevOps pipeline examples.
- `stage/main.tf`: Root infrastructure composition retained with prior modules.
- `stage/modules/network/*`, `stage/modules/compute/*`, `stage/modules/storage/*`, `stage/modules/monitoring/*`: Child modules.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend/state continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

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
