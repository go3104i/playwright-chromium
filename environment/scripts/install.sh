#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
cd "${ROOT}"

echo "install: ROOT=${ROOT}"

if [ -d /agent ] && [ -w /agent ]; then
  ln -sfn "${ROOT}/environment" /agent/environment
  echo "install: linked /agent/environment -> ${ROOT}/environment"
fi

npm install --no-save @playwright/mcp@latest playwright@latest
npx playwright install --with-deps chromium

chmod +x environment/scripts/*.sh

if [ ! -f "${ROOT}/node_modules/@playwright/mcp/cli.js" ]; then
  echo "install: FAIL missing cli.js" >&2
  exit 1
fi

echo "install: OK"
