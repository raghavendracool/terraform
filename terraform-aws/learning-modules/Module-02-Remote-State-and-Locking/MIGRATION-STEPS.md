# Migration Steps

1. Load Module 02.
2. From `terraform-live`, run plan and apply while state is still local.
3. Return to the repository root.
4. Run:

```powershell
.\scripts\Enable-Remote-State.ps1
```

The script writes `backend.tf`, creates `backend.hcl`, and runs `terraform init -migrate-state`.

The same state history moves from local disk to S3.
