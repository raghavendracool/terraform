# Module 04 — Network and Variable Design

## Previous State

Compute and storage are modular, but EC2 still runs in the default VPC.

## Enhancement in This Module

Add a reusable network module, custom VPC, public subnet, route table, structured variables, validation, locals, common tags, and environment tfvars.

## Architecture

```text
Custom VPC
        +--> Internet Gateway
        +--> Public Route Table
        +--> Public Subnet
              +--> Compute module
        +--> Storage module
```

## Execution

```bash
cd application
cp backend-configs/modern-s3-lock.hcl.example backend.hcl
terraform init -backend-config=backend.hcl -reconfigure
terraform plan -var-file=config/foundation.tfvars
terraform apply -var-file=config/foundation.tfvars
```

## Expected Plan

Network resources are new. The EC2 instance and Security Group are replaced because an EC2 network interface cannot move between VPCs. The existing S3 bucket remains.

## Validation

Open the website, verify the EC2 VPC/subnet, and compare the instance ID before and after.

## Break-and-Fix Exercise

Set an overlapping or invalid subnet CIDR, run plan, interpret the failure, then restore the correct value.

## Interview Questions

1. What makes a subnet public?
2. Why does changing the VPC replace an EC2 instance?
3. What is a variable validation block?
4. Why use locals for common tags?
5. How are network module outputs passed to compute?
6. Why are tfvars files useful?
7. What is an implicit dependency between modules?
8. Why does storage remain unchanged?
9. What does map_public_ip_on_launch do?
10. How would private subnets change this design?

## Continue

After validation, continue to Module 05 unless this is the final module.
