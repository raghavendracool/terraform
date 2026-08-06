#!/usr/bin/env bash
set -euo pipefail
terraform plan -replace='module.compute.aws_instance.web'
