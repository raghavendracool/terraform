#!/usr/bin/env bash
set -euo pipefail

terraform workspace show
terraform state list
terraform state show module.compute.aws_instance.web
