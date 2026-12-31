# Lean: arbitrary-pair Sylow synchronization under normal extensions

The file uses actual Mathlib finite groups, normal subgroups, quotients, Sylow subgroups, group conjugation actions and subgroup intersections. It proves the general algebraic closure component of the Lisi–Sabatini companion theorem.

* `StrongT G` quantifies any finite list of distinct prime numbers and independently chosen Sylow pairs, and requires a single conjugator making all intersections trivial.
* `StrongD G` additionally quantifies independently given target conjugators and requires one conjugator whose intersections are contained in every respective target intersection. The conjugation convention is x Q x⁻¹; replacing source conjugators by their inverses gives exactly the equivalent source convention.

## Exact proved results

* `T_implies_D`.
* `exists_kernel_sylow` and `kernelSylow_coe`: the intersection of a Sylow subgroup of G with a normal subgroup N is a genuine Sylow subgroup of N, as the actual comap to N. The proof uses the Mathlib existence of a Sylow extending a p-subgroup, conjugacy of Sylows, normal conjugation and maximality. No external index formula or structural hypothesis is assumed.
* `quotientSylow_coe`: the actual quotient image is a genuine Sylow subgroup of G/N (Mathlib surjective image theorem). Lifting a common quotient witness forces each full intersection into N, uniformly for all further conjugators in N.
* `D_normal_extension`: for every finite G and normal N, StrongD N and StrongT (G/N) imply StrongD G. The proof transports arbitrary independent kernel targets using Sylow conjugacy inside N and applies the genuine domination hypothesis there.
* `T_normal_extension`: StrongT is closed under arbitrary finite normal extensions, with no splitting or coprimality assumption.
* `T_of_series` and `D_normal_series`: exact induction on a finite normal-extension series with T factors, and the corresponding D-kernel extension. This gives the normal-series argument used in the paper.
* `T_equiv` and `D_equiv`: invariance under actual multiplicative group equivalences.
* `badSet_card_self`: for finite G, arbitrary independent Sylow pairs have exactly the same number of bad conjugators as the self-pair, by conjugacy and an actual permutation of G. `T_of_self_risk` proves the union-bound sufficient condition for T, using cardinality of the finite union rather than probability axioms.

The proof formalizes the full abstract normal-extension and transfer theorem and the finite risk-count implication. It does not formalize the metanilpotent central-layer construction, the classification of simple groups, the large-rank source probability bounds, or the exceptional GAP and alternating-group numerical certificates. The complete all-nonabelian-composition-factor and metanilpotent-kernel conclusions in the paper use those inputs; the Lean normal-series theorem states the needed factor hypotheses explicitly. No all-finite-group or arbitrary-solvable-group claim is made.

## Reproduction

Use Lean 4.30.0-rc1 (commit 714601ba) and pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Set MATHLIB_ROOT and LEAN_BIN; run `bash build.sh`. The source proof and a fresh importer print matching reports for all 26 declarations; only propext, Classical.choice, Quot.sound or fewer are allowed. No new axiom, native decision or admitted theorem is used.
