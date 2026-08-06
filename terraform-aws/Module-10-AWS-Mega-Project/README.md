# Module 10 — Highly Available AWS Mega Project

## Objective

Rebuild the earlier highly available and scalable AWS web application completely with Terraform.

## Architecture

```mermaid
flowchart TB
    USER[Users] --> ALB[Application Load Balancer]
    ALB --> TG[Target Group]

    subgraph VPC
      subgraph AZ1[Availability Zone 1]
        S1[Public Subnet 1]
        E1[Ubuntu EC2]
      end

      subgraph AZ2[Availability Zone 2]
        S2[Public Subnet 2]
        E2[Ubuntu EC2]
      end
    end

    TG --> E1
    TG --> E2

    LT[Launch Template] --> ASG[Auto Scaling Group]
    ASG --> E1
    ASG --> E2

    CW[CloudWatch CPU] --> POLICY[Target Tracking 70%]
    POLICY --> ASG

    S3[S3 Static Website - Lab Option] --> USER
```

## Terraform Components

- VPC
- Two public subnets in separate Availability Zones
- Internet Gateway and public routing
- ALB and Target Group
- ALB and EC2 Security Groups
- Ubuntu Launch Template
- Auto Scaling Group: minimum 1, desired 2, maximum 3
- CPU target-tracking policy at 70%
- Optional S3 static website
- Outputs and validation scripts

## Backend

Use the state bucket from Module 02, but use a different key:

```text
terraform-zero-to-hero/mega-project/terraform.tfstate
```

## Execute

```bash
cd platform
cp backend.hcl.example backend.hcl
# Replace the state bucket.

terraform init -backend-config=backend.hcl
terraform fmt -recursive
terraform validate
terraform plan -out=tfplan
terraform apply tfplan
terraform output
```

## Validate

```bash
chmod +x validation/*.sh
./validation/check-alb.sh
```

Refresh the ALB URL and verify different instance IDs or Availability Zones.

## Scale Test

Use Session Manager or another approved method to generate CPU load on an instance:

```bash
sudo apt-get update
sudo apt-get install -y stress-ng
stress-ng --cpu 2 --timeout 10m
```

Observe Auto Scaling activity and target health.

## Important Lab Design Note

The instances run in public subnets to avoid NAT Gateway cost during training, but the EC2 Security Group accepts HTTP only from the ALB Security Group. A production design should use private application subnets, HTTPS, WAF, and an approved outbound-access design.

## Cleanup

```bash
terraform destroy
```

Confirm that the ALB, ASG, Launch Template, EC2 instances, S3 site, and VPC resources are removed.
