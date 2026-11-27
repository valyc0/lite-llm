#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")"

echo "==> Fermo litellm..."
docker compose down
echo "==> litellm fermato."
