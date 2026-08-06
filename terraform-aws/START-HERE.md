# Start Here

## 1. Preflight

PowerShell:

```powershell
.\scripts\preflight.ps1
```

## 2. Load Module 01

```powershell
.\scripts\Load-Module.ps1 -Module 1
cd .\terraform-live
```

## 3. Apply

```powershell
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
```

## 4. Continue to Module 02

Return to the repository root:

```powershell
cd ..
.\scripts\Load-Module.ps1 -Module 2
cd .\terraform-live
terraform plan
terraform apply
```

This adds the backend resources to the same local state.

Then migrate:

```powershell
cd ..
.\scripts\Enable-Remote-State.ps1
```

## 5. Continue

For each later module:

```powershell
.\scripts\Load-Module.ps1 -Module 3
cd .\terraform-live
terraform init -backend-config=backend.hcl -reconfigure
terraform state list
terraform plan
terraform apply
```

Before every apply, confirm that `terraform state list` is not unexpectedly empty.
