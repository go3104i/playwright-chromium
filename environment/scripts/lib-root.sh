# shellcheck disable=SC2034
# Resolve playwright-chromium repo root. Automation cwd may be /agent with
# environment/ symlinked to this repo's environment/ (../.. would then be /agent).
_script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PW_CHROMIUM_ROOT="$(cd "${_script_dir}/../.." && pwd)"
if [ ! -f "${PW_CHROMIUM_ROOT}/node_modules/@playwright/mcp/cli.js" ]; then
  _nested="${PW_CHROMIUM_ROOT}/repos/playwright-chromium"
  if [ -f "${_nested}/node_modules/@playwright/mcp/cli.js" ]; then
    PW_CHROMIUM_ROOT="${_nested}"
  fi
fi
unset _script_dir _nested