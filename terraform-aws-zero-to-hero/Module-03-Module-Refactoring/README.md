# Module 03 — Module Refactoring

## Previous State

The EC2 application uses S3 remote state and locking, but all resources are still in the root module.

## Enhancement in This Module

Move the existing Security Group and EC2 instance into a compute child module using moved blocks. Add a secure S3 child module.

## Architecture

```text
Root module
        +--> Compute module
        |     +--> Existing Security Group
        |     +--> Existing EC2
        +--> Storage module
              +--> New secure S3 bucket
```

## Execution

```bash
cd application
cp backend-configs/modern-s3-lock.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform plan
terraform apply
```

## Expected Plan

Terraform should report resource address moves for the Security Group and EC2, not destroy/recreate them. The S3 bucket is new.

## Validation

Confirm `module.compute.aws_instance.web` exists in state and the EC2 instance ID is unchanged.

## Break-and-Fix Exercise

Temporarily remove moved.tf and run plan. Observe the proposed destroy/create, then restore moved.tf before applying.

## Interview Questions

1. What is a root module?
2. What is a child module?
3. What does a module block do?
4. Why are providers configured in the root module?
5. Why must child modules declare provider requirements?
6. Why do addresses change during refactoring?
7. How does a moved block prevent recreation?
8. Can moved blocks remain in the code?
9. How are child module outputs exposed?
10. Why was storage added as a separate module?

## Continue

After validation, continue to Module 04 unless this is the final module.
