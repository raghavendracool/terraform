$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$livePath = Join-Path $repoRoot "terraform-live"

Push-Location $livePath

try {
    $bucket = terraform output -raw state_bucket_name
    $region = terraform output -raw aws_region
    $key    = terraform output -raw state_key

    @"
bucket       = "$bucket"
key          = "$key"
region       = "$region"
encrypt      = true
use_lockfile = true
"@ | Set-Content -Path "backend.hcl" -Encoding UTF8

    $terraformArguments = @(
        "init"
        "-backend-config=backend.hcl"
        "-reconfigure"
    )

    & terraform @terraformArguments

    if ($LASTEXITCODE -ne 0) {
        throw "Backend reconfiguration failed."
    }

    Write-Host "Backend now uses S3 native locking only." -ForegroundColor Green
}
finally {
    Pop-Location
}
