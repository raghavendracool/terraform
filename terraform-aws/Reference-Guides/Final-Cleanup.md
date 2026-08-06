# Final Cleanup with a Self-Managed Backend

The S3 state bucket is managed inside the same state and protected by `prevent_destroy`.

Normal `terraform destroy` intentionally cannot delete it.

Recommended sandbox cleanup:

1. Destroy all non-backend resources using targeted review or by temporarily removing backend resources from the configuration.
2. Pull a local backup:

```bash
terraform state pull > final-state-backup.json
```

3. Migrate the backend back to local state before deleting the state bucket.
4. Remove `prevent_destroy` from the state bucket only after the state is local.
5. Destroy the backend resources.
6. Verify the AWS Console.

Do not perform backend deletion casually in production.
