# Module 04 — Custom Network and Variables

## Previous State

The modular EC2 still uses the default VPC.

## Enhancement

Add a custom VPC network module, subnet, Internet Gateway, routing, CIDR variables, and tfvars.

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
