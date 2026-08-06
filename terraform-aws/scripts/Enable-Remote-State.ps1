$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$livePath = Join-Path $repoRoot "terraform-live"

Push-Location $livePath

try {
    $bucket = terraform output -raw state_bucket_name
    $table  = terraform output -raw legacy_lock_table_name
    $region = terraform output -raw aws_region
    $key    = terraform output -raw state_key

    @'
terraform {
  backend "s3" {}
}
'@ | Set-Content -Path "backend.tf" -Encoding UTF8

    @"
bucket         = "$bucket"
key            = "$key"
region         = "$region"
encrypt        = true
dynamodb_table = "$table"
use_lockfile   = true
"@ | Set-Content -Path "backend.hcl" -Encoding UTF8

    Write-Host "Migrating the existing local state to S3..." -ForegroundColor Cyan
    terraform init -backend-config=backend.hcl -migrate-state

    if ($LASTEXITCODE -ne 0) {
        throw "terraform init -migrate-state failed."
    }

    Write-Host "State migration completed." -ForegroundColor Green
    terraform state list
}
finally {
    Pop-Location
}
