# Author replay receipt: Riis sextic arithmetic coin
Dec22 2026, final exact gates all PASS.
1. Constants, irreducibility, root disks, divisibility d13..119 and tail inequalities: successful exact run (exit code 0). Exact final stdout:
PASS six exact isolated roots, irreducibility, mixed/run and kernel constants, divisibility 107 and asymptotic norm tails
2. Small run residual equality classification: exact stdout:
PASS exactly six run/mixed residual equalities through weight 40
3. Intermediate residual rank separation 111..999: successful exact run (exit code 0). Final stdout:
corrected targets 2735975 visits 17240896 weight cuts 16049160 integer exclusions 1191736 exact interval exclusions 0 bad 0
run targets 166 pool 387 bad 0
PASS all finite residual rank separation targets 111..999
4. Same-scale finite tournament 45..84: original author replay all scales PASS, direct equal-mean signs included. Full output not retained in this receipt; final default checker uses mathematically justified equal-mean skip instead. Same-scale replay 85..110 ran final rank-skip algorithm successful exact run (exit code 0). Last stdout:
scale 105 rows 103942 direct 0 equal 22665 skips 5401895046 inversions 0 transitive True
scale 106 rows 100727 direct 0 equal 21350 skips 5072892551 inversions 0 transitive True
scale 107 rows 114312 direct 0 equal 24951 skips 6533534565 inversions 0 transitive True
scale 108 rows 116317 direct 0 equal 24439 skips 6764739647 inversions 0 transitive True
scale 109 rows 130394 direct 0 equal 28146 skips 8501204275 inversions 0 transitive True
scale 110 rows 127946 direct 0 equal 26547 skips 8184998938 inversions 0 transitive True
5. Pooled scales7..44 parallel independently implemented same exact pair check, successful exact run (exit code 0). Final stdout:
shard 5632 5888 54102 85802 0
PASS pool 6307 direct 567532 skips 19318439 inversions 40 transitive True
This checks all 19,885,971 pairs. Original sequential replay was interrupted after parallel gate passed to conserve resources; not counted as independent replay.
6. Fresh independent mathematical/code audit receipt riis-sextic-arithmetic-coin-strict-order-cold-audit-2239.md. Cold PASS, no expensive independent replay claimed. 
Exact script paths:
- riis-k6-finite-rank-census-games-2228.py (default max110, start7)
- riis-k6-finite-residual-targets-games-2228.py (NumPy)
- riis-k6-exact-constants-and-norm-games-2228.py (SymPy)
- riis-k6-small-run-equalities-games-2228.py
- riis-k6-pooled-census-parallel-games-2234.py (optional six-process pooled replay, standard library).
This receipt records exact observed final tool stdout where retained, not a reconstructed full raw transcript.
