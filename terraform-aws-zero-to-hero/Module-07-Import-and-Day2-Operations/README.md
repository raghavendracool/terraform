# Module 07 — Import and Day-2 Operations

## Previous State

The dev environment includes modular network, compute, storage, monitoring, and iteration features.

## Enhancement in This Module

Add an optional imported S3 bucket and operational scripts for import, replace, refresh-only, state inspection, and safe state removal discussion.

## Architecture

```text
Existing dev environment
        +--> Manually created S3 bucket
              +--> Terraform resource declaration
              +--> terraform import
              +--> Managed in the same workspace state
```

## Execution

```bash
cd application
cp backend-configs/workspaces.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform workspace select dev

./operations/create-and-import-bucket.sh
terraform plan
terraform apply
```

## Expected Plan

Before import, Terraform proposes creating the declared bucket. After import, it should manage the existing bucket and propose only configuration changes such as tags.

## Validation

Run state list/show, perform a refresh-only plan, and create a replace plan for the EC2 instance without applying it.

## Break-and-Fix Exercise

Run `terraform state rm` only against a disposable imported bucket after explaining that AWS is preserved. Re-import it afterward.

## Interview Questions

1. What does terraform import change?
2. Does import generate a perfect resource configuration?
3. What does -replace do?
4. Why is taint deprecated?
5. What is refresh-only mode?
6. What does state rm do?
7. Does state rm delete AWS infrastructure?
8. When should state mv be used?
9. What is a moved block?
10. Why should state commands be reviewed carefully?

## Continue

After validation, continue to Module 08 unless this is the final module.
