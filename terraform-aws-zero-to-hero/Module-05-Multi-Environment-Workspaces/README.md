# Module 05 — Multi-Environment Workspaces

## Previous State

The custom modular application runs in the default workspace as the foundation environment.

## Enhancement in This Module

Use CLI workspaces and an environment settings map to create dev, QA, and production from the same configuration and backend.

## Architecture

```text
S3 backend
        +--> default workspace = foundation
        +--> dev workspace
        +--> qa workspace
        +--> prod workspace
Each workspace has independent state and resources.
```

## Execution

```bash
cd application
cp backend-configs/workspaces.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform workspace new dev
terraform plan
terraform apply

terraform workspace new qa
terraform plan

terraform workspace new prod
terraform plan
```

## Expected Plan

The default workspace remains connected to the Module 04 foundation state. A new workspace creates a separate environment.

## Validation

Run `terraform workspace list`, inspect environment-specific resource names, and view S3 workspace state paths.

## Break-and-Fix Exercise

Create an unsupported workspace called test and run plan. Review the workspace validation failure, then delete the workspace.

## Interview Questions

1. What is a Terraform CLI workspace?
2. Where does a non-default S3 workspace store state?
3. Why do resource names include the workspace?
4. Why should production use stronger isolation than workspaces alone?
5. How does the settings map select CIDRs?
6. Why does the default workspace map to foundation?
7. What happens if two workspaces use the same S3 bucket name?
8. How do you switch workspaces safely?
9. Why should production be plan-only in class?
10. How would separate AWS accounts improve isolation?

## Continue

After validation, continue to Module 06 unless this is the final module.
