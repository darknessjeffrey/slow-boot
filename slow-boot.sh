#!/usr/bin/env bash
# Made by Lucifer
# Telegram: @LuciferXFighter
# slow-boot
# Problem: your computer takes too long to start, and you do not know why.
# This script shows total boot time and lists the 15 services that slow
# the boot down the most, so you can decide what to disable.
#
# Usage:
#   ./slow-boot.sh
#
# Requires: systemd (systemd-analyze).

set -euo pipefail

if ! command -v systemd-analyze >/dev/null 2>&1; then
    echo "systemd-analyze not found. This script needs a systemd system."
    exit 1
fi

echo "== Total boot time =="
systemd-analyze time

echo
echo "== 15 slowest services (boot blame) =="
systemd-analyze blame | head -15

echo
echo "To stop a service from starting at boot, run:"
echo "  sudo systemctl disable <service-name>"
