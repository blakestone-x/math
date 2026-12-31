# Exact excess-eight criterion for odd-one quintuple packings

For sufficiently large n≡1 mod6 with required leave excess u≡3 mod5, excess eight is feasible precisely when binom(n,2)≡0 or 12 mod24.

This determines one new exact progression: n≡13 mod240 has minimum excess 13. An explicit disjoint kernel of excess 13 verifies the upper bound; the earlier excess-three exclusion and this exhaustive excess-eight classification give the lower bound. The other five d=3 progressions (43,103,133,163,223 mod240) now have lower bound 13. Exact minima are known in 20 of the 40 odd-one progressions. No full odd-one table or numerical first valid order is asserted.

Coverage: all 841 defect multigraph orbit representatives at u=8, including 255 at h=7 and 240 at h=8. The three exact checker versions use the same normalized tile generator as the earlier low-excess paper. Flat and suffix versions add transparent, necessary parity pruning and exact memoization. The h8 output retains per-case checker provenance; no incomplete run counted.

Reproduce or verify:

    python verify-coverage.py
    python witness-13.py
    python next-queue-u8.py
    g++ -O3 -std=c++17 tile-check-suffix.cpp -o tile-check
    for h in $(seq 2 8); do
      python tile-data.py 8 "$h" > tile-data.txt
      ./tile-check < tile-data.txt
    done

The full exhaustive replay may take sustained compute. The supplied outputs are from completed exact runs; different safe pruning versions may give different node counts but identical feasible residues.

Earlier rank-five, low-defect, bounded-kernel and u5/6/7 tile contributions are credited with pinned canonical versions in the manuscript. This is a refinement, not another independent solution of the same rank-five problem.
