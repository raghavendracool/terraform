# AWS Mega Prod - Standalone Project

This is a standalone production-focused Terraform project created from Module 10.
It deploys a full web stack using modules:

- VPC with 2 public subnets
- Security groups for ALB and app instances
- Application Load Balancer + target group + listener
- Launch template + Auto Scaling Group + scaling policy
- Application and additional S3 buckets
- Remote-state backend resources (state S3 bucket and legacy lock table)

## Folder Layout

- `main.tf`: Root module composition
- `modules/network`: VPC and subnets
- `modules/security`: Security groups
- `modules/load-balancer`: ALB resources
- `modules/autoscaling`: LT, ASG, scaling policy
- `modules/storage`: S3 storage modules
- `config/dev.tfvars`: Development environment values
- `config/qa.tfvars`: QA environment values
- `config/prod.tfvars`: Production input values
- `backend.hcl.example`: Backend config template
- `Deploy-All.ps1`: One-click deploy script for dev, qa, and prod

## One-Click Deployment

Run from repository root:

```powershell
cd .\projects\aws-mega-prod
powershell -ExecutionPolicy Bypass -File .\Deploy-All.ps1 -AutoApprove
```

What this script does:

- Resolves AWS account id and generates `backend.hcl`
- Bootstraps backend bucket and lock table (first run)
- Initializes remote backend with workspace-separated state
- Creates/selects `dev`, `qa`, `prod` workspaces
- Runs `plan` and `apply` for each environment with matching tfvars

Useful modes:

```powershell
# Plan only (no apply)
powershell -ExecutionPolicy Bypass -File .\Deploy-All.ps1 -PlanOnly

# Reuse existing backend resources (skip bootstrap)
powershell -ExecutionPolicy Bypass -File .\Deploy-All.ps1 -SkipBackendBootstrap -AutoApprove
```

## End-to-End Deploy with Workspaces

Run from repository root:

```powershell
cd .\projects\aws-mega-prod
terraform fmt -recursive
terraform validate
```

### 0) Create/select Terraform workspace

Use one workspace per environment:

```powershell
terraform workspace list
terraform workspace new dev
terraform workspace new qa
terraform workspace new prod
terraform workspace select dev
```

### 1) Prepare backend config

```powershell
Copy-Item .\backend.hcl.example .\backend.hcl
# Edit backend.hcl and replace <account-id>
```

With `workspace_key_prefix = "env"`, each workspace keeps separate remote state paths:

- `dev`: `env/dev/aws-mega-prod/terraform.tfstate`
- `qa`: `env/qa/aws-mega-prod/terraform.tfstate`
- `prod`: `env/prod/aws-mega-prod/terraform.tfstate`

### 2) Bootstrap backend resources (first run in a new account)

Use local state once to create backend bucket/table resources:

```powershell
terraform init -backend=false
terraform plan -var-file="config/prod.tfvars" -target=aws_s3_bucket.terraform_state -target=aws_s3_bucket_versioning.terraform_state -target=aws_s3_bucket_server_side_encryption_configuration.terraform_state -target=aws_s3_bucket_public_access_block.terraform_state -target=aws_dynamodb_table.terraform_lock_legacy -out="bootstrap-backend.tfplan"
terraform apply "bootstrap-backend.tfplan"
```

### 3) Switch to remote backend and migrate state

```powershell
terraform init -backend-config="backend.hcl" -reconfigure -migrate-state
```

### 4) Plan/apply each workspace with matching tfvars

Dev:
```powershell
terraform workspace select dev
terraform plan -var-file="config/dev.tfvars" -out="dev.tfplan"
terraform show "dev.tfplan"
terraform apply "dev.tfplan"
```

QA:

```powershell
terraform workspace select qa
terraform plan -var-file="config/qa.tfvars" -out="qa.tfplan"
terraform show "qa.tfplan"
terraform apply "qa.tfplan"
```

Prod:

```powershell
terraform workspace select prod
terraform plan -var-file="config/prod.tfvars" -out="prod.tfplan"
terraform show "prod.tfplan"
terraform apply "prod.tfplan"
terraform output
terraform state list
```

### Recommended guardrail

Always keep workspace and tfvars aligned:

- `dev` workspace -> `config/dev.tfvars`
- `qa` workspace -> `config/qa.tfvars`
- `prod` workspace -> `config/prod.tfvars`

## Optional: Import Existing Bucket

If you need to import an existing bucket into this stack:

```powershell
$bucket = "<existing-bucket-name>"
@"
{
  "imported_bucket_name": "$bucket"
}
"@ | Set-Content -Path "import.auto.tfvars.json" -Encoding UTF8
terraform import 'aws_s3_bucket.imported[0]' $bucket
terraform plan -var-file="config/prod.tfvars" -out="prod-with-import.tfplan"
```

## Safety

- Review every saved plan before apply.
- Do not run `terraform destroy` in production.
- Backend state bucket has `prevent_destroy` enabled by design.
