# Reconciliation Scenarios

## Terraform Code Is Correct

```bash
terraform apply
```

## Manual AWS Change Is Approved

Update the HCL or variables and apply.

## New Resource Was Created Manually

Declare it and import it.

## Managed Resource Was Deleted

Terraform normally proposes recreating it.

## Intentionally Stop Managing

Use a reviewed `removed` block or `terraform state rm`.
