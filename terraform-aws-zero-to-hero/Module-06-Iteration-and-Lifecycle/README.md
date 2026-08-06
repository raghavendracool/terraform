# Module 06 — Iteration and Lifecycle

## Previous State

The application supports foundation, dev, QA, and production workspaces.

## Enhancement in This Module

Add dynamic Security Group rules, conditional CloudWatch alarms with count, additional S3 module instances with for_each, conditional instance sizing, for expressions, and lifecycle behavior.

## Architecture

```text
Existing environment
        +--> Compute with dynamic ingress
        +--> Conditional CPU alarm [count]
        +--> Additional buckets [for_each]
        +--> Output maps [for expression]
```

## Execution

```bash
cd application
cp backend-configs/workspaces.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform workspace select dev
terraform plan
terraform apply
```

## Expected Plan

Existing network, EC2, and primary storage remain. Dev creates a CPU alarm and additional logs/backups buckets.

## Validation

Inspect addresses such as `module.additional_storage["logs"]` and `module.monitoring.aws_cloudwatch_metric_alarm.cpu_high[0]`.

## Break-and-Fix Exercise

Remove only the logs key from additional_buckets. Confirm Terraform destroys only the logs module instance and does not shift backup addresses.

## Interview Questions

1. When should count be used?
2. When should for_each be used?
3. Why are stable keys important?
4. What is a dynamic block?
5. Can count and for_each be used on one block?
6. What does create_before_destroy do?
7. How is a conditional expression used here?
8. What does the output for expression produce?
9. Why is count used for the optional alarm?
10. What is the resource address of the logs bucket module?

## Continue

After validation, continue to Module 07 unless this is the final module.
