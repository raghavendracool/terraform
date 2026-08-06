#!/usr/bin/env bash
set -euo pipefail

SOURCE="../../../Module-01-EC2-Starting-Point/application/terraform.tfstate"

if [[ ! -f "$SOURCE" ]]; then
  echo "Module 01 local state was not found: $SOURCE" >&2
  echo "Apply Module 01 first, or migrate state manually." >&2
  exit 1
fi

if [[ -f terraform.tfstate ]]; then
  echo "A local state file already exists in Module 02. Stop and review it." >&2
  exit 1
fi

cp "$SOURCE" terraform.tfstate

if [[ -f "${SOURCE}.backup" ]]; then
  cp "${SOURCE}.backup" terraform.tfstate.backup
fi

echo "Local state copied."
echo "Now run:"
echo "terraform init -backend-config=backend.hcl -migrate-state"
