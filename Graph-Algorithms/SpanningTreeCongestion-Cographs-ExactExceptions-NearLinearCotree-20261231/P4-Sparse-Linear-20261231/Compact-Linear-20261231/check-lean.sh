#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
lean --version | grep 'version 4\.19\.0,'
for f in Colors Gap; do
    lean -DwarningAsError=true "$f.lean" | diff -u "${f,,}.log" -
done
echo PASS
