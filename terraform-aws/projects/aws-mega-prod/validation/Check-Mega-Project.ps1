$ErrorActionPreference = "Stop"

$url = terraform output -raw alb_url
$asg = terraform output -raw autoscaling_group_name

Write-Host "ALB URL: $url" -ForegroundColor Cyan

1..10 | ForEach-Object {
    try {
        (Invoke-WebRequest -Uri $url -UseBasicParsing).Content
    }
    catch {
        Write-Host "Request failed while targets initialize: $($_.Exception.Message)" -ForegroundColor Yellow
    }

    Start-Sleep -Seconds 5
}

aws autoscaling describe-auto-scaling-groups `
  --auto-scaling-group-names $asg `
  --query "AutoScalingGroups[0].{Min:MinSize,Desired:DesiredCapacity,Max:MaxSize,Instances:Instances[].InstanceId}" `
  --output table
