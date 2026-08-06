$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$livePath = Join-Path $repoRoot "terraform-live"

Push-Location $livePath
try {
    Write-Host "Workspace:" -ForegroundColor Cyan
    terraform workspace show

    Write-Host "`nManaged addresses:" -ForegroundColor Cyan
    terraform state list

    Write-Host "`nBackend configuration:" -ForegroundColor Cyan
    if (Test-Path "backend.hcl") {
        Get-Content "backend.hcl"
    }
    else {
        Write-Host "Local state is active."
    }
}
finally {
    Pop-Location
}
