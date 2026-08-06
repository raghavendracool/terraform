#!/usr/bin/env bash
set -euo pipefail

for workspace in dev qa prod; do
  if terraform workspace list | sed 's/^[* ]*//' | grep -qx "$workspace"; then
    echo "Workspace already exists: $workspace"
  else
    terraform workspace new "$workspace"
  fi
done

terraform workspace select dev
terraform workspace list
