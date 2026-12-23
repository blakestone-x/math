#!/usr/bin/env bash
# Independent clean-checkout validation; historical author-local build.sh unchanged.
set -euo pipefail
repo="$(git -C "$(dirname "$0")" rev-parse --show-toplevel)"
exec bash "$repo/Verification/Riis-Two-One/build.sh"
