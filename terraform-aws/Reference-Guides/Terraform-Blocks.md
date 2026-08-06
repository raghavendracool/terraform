# Terraform Blocks and Language

## Main Blocks

| Block | Purpose |
|---|---|
| `terraform` | Terraform version, providers, backend |
| `provider` | Cloud-provider configuration |
| `resource` | Create or manage infrastructure |
| `data` | Read existing information |
| `variable` | Accept input |
| `locals` | Reuse expressions |
| `output` | Expose values |
| `module` | Call reusable configuration |
| `moved` | Change a state address without recreation |
| `import` | Associate an existing object |
| `removed` | Stop management while preserving the object |
| `check` | Evaluate a runtime assertion |

## Meta-Arguments

| Meta-argument | Purpose |
|---|---|
| `count` | Numeric resource/module instances |
| `for_each` | Stable keyed instances |
| `depends_on` | Hidden dependency |
| `provider` | Alternate provider configuration |
| `providers` | Provider mapping into modules |
| `lifecycle` | Create/update/destroy behavior |

## `count`

```hcl
resource "aws_cloudwatch_metric_alarm" "cpu" {
  count = var.enable_alarm ? 1 : 0
}
```

## `for_each`

```hcl
module "storage" {
  for_each = var.additional_buckets
  source   = "./modules/storage"
}
```

## Dynamic Block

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

## Conditional Expression

```hcl
instance_type = var.environment == "prod" ? "t3.small" : "t3.micro"
```

## For Expression

```hcl
output "bucket_names" {
  value = {
    for key, bucket_module in module.additional_storage :
    key => bucket_module.bucket_name
  }
}
```
