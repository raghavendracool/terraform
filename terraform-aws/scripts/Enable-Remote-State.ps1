$ErrorActionPreference = "Stop"

$repoRoot = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
$livePath = Join-Path $repoRoot "terraform-live"
$localStatePath = Join-Path $livePath "terraform.tfstate"
$backendTfPath = Join-Path $livePath "backend.tf"
$backendConfigPath = Join-Path $livePath "backend.hcl"

if (-not (Test-Path $livePath)) {
    throw "terraform-live was not found: $livePath"
}

if (-not (Get-Command terraform -ErrorAction SilentlyContinue)) {
    throw "Terraform is not installed or is not available in PATH."
}

if (-not (Test-Path $localStatePath)) {
    throw @"
Local state was not found:

$localStatePath

Required sequence:
1. Load Module 01 and apply it.
2. Load Module 02.
3. From terraform-live, run terraform init, terraform plan, and terraform apply.
4. Run this migration script from the repository root.
"@
}

Write-Host "Reading backend resource outputs from the existing local state..." -ForegroundColor Cyan

try {
    $state = Get-Content $localStatePath -Raw | ConvertFrom-Json
}
catch {
    throw "Unable to read the local Terraform state JSON: $($_.Exception.Message)"
}

$requiredOutputs = @(
    "state_bucket_name",
    "legacy_lock_table_name",
    "aws_region",
    "state_key"
)

foreach ($outputName in $requiredOutputs) {
    if (-not $state.outputs.$outputName) {
        throw @"
Required output '$outputName' was not found in the local state.

Load and apply Module 02 from terraform-live before running this script.
"@
    }
}

$bucket = [string]$state.outputs.state_bucket_name.value
$table  = [string]$state.outputs.legacy_lock_table_name.value
$region = [string]$state.outputs.aws_region.value
$key    = [string]$state.outputs.state_key.value

if ([string]::IsNullOrWhiteSpace($bucket) -or
    [string]::IsNullOrWhiteSpace($table) -or
    [string]::IsNullOrWhiteSpace($region) -or
    [string]::IsNullOrWhiteSpace($key)) {
    throw "One or more backend values in the local state are empty."
}

Write-Host "`nBackend configuration" -ForegroundColor Cyan

[PSCustomObject]@{
    StateBucket       = $bucket
    StateKey          = $key
    Region            = $region
    DynamoDBLockTable = $table
} | Format-Table -AutoSize

@'
terraform {
  backend "s3" {}
}
'@ | Set-Content -Path $backendTfPath -Encoding utf8

@"
bucket         = "$bucket"
key            = "$key"
region         = "$region"
encrypt        = true
dynamodb_table = "$table"
use_lockfile   = true
"@ | Set-Content -Path $backendConfigPath -Encoding utf8

Write-Host "Migrating the existing local state to S3..." -ForegroundColor Cyan

Push-Location $livePath

try {
    $terraformArguments = @(
        "init",
        "-migrate-state",
        "-force-copy",
        "-input=false",
        "-backend-config=$backendConfigPath"
    )

    & terraform @terraformArguments

    if ($LASTEXITCODE -ne 0) {
        throw "terraform init state migration failed with exit code $LASTEXITCODE."
    }

    Write-Host "`nValidating the migrated state..." -ForegroundColor Cyan
    & terraform state list

    if ($LASTEXITCODE -ne 0) {
        throw "Remote state validation failed."
    }

    Write-Host "`nState migration completed successfully." -ForegroundColor Green
    Write-Host "Remote state: s3://$bucket/$key"
    Write-Host "Locking: DynamoDB legacy lock + S3 native lock file"
}
finally {
    Pop-Location
}