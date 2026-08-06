#!/usr/bin/env bash
set -euo pipefail

required=(terraform aws git curl jq)

for command_name in "${required[@]}"; do
  if ! command -v "$command_name" >/dev/null 2>&1; then
    echo "Missing command: $command_name" >&2
    exit 1
  fi
done

echo "Terraform:"
terraform version | head -n 1

echo
echo "AWS identity:"
aws sts get-caller-identity --output table

echo
echo "Git:"
git --version

echo
echo "Preflight completed."
