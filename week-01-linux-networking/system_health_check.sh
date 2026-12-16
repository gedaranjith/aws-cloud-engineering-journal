#!/usr/bin/env bash
set -euo pipefail

echo "=== System Health Check: $(date -u) ==="
echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"

echo -e "\n--- Memory Usage ---"
free -h

echo -e "\n--- Disk Usage (Root Partition) ---"
df -h /

echo -e "\n--- AWS Endpoint DNS & HTTP Check ---"
dig +short aws.amazon.com | head -n 2
curl -Is https://aws.amazon.com | head -n 1
