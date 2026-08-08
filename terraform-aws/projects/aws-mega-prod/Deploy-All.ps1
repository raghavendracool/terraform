[CmdletBinding()]
param(
  [string]$ProjectName = "sdhub-terraform",
  [string]$AwsRegion = "ap-south-1",
  [string[]]$Environments = @("dev", "qa", "prod"),
  [switch]$AutoApprove,
  [switch]$PlanOnly,
  [switch]$SkipBackendBootstrap
)

$ErrorActionPreference = "Stop"
Set-StrictMode -Version Latest

function Invoke-Step {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Label,
    [Parameter(Mandatory = $true)]
    [scriptblock]$Action
  )

  Write-Host "`n=== $Label ===" -ForegroundColor Cyan
  & $Action
}

function Invoke-Terraform {
  param(
    [Parameter(Mandatory = $true)]
    [string[]]$Args
  )

  & terraform @Args
  if ($LASTEXITCODE -ne 0) {
    throw "Terraform command failed: terraform $($Args -join ' ')"
  }
}

function Ensure-Workspace {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Name
  )

  $listOutput = & terraform workspace list
  if ($LASTEXITCODE -ne 0) {
    throw "Failed to list Terraform workspaces."
  }

  $exists = $listOutput | ForEach-Object { $_.TrimStart('*').Trim() } | Where-Object { $_ -eq $Name }
  if (-not $exists) {
    Invoke-Terraform -Args @("workspace", "new", $Name)
  }

  Invoke-Terraform -Args @("workspace", "select", $Name)
}

$scriptRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptRoot

foreach ($cmd in @("terraform", "aws")) {
  if (-not (Get-Command $cmd -ErrorAction SilentlyContinue)) {
    throw "Required command '$cmd' is not available in PATH."
  }
}

$validEnvs = @("dev", "qa", "prod")
foreach ($envName in $Environments) {
  if ($validEnvs -notcontains $envName) {
    throw "Unsupported environment '$envName'. Allowed values: dev, qa, prod."
  }
}

Invoke-Step -Label "Resolve AWS account" -Action {
  $script:AccountId = (aws sts get-caller-identity --query Account --output text).Trim()
  if (-not $script:AccountId -or $script:AccountId -notmatch '^\d{12}$') {
    throw "Could not resolve a valid 12-digit AWS account id."
  }
  Write-Host "Account: $script:AccountId" -ForegroundColor Green
}

Invoke-Step -Label "Generate backend.hcl" -Action {
  $backendContent = @"
bucket               = "${ProjectName}-state-${AccountId}-${AwsRegion}"
key                  = "aws-mega-prod/terraform.tfstate"
workspace_key_prefix = "env"
region               = "${AwsRegion}"
encrypt              = true
use_lockfile         = true
"@

  Set-Content -Path "backend.hcl" -Value $backendContent -Encoding UTF8
  Write-Host "Wrote backend.hcl" -ForegroundColor Green
}

Invoke-Step -Label "Format and validate" -Action {
  Invoke-Terraform -Args @("fmt", "-recursive")
  Invoke-Terraform -Args @("validate")
}

if (-not $SkipBackendBootstrap) {
  Invoke-Step -Label "Bootstrap backend resources (local state)" -Action {
    Invoke-Terraform -Args @("init", "-backend=false", "-input=false")

    $bootstrapArgs = @(
      "plan", "-input=false",
      "-var-file=config/prod.tfvars",
      "-target=aws_s3_bucket.terraform_state",
      "-target=aws_s3_bucket_versioning.terraform_state",
      "-target=aws_s3_bucket_server_side_encryption_configuration.terraform_state",
      "-target=aws_s3_bucket_public_access_block.terraform_state",
      "-target=aws_dynamodb_table.terraform_lock_legacy",
      "-out=bootstrap-backend.tfplan"
    )

    Invoke-Terraform -Args $bootstrapArgs

    if (-not $PlanOnly) {
      if ($AutoApprove) {
        Invoke-Terraform -Args @("apply", "-auto-approve", "bootstrap-backend.tfplan")
      }
      else {
        Invoke-Terraform -Args @("apply", "bootstrap-backend.tfplan")
      }
    }
  }
}

Invoke-Step -Label "Initialize remote backend" -Action {
  $initArgs = @("init", "-backend-config=backend.hcl", "-reconfigure")
  if (-not $PlanOnly) {
    $initArgs += "-migrate-state"
  }
  Invoke-Terraform -Args $initArgs
}

foreach ($envName in $Environments) {
  Invoke-Step -Label "Deploy workspace '$envName'" -Action {
    $tfvars = "config/$envName.tfvars"
    if (-not (Test-Path $tfvars)) {
      throw "Missing tfvars file: $tfvars"
    }

    Ensure-Workspace -Name $envName

    $planFile = "$envName.tfplan"
    Invoke-Terraform -Args @("plan", "-input=false", "-var-file=$tfvars", "-out=$planFile")

    if (-not $PlanOnly) {
      if ($AutoApprove) {
        Invoke-Terraform -Args @("apply", "-auto-approve", $planFile)
      }
      else {
        Invoke-Terraform -Args @("apply", $planFile)
      }
    }
  }
}

Invoke-Step -Label "Deployment summary" -Action {
  foreach ($envName in $Environments) {
    Ensure-Workspace -Name $envName
    Write-Host "\nWorkspace: $envName" -ForegroundColor Yellow
    & terraform output alb_url 2>$null
    & terraform output autoscaling_group_name 2>$null
  }
}

Write-Host "\nCompleted successfully." -ForegroundColor Green
