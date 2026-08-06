# Terraform Command Guide

## Standard Workflow

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
terraform output
terraform destroy
```

## Backend

```bash
terraform init -backend-config=backend.hcl
terraform init -backend-config=backend.hcl -migrate-state
terraform init -backend-config=backend.hcl -reconfigure
```

## State

```bash
terraform state list
terraform state show ADDRESS
terraform state mv OLD NEW
terraform state rm ADDRESS
terraform state pull > state-backup.json
```

## Workspaces

```bash
terraform workspace list
terraform workspace new dev
terraform workspace select dev
terraform workspace show
```

## Import and Operations

```bash
terraform import ADDRESS REMOTE_ID
terraform plan -replace="ADDRESS"
terraform apply -replace="ADDRESS"
terraform plan -refresh-only
terraform apply -refresh-only
```

## Drift

```bash
terraform plan -detailed-exitcode
echo $?
```

- `0`: no changes
- `1`: error
- `2`: changes detected

## Quality

```bash
terraform fmt -check -recursive
terraform init -backend=false
terraform validate
tflint --init
tflint --recursive
checkov -d .
tfsec .
terraform test
```
