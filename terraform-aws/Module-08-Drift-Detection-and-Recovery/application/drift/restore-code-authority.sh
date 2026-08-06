#!/usr/bin/env bash
set -euo pipefail
terraform plan -out=restore.tfplan
terraform apply restore.tfplan
