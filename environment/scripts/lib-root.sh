# shellcheck disable=SC2034
_script_path="${BASH_SOURCE[0]}"
if command -v readlink >/dev/null 2>&1; then
  _script_path="$(readlink -f "${_script_path}" 2>/dev/null || echo "${_script_path}")"
fi
PW_CHROMIUM_ROOT="$(cd "$(dirname "${_script_path}")/../.." && pwd)"
