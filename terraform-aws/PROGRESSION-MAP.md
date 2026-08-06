# Progressive Infrastructure Map

## Module 01

```text
Default VPC → Security Group → Ubuntu EC2 → NGINX
State: Local
```

## Module 02

```text
Same EC2 infrastructure
State: S3
Locking: DynamoDB legacy demonstration + S3 native lock
```

## Module 03

```text
Root module
├── Compute child module
└── Storage child module

Existing EC2 state moves into the compute module.
```

## Module 04

```text
Root module
├── Network module
├── Compute module
└── Storage module

EC2 moves from default VPC into the custom VPC and is replaced.
```

## Module 05

```text
Same configuration
├── default workspace → foundation
├── dev workspace
├── qa workspace
└── prod workspace
```

## Module 06

```text
Existing application
├── Dynamic security rules
├── Conditional CloudWatch alarm using count
└── Additional S3 modules using for_each
```

## Module 07

```text
Existing application
└── Manually created S3 bucket imported into root state
```

## Module 08

```text
Existing application
└── EC2 tag changed outside Terraform
    ├── Detect
    ├── Restore code authority
    └── Accept approved change
```

## Module 09

```text
Existing application
├── Pull request quality checks
├── Security scanning
├── Module tests
└── Nightly drift detection
```

## Module 10

```text
Highly Available Application
├── Multi-AZ VPC
├── ALB
├── Launch Template
├── Auto Scaling Group
├── CPU target tracking
└── Optional S3 static website
```
