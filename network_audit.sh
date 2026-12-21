#!/usr/bin/env bash
# Read-only Linux network and system inventory. Does not modify configuration.
set -u

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
REPORT_DIR="$ROOT_DIR/reports"
mkdir -p "$REPORT_DIR"
STAMP="$(date +%Y%m%d_%H%M%S)"
OUT="$REPORT_DIR/network_audit_$STAMP.txt"

run_section() {
  echo
  echo "===== $1 ====="
  shift
  if command -v "$1" >/dev/null 2>&1; then
    "$@" 2>&1 || true
  else
    echo "Command not available: $1"
  fi
}

{
  echo "LINUX NETWORK AUDIT"
  echo "Generated: $(date)"
  echo "Host: $(hostname 2>/dev/null || echo unknown)"
  run_section "Operating system" cat /etc/os-release
  run_section "Kernel" uname -a
  run_section "Current user" id
  run_section "Network interfaces and addresses" ip addr
  run_section "Routing table" ip route
  run_section "Neighbour table (ARP/NDP)" ip neigh
  run_section "DNS resolver configuration" cat /etc/resolv.conf
  run_section "Listening TCP/UDP sockets" ss -tuln
  run_section "Processes" ps aux
  run_section "Disk usage" df -h
  run_section "Memory" free -h
} | tee "$OUT"

echo
echo "Report saved to: $OUT"
