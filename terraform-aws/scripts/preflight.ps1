$ErrorActionPreference = "Stop"

$required = @("terraform", "aws", "git")
$results = @()

foreach ($name in $required) {
    $command = Get-Command $name -ErrorAction SilentlyContinue
    $results += [PSCustomObject]@{
        Tool   = $name
        Status = if ($command) { "Available" } else { "Missing" }
        Path   = if ($command) { $command.Source } else { "-" }
    }
}

$results | Format-Table -AutoSize

if ($results.Status -contains "Missing") {
    throw "Install the missing tools before continuing."
}

Write-Host "`nAWS Identity" -ForegroundColor Cyan
aws sts get-caller-identity --output table

if ($LASTEXITCODE -ne 0) {
    throw "AWS authentication failed. Run aws configure or select the correct AWS profile."
}

Write-Host "`nPreflight completed." -ForegroundColor Green
