# shellcheck disable=SC2034
_LIB="$(readlink -f "${BASH_SOURCE[0]}" 2>/dev/null || realpath "${BASH_SOURCE[0]}" 2>/dev/null || echo "${BASH_SOURCE[0]}")"
PW_CHROMIUM_ROOT="$(cd "$(dirname "${_LIB}")/../.." && pwd)"
