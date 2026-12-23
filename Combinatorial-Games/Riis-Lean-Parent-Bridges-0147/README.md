# Additional p=1/16 Lean certificate bridges (0147)
These verified modules supplement the published Riis-Lean-Certificate-Kernels-0144 bundle, whose exact RiisP16CatalogFormal.lean module is the dependency. Build the latter as RiisP16CatalogFormal.olean with pinned Lean 4.19.0, then compile the two new modules under the same Mathlib environment. See author receipts.

- RiisP16CompactParentCore: exact 36 given residual catalog rows have the common pure-zero guard and finite cap failures, each of 1980 given parent entries passes the necessary constraints and the compact no-extension test.
- RiisP16ListedParentRealGate: all 594 eligible given parent entries' exact integer cross-products imply the strict real corrected-rank inequalities, with positivity justified by checked row statistics.
- Independent compact parent checker validates the complete parent grid mathematically and exactly for the supplied residual catalog. It uses the literal ROWS in the published independent 0120 verifier; command: python3 compact-parent-checker.py path/to/riis-p16-independent-parent-extension-checker-games-0120.py.
- General unfair rational mean separation argument uses an elementary common-denominator proof; formal 0140 covers full actual genuine profiles at p=1/16.

These are not an end-to-end Lean proof of Riis Question 2. Source kernel identities, low-one-count exclusions, global residual descriptor/log-lattice coverage, and exact catalog completeness still require formalization. Both new modules author-compiled EXIT0 with only standard axioms (see receipts); independently replay as desired.


[Independent root exact replay of the compact parent checker](independent-root-replay.txt) passed all stated counts. Source proof: [full Q2 packet](../Riis-One-Sixteenth-Full-Q2-0119/README.md); import dependency: [Lean kernels](../Riis-Lean-Certificate-Kernels-0144/README.md).
