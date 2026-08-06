# Why the Main Project Does Not Use Workspaces

Terraform workspaces create separate state instances.

```bash
terraform workspace new dev
terraform workspace new qa
terraform workspace new prod
```

That is useful when separate states are desired, but this course intentionally keeps one state.

For class:

```bash
terraform plan -var-file=config/dev.tfvars
terraform plan -var-file=config/qa.tfvars
terraform plan -var-file=config/prod.tfvars
```

Apply only the chosen environment, normally dev.
