# Fifteen strict hull vertices and seven diameters are excluded

**Theorem.** A hypothetical 17-point Erdős–Pach #132 counterexample with exactly fifteen strict hull vertices cannot have seven diameter pairs.

Use the pinned diameter-forest, no-three-cover, and eight-distance reductions, with the [generic convex-cap, crossing and rank rules](../h12-m10-complete-926/theorem.md) and the same [size-parametric ear/wedge rules](../h15-m5-complete-992/theorem.md) used for the other fifteen-hull multiplicities. For each admissible seven-edge diameter forest the independent profile enumeration again limits each of the two nonextremes to two second-distance neighbors. The strict disk argument excludes a second-distance pair between the two nonextremes; hence at least fourteen of the eighteen or more second-distance pairs are hull pairs. No forced inactive-chord or isolated-second-distance assumption is used.

The independent Python generator and JavaScript generator agree on the complete sets of marked hull edges for all **531** dihedral diameter orbits. The comparison transports full masks, not just counts, to canonical dihedral coordinates. With one through seven nontrivial diameter trees, the orbit and mask counts are respectively (6,571), (66,8421), (189,26805), (181,15846), (76,4711), (12,408) and (1,37), summing to **56,799** full second-distance markings. The native and pure JavaScript rank programs both give the same exact four-shard ledger:

| Raw index mod 4 | Orbits | Hull masks | Grouped visits |
|---:|---:|---:|---:|
|0|132|14,265|1,354|
|1|134|13,773|1,290|
|2|133|14,072|1,290|
|3|132|14,689|1,296|
|Total|531|56,799|5,230|

All ten top-four gap chambers are included. Every group rejects by inherited exact propagation before any terminal search, so no rank-label, Gram, numerical tolerance, or exhausted budget enters the conclusion. The native and pure ledgers have zero pending rows.

Run python3 verify.py for the independent exact mask-set audit and all pure JavaScript searches. Add --accelerated to rebuild and replay the C++17 helper instead. The proof uses the previously established geometry and finite classification; the checker verifies the exhaustive finite search for this particular multiplicity.
