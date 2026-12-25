#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
export FPT_SRC="$PWD"
export FPT_OBJ="$PWD/.fpt-object"
mkdir -p "$FPT_OBJ"
lake env bash -c '
set -euo pipefail
export LEAN_PATH="$FPT_OBJ:${LEAN_PATH:-}"
lean --version
for f in FPTBarrier FPTMomentBall FPTExpMoments FPTIndependentMoments FPTExponentialUnimodality FPTTiltedMomentLaw FPTConvolutionDensity FPTSignedDensity FPTProductTilt FPTScaledAntiConcentration FPTTiltedLaplaceLaw FPTNegativeMeanHalfspace FPTNonnegativeMeanHalfspace FPTExponentialDepth FPTNormalizedExpDepth; do
  lean --root="$FPT_SRC" -o "$FPT_OBJ/$f.olean" -i "$FPT_OBJ/$f.ilean" "$FPT_SRC/$f.lean" | tee "$FPT_OBJ/$f.log"
  test -s "$FPT_OBJ/$f.olean"
done
'
