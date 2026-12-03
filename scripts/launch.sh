#!/bin/bash
# Launch Claude Desktop with an explicit proxy only after a connectivity check.
set -euo pipefail
root="$(cd -- "$(dirname -- "$0")" && pwd)"
app='/Applications/Claude.app'
port="${PROXYGUARD_PORT:-1082}"
notify() {
  printf '%s\n' "$1" >&2
  /usr/bin/osascript -e 'on run argv' -e 'display alert "ProxyGuard" message (item 1 of argv) as warning' -e 'end run' "$1" >/dev/null 2>&1 || true
}
[[ "$(/usr/bin/uname -s)" == Darwin ]] || { echo 'macOS required.' >&2; exit 1; }
[[ -d "$app" ]] || { notify 'Claude.app is not installed in /Applications.'; exit 1; }
if /usr/bin/pgrep -f '^/Applications/Claude\.app/Contents/' >/dev/null; then
  notify 'Quit Claude and wait for its helpers to exit before launching again.'; exit 1
fi
if ! /bin/bash "$root/check-proxy.sh"; then
  notify 'Proxy check failed. Check your local HTTP proxy and try again.'; exit 1
fi
/usr/bin/open -a "$app" --args "--proxy-server=http://127.0.0.1:$port"
