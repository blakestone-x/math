# The missing single cyclicity value two for bijective tropical-linear matrices

This manuscript classifies bijective max-plus linear maps preserving just the cyclicity-index value 2. For n≥5 this forces full-index preservation. At n=3,4 explicit diagonal shift/permutation exceptions remain. The order-two classification is included for completeness and follows also by inversion from the prior value-one result. A sharp finite-support testing cutoff is three entries at n2, four at n3/4, six at n≥5, for arbitrary real weights on those supports.

Source: Guterman–Vlasov–Zhilina arXiv:2610.32897v1 explicitly treats individual values k≠2. We use the established coordinate-support lemma and the companion canonical support characterization from directed cycle lengths 2 and 3, plus classical potential shifts. The older simultaneous 1&2/full-index result is not claimed new. No nonbijective classification.

Run `python3 checker.py` for exhaustive unweighted loop-deletion and reciprocal-pair/triangle support diagnostics at small dimensions; expected output in `checker-output.txt`. This finite calculation supplements, not replaces, the exact weighted proof.

Internally independently mathematically checked. External priority provisional; not peer reviewed or Lean formalized.
