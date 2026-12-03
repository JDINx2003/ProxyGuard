#!/bin/bash
# Read-only snapshot, not a leak test. Review all rows, not just Claude's name.
set -euo pipefail
[[ "$(/usr/bin/uname -s)" == Darwin ]] || { echo 'macOS required.' >&2; exit 1; }
/usr/sbin/lsof +c 0 -nP -i 2>/dev/null | /usr/bin/grep -i claude || true
printf '\nSnapshot only: check helper processes, IPv4/IPv6, TCP/UDP and LuLu logs separately.\n'
