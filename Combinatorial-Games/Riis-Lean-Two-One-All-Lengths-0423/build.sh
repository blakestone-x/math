#!/usr/bin/env bash
set -e
export PATH=/tmp/fathom-lean-4.19.0/bin:$PATH
export LEAN_PATH=.:$(lake env printenv LEAN_PATH)
for f in RiisTightFiniteGateFormal RiisTightFiniteRankFormal RiisFiniteHybridFormal RiisActualIncrementFormal RiisAbelFiniteGateFormal RiisFiniteAbelFormal RiisUniformBlocksFormal RiisUniformChunkedFormal RiisUniformBlocks86_100 RiisUniformBlocks100_236Chunked RiisTwoNewTailFormal RiisTwoFiniteEarlyFormal; do lean -s 131072 -o "$f.olean" "$f.lean"; done
for n in $(seq 14 27) 84 85; do lean -s 131072 -o RiisTwoHybrid$n.olean RiisTwoHybrid$n.lean; done
for i in $(seq 0 7); do lean -s 131072 -o RiisTwoAbelGroup$i.olean RiisTwoAbelGroup$i.lean; done
lean -o RiisTwoFullActualFormal.olean RiisTwoFullActualFormal.lean
