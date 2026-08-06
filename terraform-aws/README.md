# SDHUB DevOps Heros — One State, One Execution Folder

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

## What The Learning-Modules Code Does

Each `learning-modules/Module-XX-.../stage` folder is a full snapshot of the Terraform root for that lesson. The loader script copies that snapshot into `terraform-live`, preserving your existing state and backend files.

Module behavior by stage:

1. Module 01 creates baseline compute in the default VPC: one security group and one Ubuntu EC2 instance with NGINX from user-data.
2. Module 02 adds remote-state infrastructure: S3 backend bucket, encryption, versioning, public-access-block, and a legacy DynamoDB lock table.
3. Module 03 refactors compute/storage into child modules and uses `moved` blocks so resource addresses shift into modules without recreating everything.
4. Module 04 introduces a custom VPC, subnet, Internet Gateway, route table, and route association; compute is moved to the custom network.
5. Module 05 adds environment configuration using tfvars for dev, qa, and prod while still keeping one active state.
6. Module 06 adds iteration and lifecycle patterns: `for_each` additional storage, optional monitoring via `count`, and conditional values.
7. Module 07 adds import and day-2 operations support, including optional imported S3 bucket declarations.
8. Module 08 focuses on drift detection and recovery workflows while retaining the same core architecture.
9. Module 09 keeps infrastructure mostly stable and adds CI, security scanning, and testing assets around it.
10. Module 10 transitions from single EC2 to ALB plus Auto Scaling architecture in the same state.

## Files We Have In Learning Modules

Common stage files used across modules:

- `versions.tf`: Terraform and provider version constraints.
- `providers.tf`: AWS provider configuration and default tags.
- `variables.tf`: Input variables for region, environment, instance type, and module-specific settings.
- `locals.tf`: Name prefix and common tags.
- `data.tf`: Data lookups (AMI, caller identity, availability zones, existing VPC/subnets where relevant).
- `main.tf`: Primary resource and/or module wiring.
- `outputs.tf` and `outputs-common.tf`: Exported values like instance ID, URL, region, environment.

Files introduced progressively:

- Module 01 stage: `user-data.sh` for EC2 bootstrap.
- Module 02 stage: `backend-resources.tf` and `backend-outputs.tf` for remote state resources.
- Module 03+ stage: `backend.tf` for S3 backend block, `moved.tf` for address migration, `modules/compute`, `modules/storage` child modules.
- Module 04+ stage: `modules/network` and `config/dev.tfvars` for custom network and variable-driven plans.
- Module 05 stage: `config/dev.tfvars`, `config/qa.tfvars`, `config/prod.tfvars`, plus `WORKSPACES-EXPLAINED.md`.
- Module 06+ stage: `modules/monitoring` and expanded variable/local patterns for iteration and lifecycle.
- Module 07+ stage: `imported-resource.tf`, `variables-import.tf`, and `operations/` for import and day-2 tasks.
- Module 09 folder: `github-actions/` and `azure-devops/` pipeline examples.
- Module 10 folder: `TRANSITION-NOTES.md` describing intentional replacement from EC2 to ALB+ASG.

High-level learning-modules structure:

- `learning-modules/Module-01-EC2-Foundation`
- `learning-modules/Module-02-Remote-State-and-Locking`
- `learning-modules/Module-03-Refactor-Into-Modules`
- `learning-modules/Module-04-Custom-Network-and-Variables`
- `learning-modules/Module-05-Environment-Configuration`
- `learning-modules/Module-06-Iteration-and-Lifecycle`
- `learning-modules/Module-07-Import-and-Day2-Operations`
- `learning-modules/Module-08-Drift-Detection-and-Recovery`
- `learning-modules/Module-09-CI-Security-and-Testing`
- `learning-modules/Module-10-AWS-Mega-Project`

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

## Backend Cleanup Commands

Use these commands only when you intentionally want a full reset of remote backend resources.

PowerShell example:

```powershell
$bucket = "sdhub-terraform-state-150619449064-ap-south-1"
$table  = "sdhub-terraform-terraform-lock"
$region = "ap-south-1"

# Empty all objects, versions, and delete markers in the versioned bucket
do {
        $json = aws s3api list-object-versions --bucket $bucket --region $region | Out-String
        if ([string]::IsNullOrWhiteSpace($json)) { break }

        $data = $json | ConvertFrom-Json
        $objects = @()

        if ($data.Versions) {
                foreach ($v in $data.Versions) {
                        $objects += @{ Key = $v.Key; VersionId = $v.VersionId }
                }
        }

        if ($data.DeleteMarkers) {
                foreach ($d in $data.DeleteMarkers) {
                        $objects += @{ Key = $d.Key; VersionId = $d.VersionId }
                }
        }

        if ($objects.Count -gt 0) {
                $payload = @{ Objects = $objects; Quiet = $true } | ConvertTo-Json -Depth 8 -Compress
                $tmp = [System.IO.Path]::GetTempFileName()
                Set-Content -Path $tmp -Value $payload -Encoding ascii
                aws s3api delete-objects --bucket $bucket --region $region --delete "file://$tmp"
                Remove-Item $tmp -Force
        }
} while ($objects.Count -gt 0)

# Delete the bucket itself
aws s3api delete-bucket --bucket $bucket --region $region

# Delete legacy DynamoDB lock table
aws dynamodb delete-table --table-name $table --region $region
aws dynamodb wait table-not-exists --table-name $table --region $region

# Verify both are removed
aws s3api head-bucket --bucket $bucket --region $region 1>$null 2>$null
$bucketExists = ($LASTEXITCODE -eq 0)
aws dynamodb describe-table --table-name $table --region $region 1>$null 2>$null
$tableExists = ($LASTEXITCODE -eq 0)
Write-Host ("Bucket exists: " + $bucketExists)
Write-Host ("DynamoDB table exists: " + $tableExists)
```

Expected verification output:

```text
Bucket exists: False
DynamoDB table exists: False
```

## Never Do This

Do not run Terraform inside:

```text
learning-modules/Module-XX-*/stage/
terraform-live/modules/network/
terraform-live/modules/compute/
```

Only `terraform-live` owns the state.
