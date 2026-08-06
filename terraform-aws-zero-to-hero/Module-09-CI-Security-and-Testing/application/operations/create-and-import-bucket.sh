#!/usr/bin/env bash
set -euo pipefail

REGION="${AWS_REGION:-ap-south-1}"
ACCOUNT_ID="$(aws sts get-caller-identity --query Account --output text)"
BUCKET="tf-import-${ACCOUNT_ID}-$(date +%s)"

if [[ "$REGION" == "us-east-1" ]]; then
  aws s3api create-bucket --bucket "$BUCKET" --region "$REGION"
else
  aws s3api create-bucket \
    --bucket "$BUCKET" \
    --region "$REGION" \
    --create-bucket-configuration "LocationConstraint=$REGION"
fi

cat > import.auto.tfvars.json <<EOF
{
  "imported_bucket_name": "$BUCKET"
}
EOF

terraform import 'aws_s3_bucket.imported[0]' "$BUCKET"

echo "Imported bucket: $BUCKET"
echo "Run terraform plan."
