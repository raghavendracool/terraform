# Module 07 — Import and Day2 Operations

## Previous State

The state contains modular application resources, extra buckets, and monitoring.

## Enhancement

Declare an optional existing S3 bucket, import it into the same state, and practice replace, refresh-only, state list/show/mv/rm.

## Code Used In This Module

- Inherits network, compute, storage, and monitoring modules from Module 06.
- `stage/imported-resource.tf`: Declares optional imported S3 bucket resources with `count`.
- `stage/variables-import.tf`: Adds `imported_bucket_name` input for import-driven workflows.
- `stage/operations/`: Contains day-2 operation examples and state management practice material.

## Files In This Module

- `README.md`: Module objective and expected import behavior.
- `stage/imported-resource.tf`: Import target resources.
- `stage/variables-import.tf`: Import-specific variable definition.
- `stage/main.tf`: Core module composition.
- `stage/modules/network/*`, `stage/modules/compute/*`, `stage/modules/storage/*`, `stage/modules/monitoring/*`: Child module code.
- `stage/operations/`: Operational exercises.
- `stage/backend.tf`, `stage/moved.tf`, `stage/backend-resources.tf`, `stage/backend-outputs.tf`: Backend/state continuity files.
- `stage/data.tf`, `stage/locals.tf`, `stage/variables.tf`, `stage/providers.tf`, `stage/versions.tf`, `stage/outputs-common.tf`, `stage/outputs.tf`: Root support files.

## One-State Rule

Load this stage into `terraform-live`. Do not initialize or apply inside this module folder.

PowerShell:

```powershell
.\scripts\Load-Module.ps1 -Module 7
cd .\terraform-live
terraform state list
terraform plan
```

## Manual Import Commands (Without Helper Script)

Run from `terraform-live` after loading Module 07:

```powershell
$region = if ($env:AWS_REGION) { $env:AWS_REGION } else { "ap-south-1" }
$account = aws sts get-caller-identity --query Account --output text
$timestamp = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
$bucket = "tf-import-$account-$timestamp"

if ($region -eq "ap-south-1") {
	aws s3api create-bucket --bucket $bucket --region $region
}
else {
	aws s3api create-bucket --bucket $bucket --region $region --create-bucket-configuration "LocationConstraint=$region"
}

@"
{
	"imported_bucket_name": "$bucket"
}
"@ | Set-Content -Path "import.auto.tfvars.json" -Encoding UTF8

terraform import 'aws_s3_bucket.imported[0]' $bucket
terraform plan -out="module-07.tfplan"
terraform show "module-07.tfplan"
```

## Expected Plan

After import, Terraform should manage the existing bucket instead of creating another one.
