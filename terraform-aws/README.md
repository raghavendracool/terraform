# Terraform AWS Zero-to-Hero — One State, One Execution Folder

This edition uses **one Terraform root configuration and one logical state throughout the complete learning path**.

Students never run Terraform inside the module lesson folders.

They always run Terraform here:

```text
terraform-live/
```

The module folders contain the source snapshot for each learning stage. A loader script copies the selected stage into `terraform-live` while preserving:

- `.terraform/`
- `.terraform.lock.hcl`
- `terraform.tfstate`
- `terraform.tfstate.backup`
- `backend.hcl`

## State Evolution

```text
Module 01
Local terraform-live/terraform.tfstate
        |
        | Module 02: terraform init -migrate-state
        v
One S3 state object
s3://STATE-BUCKET/terraform-aws/main/terraform.tfstate
        |
        +--> Module 03 enhancements
        +--> Module 04 enhancements
        +--> Module 05 enhancements
        +--> Module 06 enhancements
        +--> Module 07 enhancements
        +--> Module 08 enhancements
        +--> Module 09 enhancements
        +--> Module 10 mega-project transition
```

## Important Workspace Decision

Terraform workspaces create separate state instances. Therefore, the main progressive project does **not** use workspaces.

Workspaces are explained in Module 05, but dev, QA, and production are demonstrated through `.tfvars` plans while only one selected environment is applied to the single course state.

For real production isolation, use separate states and preferably separate AWS accounts.

## Progressive Modules

| Module | Enhancement to the same state |
|---:|---|
| 01 | Create Ubuntu EC2 and NGINX |
| 02 | Add S3 backend and DynamoDB legacy locking, then migrate the same state |
| 03 | Refactor EC2 into child modules using `moved` blocks; add secure S3 |
| 04 | Add custom VPC, subnet, route, and stronger variable design |
| 05 | Add dev/QA/prod tfvars; explain why workspaces would create more states |
| 06 | Add `for_each`, `count`, dynamic blocks, conditions, and lifecycle |
| 07 | Import an existing S3 bucket; practice replace and refresh-only |
| 08 | Create and repair infrastructure drift |
| 09 | Add CI/CD, security scans, and Terraform tests |
| 10 | Transform the same state into an ALB and Auto Scaling mega project |

## Start

PowerShell:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\preflight.ps1
.\scripts\Load-Module.ps1 -Module 1
cd .\terraform-live
terraform init
terraform plan
terraform apply
```

Git Bash:

```bash
bash scripts/preflight.sh
bash scripts/load-module.sh 1
cd terraform-live
terraform init
terraform plan
terraform apply
```

## Never Do This

Do not run Terraform inside:

```text
learning-modules/Module-XX-*/stage/
terraform-live/modules/network/
terraform-live/modules/compute/
```

Only `terraform-live` owns the state.
