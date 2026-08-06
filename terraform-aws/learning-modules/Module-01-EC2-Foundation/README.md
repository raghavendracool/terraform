# Module 01 — EC2 Foundation

## Previous State

No Terraform resources exist.

## Enhancement

Create the first Ubuntu EC2 web server using the default VPC and local state.

## Code Used In This Module

- `stage/main.tf`: Creates one `aws_security_group` for HTTP and one `aws_instance` for Ubuntu web hosting.
- `stage/data.tf`: Reads default VPC, default subnets, and latest Ubuntu AMI.
- `stage/user-data.sh`: Installs NGINX and writes a simple HTML page with instance metadata.
- `stage/locals.tf`: Builds resource naming and common tagging values.

## Files In This Module

- `README.md`: Module overview and expected outcome.
- `stage/versions.tf`: Terraform and provider version constraints.
- `stage/providers.tf`: AWS provider config.
- `stage/variables.tf`: Inputs like region, environment, and instance type.
- `stage/locals.tf`: Local naming and tags.
- `stage/data.tf`: Data sources for AMI, VPC, subnets.
- `stage/main.tf`: Security group and EC2 resources.
- `stage/user-data.sh`: Bootstrap script for the web server.
- `stage/outputs-common.tf` and `stage/outputs.tf`: Output values.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 1
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

One Security Group and one EC2 instance should be created.
