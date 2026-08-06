# Module 09 — CI, Security, and Testing

## Previous State

The dev environment supports drift detection through local scripts.

## Enhancement in This Module

Add GitHub Actions and Azure DevOps templates, AWS OIDC, scheduled drift checks, Terraform formatting/validation, TFLint, Checkov, tfsec, and mock-provider module tests.

## Architecture

```text
Pull Request
        +--> fmt
        +--> validate
        +--> TFLint
        +--> Checkov
        +--> tfsec
        +--> test
        +--> plan

Nightly schedule
        +--> detailed-exitcode
        +--> artifact
        +--> optional Slack alert
```

## Execution

```bash
cd application
terraform fmt -check -recursive
terraform init -backend=false
terraform validate

cd modules/storage
terraform test
```

## Expected Plan

Local quality checks should pass. Security scanners may report intentional public-web findings that must be reviewed and documented.

## Validation

Run the storage test, inspect pipeline YAML, and validate the OIDC trust-policy placeholders.

## Break-and-Fix Exercise

Introduce public S3 access in a copy of the storage module, run Checkov/tfsec, fix it, and rerun the scanners.

## Interview Questions

1. What does terraform validate check?
2. How does TFLint differ from Checkov?
3. What does tfsec scan?
4. What is a mock provider?
5. Can terraform test create real infrastructure?
6. Why use AWS OIDC?
7. Why separate plan and apply?
8. Why upload plan/drift artifacts?
9. Why should pipeline actions be version-pinned?
10. Why must security findings be reviewed in context?

## Continue

After validation, continue to Module 10 unless this is the final module.
