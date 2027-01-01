# Verification

- Primary: Cavenagh–Wanless, arXiv:2612.50637v1, Conjecture 2, Theorem 1, Lemmas 23–25 and example (8). Explicit prior for shift-zero direct-product lifting, seed group's symmetric partition, ordinary transversal criterion and odd extension. Older ordinary plex result credited.
- The proof is mathematical induction after the exact finite seed. For each shift c, checker validates both involutive permutation partitions of C2×C4 and complementary symbol counts. Translating both coordinates handles all shifts.
- Actual Python replay: 64 complementary pairs; 64 full lifted 2-plexes across 8 shifts; all 256 table cells of each extension partitioned, balanced profiles verified. Independent reviewer also counted 128 diagonals and 2048 cell placements. Checker SHA256 b3b496ceb334723b2ef52618f024240033038fb479827e7533d9da93378621f8. Compare output using `python3 checker.py | diff - checker-output.txt`.
- Two independent analytical cold reviews (root and flagship) passed all lifting, finite base, subgroup-chain, odd extension and scope arguments. Recent/older exact source and canonical gates found no matching nonsplit lifting theorem; no absolute priority assertion.
- No solver reliance, Lean formalization, peer review, claim about cyclic/elementary Sylow 2 groups, or full conjecture resolution.
