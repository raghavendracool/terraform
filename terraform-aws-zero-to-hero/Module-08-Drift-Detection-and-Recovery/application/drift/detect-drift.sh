#!/usr/bin/env bash
set -u

set +e
terraform plan -detailed-exitcode -no-color | tee drift-plan.txt
CODE=${PIPESTATUS[0]}
set -e

case "$CODE" in
  0)
    echo "No changes detected."
    exit 0
    ;;
  1)
    echo "Terraform plan failed." >&2
    exit 1
    ;;
  2)
    echo "Terraform detected planned changes."
    echo "Review whether the cause is external drift, code, variables, or provider behavior."
    exit 0
    ;;
  *)
    echo "Unexpected exit code: $CODE" >&2
    exit "$CODE"
    ;;
esac
