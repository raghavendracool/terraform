# Module 08 — Drift Detection and Recovery

## Previous State

The dev environment is fully modular and includes an imported resource.

## Enhancement in This Module

Change the EC2 Environment tag outside Terraform, detect the difference, interpret detailed exit codes, restore Terraform authority, and discuss accepted-change and deleted-resource scenarios.

## Architecture

```text
Terraform code + state
        +--> AWS EC2
              +--> Manual tag change
                    +--> terraform plan
                          +--> Restore code
                          +--> Update code
                          +--> Import new resource
```

## Execution

```bash
cd application
cp backend-configs/workspaces.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform workspace select dev

./drift/cause-ec2-tag-drift.sh
./drift/detect-drift.sh
terraform apply
```

## Expected Plan

After the manual tag change, plan should propose changing Environment back to dev.

## Validation

Confirm exit code 2, inspect the planned tag update, apply, and confirm AWS returns to the declared value.

## Break-and-Fix Exercise

Delete the EC2 instance manually in the sandbox, run plan, and explain why Terraform proposes recreation rather than state removal.

## Interview Questions

1. What is infrastructure drift?
2. What can cause drift?
3. Does exit code 2 always prove drift?
4. How do you restore an unauthorized change?
5. How do you accept an approved manual change?
6. What happens after manual deletion?
7. When is import the correct response?
8. Why is state rm not the default drift fix?
9. Why should drift jobs alert instead of auto-apply?
10. How do CloudTrail and IAM help prevent drift?

## Continue

After validation, continue to Module 09 unless this is the final module.
