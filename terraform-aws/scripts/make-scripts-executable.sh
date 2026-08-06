#!/usr/bin/env bash
set -euo pipefail
find . -type f -name "*.sh" -exec chmod +x {} \;
echo "All shell scripts are executable."
