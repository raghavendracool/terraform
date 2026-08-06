# Commands

```bash
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
terraform state list
terraform state show ADDRESS
terraform import ADDRESS ID
terraform plan -replace="ADDRESS"
terraform plan -refresh-only
terraform plan -detailed-exitcode
```

Always run commands from `terraform-live`.
