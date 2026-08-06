# GitHub Actions Setup

Copy the workflows into `.github/workflows/`.

Configure:

- Secret `AWS_ROLE_ARN`
- Variable `AWS_REGION`
- Variable `TF_STATE_BUCKET`
- Optional secret `SLACK_WEBHOOK_URL`

Use an AWS IAM role trusted by GitHub OIDC. Restrict the trust policy to your organization, repository, branch, or protected environment.
