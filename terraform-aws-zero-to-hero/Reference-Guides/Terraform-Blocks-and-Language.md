# Terraform Blocks, Expressions, and Meta-Arguments

## Core Blocks

### `terraform`

Configures Terraform itself.

```hcl
terraform {
  required_version = ">= 1.15.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 6.0, < 7.0"
    }
  }

  backend "s3" {}
}
```

### `provider`

Configures how Terraform authenticates and communicates with a provider.

```hcl
provider "aws" {
  region = var.aws_region
}
```

Provider configurations belong in the root module.

### `resource`

Creates or manages infrastructure.

```hcl
resource "aws_instance" "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
}
```

Resource address:

```text
aws_instance.web
```

### `data`

Reads existing information without creating it.

```hcl
data "aws_ami" "ubuntu" {
  most_recent = true
}
```

Data source address:

```text
data.aws_ami.ubuntu
```

### `variable`

Defines an input.

```hcl
variable "instance_type" {
  type        = string
  default     = "t3.micro"
  description = "EC2 instance type."

  validation {
    condition     = startswith(var.instance_type, "t3.")
    error_message = "Use a t3 instance type for this workshop."
  }
}
```

### `locals`

Stores reusable expressions.

```hcl
locals {
  name_prefix = "${var.project_name}-${var.environment}"

  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}
```

### `output`

Exposes a value from the root or child module.

```hcl
output "public_ip" {
  value = aws_instance.web.public_ip
}
```

### `module`

Calls a local or remote module.

```hcl
module "network" {
  source = "./modules/network"

  vpc_cidr = var.vpc_cidr
}
```

### `moved`

Changes a Terraform address without destroying the remote object.

```hcl
moved {
  from = aws_instance.web
  to   = module.compute.aws_instance.web
}
```

### `import`

Associates an existing remote object with a Terraform address.

```hcl
import {
  to = aws_s3_bucket.imported
  id = "existing-bucket-name"
}
```

### `removed`

Stops Terraform from managing an address while preserving the remote object.

```hcl
removed {
  from = aws_s3_bucket.legacy

  lifecycle {
    destroy = false
  }
}
```

### `check`

Evaluates an assertion and reports a warning when it fails.

```hcl
check "workspace_supported" {
  assert {
    condition     = contains(["dev", "qa", "prod"], terraform.workspace)
    error_message = "Use dev, qa, or prod."
  }
}
```

## Nested Blocks

### `lifecycle`

```hcl
lifecycle {
  create_before_destroy = true
  prevent_destroy       = false
  ignore_changes        = []
}
```

### `dynamic`

Generates repeated nested blocks.

```hcl
dynamic "ingress" {
  for_each = var.ingress_rules

  content {
    from_port   = ingress.value.from_port
    to_port     = ingress.value.to_port
    protocol    = ingress.value.protocol
    cidr_blocks = ingress.value.cidr_blocks
  }
}
```

## Meta-Arguments

### `count`

Creates a numeric number of instances.

```hcl
resource "aws_cloudwatch_metric_alarm" "cpu" {
  count = var.enable_alarm ? 1 : 0
}
```

Addresses:

```text
aws_cloudwatch_metric_alarm.cpu[0]
```

### `for_each`

Creates instances using stable map or set keys.

```hcl
module "additional_storage" {
  for_each = var.additional_buckets
  source   = "./modules/storage"
}
```

Addresses:

```text
module.additional_storage["logs"]
module.additional_storage["backups"]
```

### `depends_on`

Adds a dependency that Terraform cannot infer through references.

```hcl
depends_on = [aws_iam_role_policy.application]
```

Use it sparingly.

### `provider`

Selects an alternate provider configuration.

```hcl
provider = aws.secondary
```

### `providers`

Passes provider configurations into a child module.

```hcl
providers = {
  aws = aws.secondary
}
```

## Expressions

### Conditional

```hcl
instance_type = local.environment == "prod" ? "t3.small" : "t3.micro"
```

### For Expression

```hcl
output "bucket_names" {
  value = {
    for key, module_instance in module.additional_storage :
    key => module_instance.bucket_name
  }
}
```

### Splat Expression

```hcl
aws_subnet.public[*].id
```

### String Template

```hcl
"${var.project_name}-${local.environment}"
```

## Common Functions

```hcl
lower("DEV")
upper("dev")
length(var.items)
contains(var.environments, "dev")
lookup(var.settings, "dev", null)
merge(local.common_tags, { Purpose = "Web" })
toset(var.names)
keys(var.map)
values(var.map)
sort(var.list)
cidrsubnet(var.vpc_cidr, 8, 1)
base64encode(file("${path.module}/user-data.sh"))
try(var.optional_value, "default")
can(cidrnetmask(var.admin_cidr))
```

## `count` vs `for_each`

Use `count` when:

- Instances are nearly identical.
- Numeric indexes are acceptable.
- A boolean condition creates zero or one resource.

Use `for_each` when:

- Each instance has a stable name.
- Values differ by key.
- Removing one item must not shift every other address.

A block cannot use both at the same time.
