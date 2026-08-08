# Start Here - One State, Progressive Modules

Run Terraform only from:

```text
terraform-live
```

The folders under `learning-modules` are source snapshots. Never run Terraform from those folders.

## Quick Command Index

Use this when you want the shortest repeatable command set per module.

| Module | Load | Plan | Apply |
|---:|---|---|---|
| 01 | `.\scripts\Load-Module.ps1 -Module 1` | `terraform plan -out="module-01.tfplan"` | `terraform apply "module-01.tfplan"` |
| 02 | `.\scripts\Load-Module.ps1 -Module 2` | `terraform plan -out="module-02-local.tfplan"` | `terraform apply "module-02-local.tfplan"` |
| 03 | `.\scripts\Load-Module.ps1 -Module 3` | `terraform plan -out="module-03.tfplan"` | `terraform apply "module-03.tfplan"` |
| 04 | `.\scripts\Load-Module.ps1 -Module 4` | `terraform plan -out="module-04.tfplan"` | `terraform apply "module-04.tfplan"` |
| 05 | `.\scripts\Load-Module.ps1 -Module 5` | `terraform plan -var-file="config/dev.tfvars" -out="module-05-dev.tfplan"` | `terraform apply "module-05-dev.tfplan"` |
| 06 | `.\scripts\Load-Module.ps1 -Module 6` | `terraform plan -out="module-06.tfplan"` | `terraform apply "module-06.tfplan"` |
| 07 | `.\scripts\Load-Module.ps1 -Module 7` | `terraform plan -out="module-07.tfplan"` | `terraform apply "module-07.tfplan"` |
| 08 | `.\scripts\Load-Module.ps1 -Module 8` | `terraform plan -out="module-08.tfplan"` | `terraform apply "module-08.tfplan"` |
| 09 | `.\scripts\Load-Module.ps1 -Module 9` | `terraform plan -out="module-09.tfplan"` | `terraform apply "module-09.tfplan"` |
| 10 | `.\scripts\Load-Module.ps1 -Module 10` | `terraform plan -out="module-10.tfplan"` | `terraform apply "module-10.tfplan"` |

Always run from `terraform-live` after loading a module and re-run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
```

## Module 01 - EC2 Foundation

From the repository root:

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
.\scripts\preflight.ps1
.\scripts\Load-Module.ps1 -Module 1
cd .\terraform-live
```

Run:

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out="module-01.tfplan"
terraform show "module-01.tfplan"
terraform apply "module-01.tfplan"
terraform output
terraform state list
```

Do not destroy Module 01.

## Module 02 - Remote State

Return to the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 2
cd .\terraform-live
```

Add backend resources to the same local state:

```powershell
terraform fmt -recursive
terraform validate
terraform plan -out="module-02-local.tfplan"
terraform show "module-02-local.tfplan"
terraform apply "module-02-local.tfplan"
terraform state list
```

Migrate the same state to S3:

```powershell
cd ..
.\scripts\Enable-Remote-State.ps1
```

Validate:

```powershell
cd .\terraform-live
terraform state list
terraform plan
```

Switch from legacy DynamoDB locking to S3-native locking:

```powershell
cd ..
.\scripts\Switch-To-S3-Native-Locking.ps1
cd .\terraform-live
terraform init -backend-config="backend.hcl" -reconfigure
terraform state list
terraform plan
```

## Module 03 - Refactor into Child Modules

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 3
cd .\terraform-live
```

Initialize and validate:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
```

Create a saved plan:

```powershell
terraform plan -out="module-03.tfplan"
terraform show "module-03.tfplan"
```

Expected:

```text
aws_instance.web
	moved to module.compute.aws_instance.web

aws_security_group.web
	moved to module.compute.aws_security_group.web

Plan: 4 to add, 1 to change, 0 to destroy
```

The four creates are the application S3 bucket, versioning, encryption configuration, and public-access block.

The one in-place change adds the common tags to the existing EC2 instance.

Apply:

```powershell
terraform apply "module-03.tfplan"
terraform state list
```

Expected addresses include:

```text
module.compute.aws_instance.web
module.compute.aws_security_group.web
module.application_storage.aws_s3_bucket.this
```

## Safety Check Before Any Later Apply

From `terraform-live`, always review a saved plan before apply:

```powershell
terraform state list
terraform plan -out="review.tfplan"
terraform show "review.tfplan"
```

## Module 04 - Custom Network and Variables

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 4
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-04.tfplan"
terraform show "module-04.tfplan"
```

Expected: network resources are added, and EC2 plus Security Group are replaced because compute moves from default VPC to custom VPC.

Apply:

```powershell
terraform apply "module-04.tfplan"
terraform state list
```

## Module 05 - Environment Configuration

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 5
cd .\terraform-live
```

Run (dev baseline):

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -var-file="config/dev.tfvars" -out="module-05-dev.tfplan"
terraform show "module-05-dev.tfplan"
```

Expected: dev plan should usually show no major changes if Module 04 was applied cleanly.

Optional learning-only comparisons (do not apply unless intentional):

```powershell
terraform plan -var-file="config/qa.tfvars" -out="module-05-qa.tfplan"
terraform show "module-05-qa.tfplan"
terraform plan -var-file="config/prod.tfvars" -out="module-05-prod.tfplan"
terraform show "module-05-prod.tfplan"
```

Apply dev plan only when expected:

```powershell
terraform apply "module-05-dev.tfplan"
terraform state list
```

## Module 06 - Iteration and Lifecycle

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 6
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-06.tfplan"
terraform show "module-06.tfplan"
```

Expected: additional iteration-driven resources appear, while core foundation resources remain managed by the same state.

Apply:

```powershell
terraform apply "module-06.tfplan"
terraform state list
```

## Module 07 - Import and Day2 Operations

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 7
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-07.tfplan"
terraform show "module-07.tfplan"
```

If this module requires importing an existing S3 bucket, run this manual import flow first, then re-run plan.

```powershell
$region = if ($env:AWS_REGION) { $env:AWS_REGION } else { "ap-south-1" }
$account = aws sts get-caller-identity --query Account --output text
$timestamp = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
$bucket = "tf-import-$account-$timestamp"

if ($region -eq "ap-south-1") {
	aws s3api create-bucket --bucket $bucket --region $region
}
else {
	aws s3api create-bucket --bucket $bucket --region $region --create-bucket-configuration "LocationConstraint=$region"
}

@"
{
	"imported_bucket_name": "$bucket"
}
"@ | Set-Content -Path "import.auto.tfvars.json" -Encoding UTF8

# Verify the bucket exists in AWS before import
aws s3api list-buckets --query "Buckets[?Name=='$bucket'].Name" --output text
aws s3api head-bucket --bucket $bucket

terraform import 'aws_s3_bucket.imported[0]' $bucket

# Verify the imported address is now in Terraform state
terraform state list | Select-String "aws_s3_bucket.imported"
terraform state show 'aws_s3_bucket.imported[0]'

terraform plan -out="module-07.tfplan"
terraform show "module-07.tfplan"
```

Apply:

```powershell
terraform apply "module-07.tfplan"
terraform state list
```

## Module 08 - Drift Detection and Recovery

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 8
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-08.tfplan"
terraform show "module-08.tfplan"
```

Expected: this module demonstrates drift detection and correction. Review unexpected tag/value changes before apply.

Apply:

```powershell
terraform apply "module-08.tfplan"
terraform state list
```

## Module 09 - CI Security and Testing

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 9
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-09.tfplan"
terraform show "module-09.tfplan"
```

Expected: infrastructure addresses should mostly remain stable; this stage adds quality, policy, and pipeline assets.

Apply:

```powershell
terraform apply "module-09.tfplan"
terraform state list
```

## Module 10 - AWS Mega Project

From the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 10
cd .\terraform-live
```

Run:

```powershell
terraform init -backend-config="backend.hcl" -reconfigure
terraform fmt -recursive
terraform validate
terraform state list
terraform plan -out="module-10.tfplan"
terraform show "module-10.tfplan"
```

Important: Module 10 intentionally replaces the standalone EC2 design with an ALB, Launch Template, and Auto Scaling Group. Review `TRANSITION-NOTES.md` before allowing destruction.

Apply only after careful review:

```powershell
terraform apply "module-10.tfplan"
terraform state list
```

## Standalone Project - AWS Mega Prod

Use this when you want a separate production project instead of the progressive module flow.

Project location:

```text
projects/aws-mega-prod
```

Run from repository root:

```powershell
cd .\projects\aws-mega-prod
terraform fmt -recursive
terraform validate
Copy-Item .\backend.hcl.example .\backend.hcl
terraform init -backend=false
terraform plan -var-file="config/prod.tfvars" -target=aws_s3_bucket.terraform_state -target=aws_s3_bucket_versioning.terraform_state -target=aws_s3_bucket_server_side_encryption_configuration.terraform_state -target=aws_s3_bucket_public_access_block.terraform_state -target=aws_dynamodb_table.terraform_lock_legacy -out="bootstrap-backend.tfplan"
terraform apply "bootstrap-backend.tfplan"
terraform init -backend-config="backend.hcl" -reconfigure -migrate-state
terraform plan -var-file="config/prod.tfvars" -out="prod.tfplan"
terraform show "prod.tfplan"
terraform apply "prod.tfplan"
terraform output
terraform state list
```

Read project-specific notes and import steps in:

```text
projects/aws-mega-prod/README.md
```

The standalone project supports full workspace-based deployment with:

- `terraform workspace` for `dev`, `qa`, and `prod`
- matching `config/dev.tfvars`, `config/qa.tfvars`, and `config/prod.tfvars`
- backend state separation per workspace

## Before Every Apply

Confirm:

```powershell
terraform state list
terraform plan -out="review.tfplan"
terraform show "review.tfplan"
```

Never apply when:

- State is unexpectedly empty.
- Backend bucket or state key is wrong.
- An unexplained destroy or replacement appears.
