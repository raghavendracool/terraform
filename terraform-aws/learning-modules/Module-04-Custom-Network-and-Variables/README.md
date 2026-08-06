# Module 04 — Custom Network and Variables

## Previous State

The modular EC2 still uses the default VPC.

## Enhancement

Add a custom VPC network module, subnet, Internet Gateway, routing, CIDR variables, and tfvars.

## Code Used In This Module

- `stage/modules/network/*`: Defines VPC, public subnet, Internet Gateway, route table, and association.
- `stage/main.tf`: Connects compute module to custom VPC/subnet outputs.
- `stage/config/dev.tfvars`: Provides environment-specific values for CIDRs and settings.
- Existing storage and compute modules continue with shared tags and naming.

## Files In This Module

- `README.md`: Module intent and expected replacements.
- `stage/main.tf`: Root module composition with network + compute + storage.
- `stage/modules/network/main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`: Network module files.
- `stage/modules/compute/*` and `stage/modules/storage/*`: Reused child modules.
- `stage/config/dev.tfvars`: Dev environment variable file.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend and migration files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 4
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

Network resources are added. EC2 and Security Group are replaced because they move to another VPC.
