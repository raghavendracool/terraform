# Module 10 — AWS Mega Project

## Previous State

The single state manages one EC2 application, custom VPC, S3 buckets, monitoring, imports, and drift controls.

## Enhancement

Transform the web tier into a Multi-AZ Application Load Balancer and Auto Scaling Group while retaining the same VPC, backend, storage resources, and state file.

## Code Used In This Module

- `stage/main.tf`: Replaces standalone compute with dedicated modules for security, load balancing, and autoscaling.
- `stage/modules/network/*`: Expands to multi-subnet design for multi-AZ traffic distribution.
- `stage/modules/security/*`: Splits ALB and app security group concerns.
- `stage/modules/load-balancer/*`: Creates ALB, target group, and listener resources.
- `stage/modules/autoscaling/*`: Creates launch template, ASG, and target-tracking scaling policy.
- Existing application/additional storage resources are retained in the same state.

## Files In This Module

- `README.md`: Module objective and expected transition behavior.
- `TRANSITION-NOTES.md`: Explicit replacement and migration notes for this stage.
- `stage/main.tf`: Mega-project module wiring.
- `stage/modules/network/*`, `stage/modules/security/*`, `stage/modules/load-balancer/*`, `stage/modules/autoscaling/*`, `stage/modules/storage/*`: Child module code.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend/state continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 10
cd .\terraform-live
terraform state list
terraform plan
```

## Expected Plan

The standalone EC2 and its Security Group are removed. ALB, Launch Template, Auto Scaling Group, second subnet, and scaling policy are added.
