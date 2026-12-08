#!/bin/bash
set -euo pipefail
if [[ $# != 2 ]]; then echo "usage: $0 verifier frozen-input-directory" >&2; exit 2; fi
B=$(realpath "$1")
I=$(realpath "$2")
(
cd "$I"
sha256sum -c >&2 <<'SUM'
60c66514123eb6fe3ef02c96b311746fee42fbbf31a581d2911b7466e2c83bac  block518-cores.txt
9eb7ec4a151122ca73c9bd8ebf94f531d983f09b06770e65877c36492f8540a0  block518-rows.txt
1f9f8a84c94811dfd9e4561c214f02a8356b4d82f1e709cf2721c1d7e08566ba  block518-projected-receipt.txt
SUM
ulimit -Sv 184320 -t 40
exec timeout 50s "$B" block518-cores.txt block518-rows.txt block518-projected-receipt.txt
)
