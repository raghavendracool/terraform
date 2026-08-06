# Module 02 — Remote State and Locking

## Previous State

Module 01 manages one EC2 instance using local state.

## Enhancement in This Module

Create a private S3 state bucket and DynamoDB lock table, migrate the existing local state, demonstrate legacy DynamoDB locking, and finish with modern S3 native locking.

## Architecture

```text
Application infrastructure (unchanged)
        |
        +--> S3 remote state bucket
        +--> DynamoDB lock table (legacy learning)
        +--> S3 .tflock object (current locking)
```

## Execution

```bash
cd backend-bootstrap
terraform init
terraform apply
terraform output

cd ../application
cp backend-configs/migration-both.hcl.example backend.hcl
# Replace bucket and table values.
./transition/copy-local-state-from-module-01.sh
terraform init -backend-config=backend.hcl -migrate-state
terraform plan
```

## Expected Plan

The backend resources are new. The application plan should show no EC2 recreation when the Module 01 state is migrated correctly.

## Validation

Run `terraform state list`, inspect the S3 state object, and demonstrate a concurrent operation lock.

## Break-and-Fix Exercise

Change the backend key intentionally, run init and plan, observe Terraform trying to create everything, then restore the correct key before applying.

## Interview Questions

1. What information is stored in state?
2. Why is state sensitive?
3. Why use S3 instead of local state?
4. What does state locking prevent?
5. What is use_lockfile?
6. Why is DynamoDB locking now a legacy topic?
7. What does -migrate-state do?
8. What happens when the wrong state key is used?
9. Why must backend bootstrap be separate?
10. Why should the state bucket be versioned?

## Continue

After validation, continue to Module 03 unless this is the final module.
