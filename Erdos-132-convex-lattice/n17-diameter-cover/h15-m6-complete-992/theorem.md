# Fifteen hull vertices and six diameters are excluded

Under the established17-point Erdős–Pach counterexample hypotheses and the global diameter-forest theorem, no configuration has fifteen strict hull vertices and exactly six diameter pairs.

The complete independent census has277 no-three-cover diameter forests:28 two-tree types,100 three-tree,104 four-tree,38 five-tree,7 six-tree. For each, each of the two nonextreme sites has at most two second-distance neighbors by the same ear/wedge/profile argument as the pinned hull-only framework. Therefore at least14 of the at least18 second-distance pairs lie on the hull. Exact admissible second-distance marking counts are13600,42620,39038,9689,1894 respectively, total106841.

The unseeded Python census and the independent JS orbit-index enumeration match every canonical diameter edge set, forest component count, and marking count, not just aggregate totals. The source uses15 hull sites and105 hull chords; all other propagation rules are the established cap, strict crossing-sum, ordered-product, equal-rank SSS and circle rules. Eight distance ranks suffice: after six diameters, at most seven other distances can each occur at least18 times among136 pairs.

All four exact raw-index shards are rejected during grouped propagation:3020 group visits, no terminal rank masks, no incomplete budgets, no residual labels or Gram step. Full pure and native executions were both run and agree exactly. No forced inactive chord or special lens hypothesis is used.

Run python verify.py for the independent277-type census, per-type crosswalk, per-shard denominators and full pure replay. python verify.py --accelerated compiles and uses the supplied C++ addon. All sources and actual four production ledgers are included.

This is the six-diameter multiplicity only; other multiplicities and other hull sizes require their separately verified exclusions. This theorem alone does not prove the entire17-point conjecture.
