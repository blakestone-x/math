#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "$0")"
lean --version | tee /dev/stderr | grep -F 'version 4.19.0, x86_64-unknown-linux-gnu, commit 6caaee842e94' >/dev/null
A=RiisCF-T180-T224-exact-sources.tar.gz
if [[ ! -f "$A" ]];then
  sha256sum -c parts-SHA256SUMS
  cat RiisCF-T180-T224-exact-sources.part-* > "$A"
fi
sha256sum -c archive-SHA256SUMS
mkdir -p sources .verified
tar -xzf "$A" -C sources
(cd sources; sha256sum -c ../source-SHA256SUMS)
export LEAN_PATH="$PWD/.verified"
while read -r m;do lean -j1 -s 131072 -o ".verified/$m.olean" "sources/$m.lean";done < build-order.txt
