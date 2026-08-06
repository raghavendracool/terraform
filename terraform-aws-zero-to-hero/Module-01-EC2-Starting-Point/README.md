# Module 01 — EC2 Starting Point

## Previous State

No Terraform-managed infrastructure exists.

## Enhancement in This Module

Create the first Terraform project using the default VPC, latest Ubuntu 24.04 AMI, a Security Group, EC2 User Data, outputs, and local state.

## Architecture

```text
Terraform local state
        |
        +--> Default VPC data source
        +--> Default subnet data source
        +--> Ubuntu AMI data source
        +--> Security Group
        +--> Ubuntu EC2 + NGINX
```

## Execution

```bash
cd application
terraform init
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
```

## Expected Plan

A Security Group and one Ubuntu EC2 instance should be created. The state remains in `terraform.tfstate`.

## Validation

Open `website_url`, run `terraform state list`, and inspect `aws_instance.web`.

## Break-and-Fix Exercise

Remove HTTP port 80 from the Security Group code, run plan, predict the effect, then restore it.

## Interview Questions

1. What does the terraform block configure?
2. What is the difference between a resource and data source?
3. Why is the Ubuntu AMI read through a data source?
4. Where is local state stored?
5. How does the subnet depend on the VPC in later modules?
6. What does User Data do?
7. Why is IMDSv2 required?
8. What does terraform output read?
9. Why should the state file not be committed?
10. What happens during terraform destroy?

## Continue

After validation, continue to Module 02 unless this is the final module.
