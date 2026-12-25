#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
ENV_DIR="$(readlink -f "${SCRIPT_DIR}/..")"
if [ ! -e /agent/environment ]; then
  sudo ln -sf "${ENV_DIR}" /agent/environment 2>/dev/null || true
fi

bash "${SCRIPT_DIR}/generate-secrets.sh"
bash "${SCRIPT_DIR}/start-vnc-display.sh" || true
bash "${SCRIPT_DIR}/wait-display-ready.sh"
