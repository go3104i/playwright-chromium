# shellcheck disable=SC2034
_SCRIPT="$(readlink -f "${BASH_SOURCE[0]}")"
SCRIPT_DIR="$(cd "$(dirname "${_SCRIPT}")" && pwd)"
PW_CHROMIUM_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"