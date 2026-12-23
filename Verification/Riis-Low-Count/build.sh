#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lake exe cache get
python3 build.py
