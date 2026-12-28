#!/usr/bin/env bash
# Rebuild and replay in a fresh directory. No files in the checkout are changed.
set -euo pipefail
cd "$(dirname "$0")"
sha256sum --check --strict --quiet SHA256SUMS
echo "Release file hashes match."
exec env -u CI python3 -I -B -S lean/tools/verify.py "$@"
