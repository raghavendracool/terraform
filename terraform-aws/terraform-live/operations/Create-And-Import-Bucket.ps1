$ErrorActionPreference = "Stop"

$region = if ($env:AWS_REGION) { $env:AWS_REGION } else { "ap-south-1" }
$account = aws sts get-caller-identity --query Account --output text
$timestamp = [DateTimeOffset]::UtcNow.ToUnixTimeSeconds()
$bucket = "tf-import-$account-$timestamp"

if ($region -eq "ap-south-1") {
    aws s3api create-bucket --bucket $bucket --region $region
}
else {
    aws s3api create-bucket `
      --bucket $bucket `
      --region $region `
      --create-bucket-configuration "LocationConstraint=$region"
}

@"
{
  "imported_bucket_name": "$bucket"
}
"@ | Set-Content -Path "import.auto.tfvars.json" -Encoding UTF8

terraform import 'aws_s3_bucket.imported[0]' $bucket

Write-Host "Imported bucket: $bucket" -ForegroundColor Green
