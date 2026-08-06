#!/usr/bin/env bash
set -euo pipefail

REGION="${AWS_REGION:-ap-south-1}"
INSTANCE_ID="$(terraform output -raw instance_id)"

aws ec2 create-tags \
  --region "$REGION" \
  --resources "$INSTANCE_ID" \
  --tags Key=Environment,Value=manual-change

echo "Changed EC2 Environment tag outside Terraform."
echo "Instance: $INSTANCE_ID"
