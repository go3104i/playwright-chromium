# shellcheck disable=SC2034
_LIB_ROOT_DIR="$(dirname "$(readlink -f "${BASH_SOURCE[0]}")")"
PW_CHROMIUM_ROOT="$(cd "${_LIB_ROOT_DIR}/../.." && pwd)"
