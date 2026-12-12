# Eleven hull vertices, six diameters: three-tree case excluded

Under the established n=17 Erdős–Pach counterexample assumptions and the pinned hull, circle, no-three-cover and nonextreme-spoke reductions of batches 977 and 984, no configuration has eleven strict hull vertices, exactly six diameter pairs, and exactly three nontrivial diameter-tree components. Isolated hull sites are allowed.

Independent unseeded Python enumeration gives 160 eligible dihedral diameter orbits and 115,451 admissible second-distance hull markings. The exact search covers every orbit in four raw-index-modulo-four shards. All 35,573 terminal masks are excluded: 35,491 directly, with 65,541,250 direct visits; the remaining 82 rows are retried in all ten top-rank chambers. Every one of these 820 chambers completed, using 2,676,198 visits with maximum 33,285. No full rank assignment survived; no Gram exclusion is needed.

The production first-pass budget is only a handoff threshold, not an exclusion. Each emitted pending row is matched exactly to its completed retry. Independent denominator counts reconcile shard by shard. This is production exact computation, not a claim of independent duplication of every search node or Lean formalization.

Source engines are byte-identical to batch 986 h11 engines and the prior h11,m6 root calculation. The pinned sibling batch 986 provides the exact source, hash-checked by the verifier. Run `python3 verify-f3.py --receipts` to check the stored ledgers and input census, `python3 verify-f3.py` for a pure source replay, or `python3 verify-f3.py --accelerated` for the native C++17 helper. The first pass uses `SECTOR=f3 node combined.cjs 4 J 6` for J=0,1,2,3. No claim is made here about the two-tree sector or the full Erdős #132 conjecture.
