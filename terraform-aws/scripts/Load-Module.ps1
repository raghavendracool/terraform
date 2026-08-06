param(
    [Parameter(Mandatory = $true)]
    [ValidateRange(1, 10)]
    [int]$Module
)

$ErrorActionPreference = "Stop"

$repoRoot = Resolve-Path (Join-Path $PSScriptRoot "..")
$livePath = Join-Path $repoRoot "terraform-live"
$modulePattern = "Module-{0:D2}-*" -f $Module
$moduleFolder = Get-ChildItem (Join-Path $repoRoot "learning-modules") -Directory |
    Where-Object { $_.Name -like $modulePattern } |
    Select-Object -First 1

if (-not $moduleFolder) {
    throw "Module folder not found: $modulePattern"
}

$stagePath = Join-Path $moduleFolder.FullName "stage"

if (-not (Test-Path $stagePath)) {
    throw "Stage folder not found: $stagePath"
}

New-Item -ItemType Directory -Path $livePath -Force | Out-Null

$preserve = @(
    ".terraform",
    ".terraform.lock.hcl",
    "terraform.tfstate",
    "terraform.tfstate.backup",
    "backend.hcl"
)

Get-ChildItem $livePath -Force | ForEach-Object {
    if ($preserve -notcontains $_.Name) {
        Remove-Item $_.FullName -Recurse -Force
    }
}

Copy-Item (Join-Path $stagePath "*") $livePath -Recurse -Force

Write-Host "Loaded $($moduleFolder.Name) into terraform-live." -ForegroundColor Green
Write-Host "State and backend files were preserved." -ForegroundColor Yellow
Write-Host ""
Write-Host "Next:"
Write-Host "  cd terraform-live"
Write-Host "  terraform init"
Write-Host "  terraform state list"
Write-Host "  terraform plan"
