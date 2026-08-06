#!/usr/bin/env bash
set -euo pipefail

BUCKET="${1:?Usage: $0 STATE_BUCKET DYNAMODB_TABLE [REGION]}"
TABLE="${2:?Usage: $0 STATE_BUCKET DYNAMODB_TABLE [REGION]}"
REGION="${3:-ap-south-1}"
KEY="terraform-zero-to-hero/application/terraform.tfstate"

cat > backend-legacy.hcl <<EOF
bucket         = "$BUCKET"
key            = "$KEY"
region         = "$REGION"
encrypt        = true
dynamodb_table = "$TABLE"
EOF

cat > backend-migration.hcl <<EOF
bucket         = "$BUCKET"
key            = "$KEY"
region         = "$REGION"
encrypt        = true
dynamodb_table = "$TABLE"
use_lockfile   = true
EOF

cat > backend-modern.hcl <<EOF
bucket       = "$BUCKET"
key          = "$KEY"
region       = "$REGION"
encrypt      = true
use_lockfile = true
EOF

echo "Generated backend-legacy.hcl, backend-migration.hcl, and backend-modern.hcl."
