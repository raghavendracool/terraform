# Single-State Design

## One Execution Root

```text
terraform-live/
├── *.tf
├── modules/
├── backend.hcl
├── .terraform/
└── terraform.tfstate   # only before remote migration
```

## Module Lesson Folders

```text
learning-modules/
└── Module-XX-Name/
    ├── README.md
    └── stage/
```

The stage folders are templates. They do not own state.

## Module 01

The first apply creates:

```text
terraform-live/terraform.tfstate
```

## Module 02

The same state is migrated to:

```text
s3://STATE-BUCKET/terraform-aws/main/terraform.tfstate
```

After migration, Terraform may keep local backend metadata under `.terraform`, but the infrastructure state is in S3.

## Modules 03–10

Every stage connects to the same S3 bucket and same state key.

The loader script preserves `backend.hcl`, `.terraform`, and state-related local files.

## Why Workspaces Are Not Used

A Terraform workspace is another state instance. Using `dev`, `qa`, and `prod` workspaces would create multiple states, which conflicts with this course design.

Module 05 teaches workspaces but keeps the practical project on a single `default` workspace and a single environment state.
