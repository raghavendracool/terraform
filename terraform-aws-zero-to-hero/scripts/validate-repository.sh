#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

echo "Checking shell syntax..."
while IFS= read -r -d '' script; do
  bash -n "$script"
done < <(find "$ROOT_DIR" -type f -name "*.sh" -print0)

echo "Checking Terraform formatting and validation where possible..."
if command -v terraform >/dev/null 2>&1; then
  while IFS= read -r -d '' directory; do
    (
      cd "$directory"
      terraform fmt -check -recursive
      terraform init -backend=false -input=false >/dev/null
      terraform validate
    )
  done < <(find "$ROOT_DIR" -type f -name "versions.tf" -printf '%h\0' | sort -zu)
else
  echo "Terraform is not installed; skipping Terraform CLI validation."
fi

echo "Repository validation completed."
