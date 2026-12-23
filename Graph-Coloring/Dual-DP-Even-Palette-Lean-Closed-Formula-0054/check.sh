#!/usr/bin/env bash
set -euo pipefail
lake env lean -o DualDPFullFormal.olean DualDPFullFormal.lean
LEAN_PATH=.:$(lake env printenv LEAN_PATH) lean --stdin < DualDP-Exact-Closed-Stirling-Formal-0054.lean
