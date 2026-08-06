#!/usr/bin/env bash
set -euo pipefail

MODULE="${1:?Usage: $0 MODULE_NUMBER}"
printf -v MODULE_PADDED "%02d" "$MODULE"

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LIVE="$REPO_ROOT/terraform-live"
MODULE_DIR="$(find "$REPO_ROOT/learning-modules" -maxdepth 1 -type d -name "Module-${MODULE_PADDED}-*" | head -n 1)"
STAGE="$MODULE_DIR/stage"

[[ -d "$STAGE" ]] || {
  echo "Stage not found for Module $MODULE" >&2
  exit 1
}

mkdir -p "$LIVE"

find "$LIVE" -mindepth 1 -maxdepth 1 \
  ! -name ".terraform" \
  ! -name ".terraform.lock.hcl" \
  ! -name "terraform.tfstate" \
  ! -name "terraform.tfstate.backup" \
  ! -name "backend.hcl" \
  -exec rm -rf {} +

cp -R "$STAGE"/. "$LIVE"/

echo "Loaded Module ${MODULE_PADDED} into terraform-live."
echo "State and backend files were preserved."
