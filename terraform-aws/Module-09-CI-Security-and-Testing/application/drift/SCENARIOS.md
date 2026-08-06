# Drift Reconciliation Scenarios

## Code Is Correct

Run apply to restore AWS.

## Manual Change Is Approved

Update the HCL or variables, review the plan, and apply.

## Someone Created a New Resource

Declare and import it.

## Managed Resource Was Deleted

Terraform normally proposes recreating it.

## Stop Managing Intentionally

Use a `removed` block or reviewed `terraform state rm`.
