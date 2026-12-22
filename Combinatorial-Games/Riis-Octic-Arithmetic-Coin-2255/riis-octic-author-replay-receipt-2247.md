# Octic author replay receipt (completed)
December 22, 2026. The first lines below are interim progress logs; all computational gates were observed to pass by the final update.
- Exact constants/root/mod7/deficit/rank/divisibility/norm script riis-k8-exact-constants-root-norm-games-2245.py, exit0 stdout: PASS k8 exact root, deficit, rank, divisibility and tail constants. Alternate threshold130 exact same stdout riis-k8-exact-constants-root-norm-130-games-2246.py.
- Exact equal ties script riis-k8-small-run-ties-games-2245.py exit0 stdout: PASS exact eight run ties, no cross-weight mixed ties, through weight50.
- Finite residual 150..1399 exact computation exit0 stdout:
pool 4720 profiles 8094
uncorrected 347 visits 4720 bad 0
corrected targets 4228369 visits 45585760 weight cuts 42079906 integer exclusions 3505854 exact interval exclusions 0 bad 0
run targets 174 pool 597 bad 0
PASS (original printed stale k6 endpoint label; actual script NMAX1399/start150, saved corrected print).
- Residual 135..149 exact computation exit0:
uncorrected 35 visits 1715 bad 0
corrected targets 2970 visits 42875 weight cuts 33800 integer exclusions 9075 exact interval exclusions 0 bad 0
run targets 18 pool 124 bad 0
PASS k8 residual exploratory interval 135..149
- Alternative 130..149 exact computation exit0:
uncorrected 35 visits 1715 bad 0
corrected targets 3001 visits 49735 weight cuts 39208 integer exclusions 10527 exact interval exclusions 0 bad 0
run targets 18 pool 124 bad 0
PASS k8 residual exploratory interval 130..149
- Same-scale census exact computation generated3452095 profiles, all scales55..120 so far PASS; two raw inversions at59 and66, both tournaments transitive; latest stdout:
scale 119 rows 87964 direct 0 equal 14247 skips 3868774419 inversions 0 transitive True
scale 120 rows 87619 direct 0 equal 13699 skips 3838487072 inversions 0 transitive True
- Pooled parallel census exact computation still running; latest stdout:
shard 4864 5120 31344 984080 0
shard 5632 5888 21855 796961 0
shard 5120 5376 30928 918960 1
No assertion failure/undecided sign so far. Final degree multiset pending. Keep sessions running through checkpoint; parent knows. All script note paths in riis-k8-strict-order-candidate-games-2245.md.
22:48: latest high scales124,125,126 PASS. Exact stdout:
scale 124 rows 107237 direct 0 equal 17324 skips 5749816142 inversions 0 transitive True
scale 125 rows 122070 direct 0 equal 20154 skips 7450461261 inversions 0 transitive True
scale 126 rows 120546 direct 0 equal 19461 skips 7265589324 inversions 0 transitive True
Low shard5376..5632 PASS 33588 direct,850764 skips,0 inversions. Both sessions still running.
22:50 high alternate cutoff COMPLETE: all scales55..130 PASS. Exact stdout:
scale 129 rows 153092 direct 0 equal 24964 skips 11718478722 inversions 0 transitive True
scale 130 rows 147213 direct 0 equal 23232 skips 10835736846 inversions 0 transitive True
Low shard5888..6144 43602 direct,709678 skips,1 inversion; shard6656..6912 41348 direct,515324 skips,0 inversions. Sole remaining low final tournament gate. Candidate TeX updated to cutoff130 and high55..129 exact pass.
22:50 original high FULL55..134 PASS. Exact last stdout:
scale 131 rows 167011 direct 0 equal 26881 skips 13946226674 inversions 0 transitive True
scale 132 rows 165035 direct 0 equal 25673 skips 13618167422 inversions 0 transitive True
scale 133 rows 186556 direct 0 equal 29568 skips 17401447722 inversions 0 transitive True
scale 134 rows 179055 direct 0 equal 27636 skips 16030229349 inversions 0 transitive True
Pooled low additional shard6144..6400 31665 direct,656079 skips,0 inversions;7168..7424 43984 direct,381616 skips,0 inversions. Sole pending final degree check.
22:51 high exact computation EXIT0, all55..134 PASS. Low final batch still running exact computation, total8959 rows. Last stdout: shard 7424 7680 35228 324836 0; shard 8704 8959 9695 22690 0. Remaining rows7680..8704 across 4 shards, no prior unresolved sign. Leave running and poll after checkpoint if needed.
FINAL pooled exact computation EXIT0, exact stdout:
shard 8192 8448 51661 111795 0
PASS pool 8959 direct 952124 skips 39175237 inversions 67 transitive True
All computational gates now PASS; independent cold mathematical and certificate-logic audit subsequently passed (see the accompanying audit).
