# Day-2 Commands

```powershell
terraform state list
terraform state show module.compute.aws_instance.web
terraform plan -replace="module.compute.aws_instance.web"
terraform plan -refresh-only
```

`terraform state rm` preserves the AWS object and removes only the Terraform binding. Use it only in a disposable exercise and re-import the resource afterward.
