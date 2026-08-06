# Start Here

## Recommended Class Sequence

### Day 1

- Module 01: Basic EC2
- Module 02: Remote state and locking
- Module 03: Module refactoring
- Module 04: Custom VPC and variables
- Module 05: Workspaces

### Day 2

- Module 06: Iteration and lifecycle
- Module 07: Day-2 operations
- Module 08: Drift management
- Module 09: CI/CD, security, and testing
- Module 10: Mega project walkthrough and selected deployment

## Backend Continuity Rule

Module 01 starts with local state.

Module 02 migrates that local state into S3.

Modules 03–09 must connect to the same:

```text
S3 bucket
state key
AWS account
AWS Region
Terraform workspace
```

A different state key makes Terraform think the infrastructure is new.

## Suggested Classroom Cost Control

- Apply Modules 01–04 in the `default` workspace.
- In Module 05, apply only `dev`.
- Create QA and production workspaces but run plan only.
- Continue Modules 06–09 in `dev`.
- Deploy Module 10 only once as a trainer-led capstone.
