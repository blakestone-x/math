#!/bin/sh
set -eu
cd "$(dirname "$0")"
work=$(mktemp -d .lean-check.XXXXXXXX)
cleanup() {
    for file in "$work/Parking.olean" "$work/Ownership.olean"; do
        if [ -f "$file" ]; then unlink "$file"; fi
    done
    rmdir "$work"
}
trap cleanup EXIT
export LEAN_PATH="$PWD/$work"
lean --version
lean -DwarningAsError=true -o "$work/Parking.olean" Parking.lean
lean -DwarningAsError=true -o "$work/Ownership.olean" Ownership.lean
lean -DwarningAsError=true Check.lean
