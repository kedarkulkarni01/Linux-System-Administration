#!/usr/bin/env bash
set -euo pipefail

echo "=== Host ==="
hostname
date -Is

echo
echo "=== Uptime and load ==="
uptime

echo
echo "=== Memory ==="
free -h

echo
echo "=== Disk usage ==="
df -hT

echo
echo "=== Failed systemd services ==="
if command -v systemctl >/dev/null 2>&1; then
  systemctl --failed --no-legend || true
else
  echo "systemctl not available"
fi
