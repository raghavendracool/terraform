# Terraform AWS Zero-to-Hero

A progressive, hands-on Terraform learning repository for AWS.

The same application evolves module by module. Students do not complete disconnected examples. They begin with one Ubuntu EC2 server and continuously improve it until it becomes a modular, multi-environment, remotely managed, drift-controlled, tested, and automated AWS platform.

## Learning Evolution

```mermaid
flowchart LR
    M1[01 Basic EC2] --> M2[02 Remote State + Locking]
    M2 --> M3[03 Child Modules + S3]
    M3 --> M4[04 Custom VPC + Variables]
    M4 --> M5[05 Dev QA Prod Workspaces]
    M5 --> M6[06 count for_each Dynamic Lifecycle]
    M6 --> M7[07 Import Replace Refresh]
    M7 --> M8[08 Drift Detection and Recovery]
    M8 --> M9[09 CI Security Testing]
    M9 --> M10[10 Highly Available Mega Project]
```

## Module Map

| Module | Enhancement | Main Practical Result |
|---:|---|---|
| 01 | First Terraform configuration | Ubuntu EC2 and NGINX in the default VPC |
| 02 | Remote state and locking | Existing EC2 state migrated to S3; DynamoDB and S3 locking demonstrated |
| 03 | Module refactoring | Existing EC2 moved into a child module without recreation; secure S3 added |
| 04 | Network and variable design | Custom VPC, subnet, route, reusable modules, tfvars |
| 05 | Multi-environment workspaces | Foundation, dev, QA, and production state separation |
| 06 | Iteration and lifecycle | `for_each`, `count`, dynamic blocks, conditions, for expressions |
| 07 | Day-2 operations | Import, replace, refresh-only, moved/state commands |
| 08 | Drift control | Manual AWS change, detection, reconciliation |
| 09 | CI, security, and tests | GitHub Actions, Azure DevOps, OIDC, TFLint, Checkov, tfsec, tests |
| 10 | AWS mega project | ALB, Launch Template, ASG, Multi-AZ Ubuntu web tier, scaling, S3 website |

## Student Workflow

For each module:

1. Read **Previous State**.
2. Review **Enhancement in This Module**.
3. Compare the previous and current architecture.
4. Initialize the same remote backend.
5. Run `terraform plan`.
6. Predict which resources will be created, updated, moved, or replaced.
7. Apply and validate.
8. Complete the break-and-fix exercise.
9. Continue to the next module.

## Prerequisites

- AWS sandbox account
- Terraform 1.15.8
- AWS CLI v2
- Git
- Ubuntu, WSL, or Git Bash
- Permissions for EC2, VPC, S3, DynamoDB, CloudWatch, IAM, ELB, and Auto Scaling labs

Run:

```bash
chmod +x scripts/*.sh
./scripts/preflight.sh
```

## Important Safety Rules

- Never commit state files, plan files, private keys, AWS keys, backend files, or secret tfvars.
- Use a sandbox AWS account.
- Review every plan before applying.
- Keep the same backend bucket, state key, and workspace while progressing through Modules 02–09.
- Do not run two applies against the same state concurrently.
- Destroy student environments after class.
- The mega project creates an Application Load Balancer and other chargeable resources.

## Current Terraform Practices Used Here

- Terraform 1.15.8
- S3 native state locking with `use_lockfile = true`
- DynamoDB locking retained only for legacy learning and migration
- `-replace` instead of deprecated taint workflows
- refresh-only mode instead of standalone `terraform refresh`
- `moved` blocks when refactoring resources into modules
- OIDC for GitHub-to-AWS authentication
