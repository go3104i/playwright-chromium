# shellcheck disable=SC2034
_LIB_DIR="$(cd "$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")" && pwd)"
PW_CHROMIUM_ROOT="$(cd "${_LIB_DIR}/../.." && pwd)"
