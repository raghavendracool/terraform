#!/usr/bin/env bash
set -euo pipefail

for command_name in terraform aws git; do
  command -v "$command_name" >/dev/null 2>&1 || {
    echo "Missing command: $command_name" >&2
    exit 1
  }
done

terraform version | head -n 1
aws --version
git --version
aws sts get-caller-identity --output table
