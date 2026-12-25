# shellcheck disable=SC2034
# /agent/environment → repo の symlink 経由でもリポジトリ根を指す
_script="$(readlink -f "${BASH_SOURCE[0]}")"
PW_CHROMIUM_ROOT="$(cd "$(dirname "${_script}")/../.." && pwd)"
