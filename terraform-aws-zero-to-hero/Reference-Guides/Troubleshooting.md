# Troubleshooting

## Confirm the Account and Region

```bash
aws sts get-caller-identity
aws configure get region
```

## Default VPC Not Found

Module 01 requires a default VPC.

```bash
aws ec2 create-default-vpc
```

Create it only in a sandbox account and only when your organization permits it.

## Backend Configuration Changed

```bash
terraform init -backend-config=backend.hcl -reconfigure
```

Use `-migrate-state` only when moving existing state.

## Terraform Plans to Create Everything Again

Check:

- Same S3 bucket
- Same state key
- Same workspace
- Same AWS account
- Same Region
- Remote state object exists

```bash
terraform workspace show
terraform state list
```

Do not apply until the state problem is understood.

## State Lock Error

Confirm no valid Terraform operation is running.

Only then:

```bash
terraform force-unlock LOCK_ID
```

## S3 Bucket Name Conflict

S3 bucket names are globally unique. This repository includes the AWS account ID in managed bucket names.

## User Data Failed

On Ubuntu:

```bash
sudo cloud-init status --long
sudo less /var/log/cloud-init-output.log
sudo systemctl status nginx
```

## Website Not Opening

Check:

- EC2 status checks
- Public IPv4 address
- Route to the Internet Gateway
- Security Group port 80
- NGINX service
- ALB target health in the mega project

## Provider Upgrade

```bash
terraform init -upgrade
terraform providers
terraform validate
terraform plan
```

Review `.terraform.lock.hcl` changes.
