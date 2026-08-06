$ErrorActionPreference = "Continue"

terraform plan -detailed-exitcode -no-color 2>&1 | Tee-Object -FilePath drift-plan.txt
$code = $LASTEXITCODE

switch ($code) {
    0 {
        Write-Host "No changes detected." -ForegroundColor Green
        exit 0
    }
    1 {
        Write-Host "Terraform plan failed." -ForegroundColor Red
        exit 1
    }
    2 {
        Write-Host "Terraform detected planned changes." -ForegroundColor Yellow
        Write-Host "Review whether the cause is drift, code, variables, or provider behavior."
        exit 0
    }
    default {
        Write-Host "Unexpected exit code: $code" -ForegroundColor Red
        exit $code
    }
}
