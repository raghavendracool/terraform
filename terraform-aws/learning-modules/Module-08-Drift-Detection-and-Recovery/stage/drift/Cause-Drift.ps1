$ErrorActionPreference = "Stop"

$region = if ($env:AWS_REGION) { $env:AWS_REGION } else { "ap-south-1" }
$instanceId = terraform output -raw instance_id

aws ec2 create-tags `
  --region $region `
  --resources $instanceId `
  --tags Key=Environment,Value=manual-change

Write-Host "Created EC2 tag drift on $instanceId." -ForegroundColor Yellow
