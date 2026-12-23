#!/usr/bin/env bash
set -euo pipefail
lake env lean -o DualDPFullFormal.olean DualDPFullFormal.lean
export LEAN_PATH=.:$(lake env printenv LEAN_PATH)
lean -o DualDPRigidityFormal.olean DualDPRigidityFormal.lean
lean --stdin < DualDP-Canonical-Finite-Palette-Rigidity-Formal-0106.lean
