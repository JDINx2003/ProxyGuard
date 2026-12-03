#!/bin/bash
# Check an explicitly selected loopback HTTP proxy; never disable TLS verification.
set -euo pipefail
port="${PROXYGUARD_PORT:-1082}"
if ! [[ "$port" =~ ^[1-9][0-9]{0,4}$ ]] || (( 10#$port > 65535 )); then
  echo 'Invalid PROXYGUARD_PORT (1–65535).' >&2; exit 2
fi
/usr/bin/curl -q --proxy "http://127.0.0.1:$port" --noproxy '' \
  --connect-timeout 3 --max-time 10 --fail --silent --show-error \
  --output /dev/null https://example.com/
printf 'HTTPS proxy check passed on 127.0.0.1:%s\n' "$port"
