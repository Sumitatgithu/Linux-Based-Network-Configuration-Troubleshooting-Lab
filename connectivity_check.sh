#!/usr/bin/env bash
# Basic connectivity and DNS checks. Read-only; network access is required.
set -u

TARGET="${1:-example.com}"
echo "Connectivity check for: $TARGET"
echo

echo "1) Loopback test"
ping -c 4 127.0.0.1 || echo "Loopback ping failed or ping is unavailable."

echo
echo "2) DNS lookup"
if command -v getent >/dev/null 2>&1; then
  getent hosts "$TARGET" || echo "DNS lookup failed for $TARGET."
else
  echo "getent is unavailable."
fi

echo
echo "3) Target ping"
ping -c 4 "$TARGET" || echo "Ping failed. ICMP may be blocked; this alone does not prove the host is down."

echo
echo "4) Route information"
ip route

echo
echo "5) Neighbour table"
ip neigh

echo
echo "Checks complete. Record your observations in reports/troubleshooting-worksheet.md."
