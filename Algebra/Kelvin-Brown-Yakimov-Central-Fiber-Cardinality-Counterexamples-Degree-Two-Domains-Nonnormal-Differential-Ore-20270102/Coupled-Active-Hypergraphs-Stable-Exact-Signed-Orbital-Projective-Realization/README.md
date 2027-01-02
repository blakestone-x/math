# Stable arbitrary-support realization for coupled cyclic Brauer classes

Two exact arithmetic/geometric tests govern the stable problem in a fixed transverse cyclic class with arbitrary overlapping cyclic fields and a pulled-back inertial Azumaya model:

1. **Actual local split test:** the active joint cover splits at the actual support residue, and the inactive cyclic factors tensored with inertia split there. Full-cover splitting at the base projection is unnecessary; inactive factors may cancel the inertial class.
2. **Coherent overlapping arrays:** choose one full cyclic shift per axis occurrence so all shared normalized base-and-orbit marginals agree.

A signed integral full orbital table suffices for exact realization at the prescribed degree, even when no nonnegative table exists. The proof constructs real projective modules by signed subtraction in a semilocal raw crossed order, then compatible flags and exact local transporters over its crossed quotients.

**Stable exact theorem:** coherent arrays always have a rational signed lift with denominators dividing the size of the full orbit quotient (|P/G|). Hence amplification of all widths and generic degree by this bounded multiplier realizes every coherent input in the same center and Brauer class; conversely any uniform amplification that is realizable forces coherence. Arbitrary finite-depth modifications of the amplified grids are covered.

**Original-degree corollaries:** independent cyclic fields (with arbitrary pulled-back inertia) have multiplier one, yielding the complete criterion with weaker actual local arithmetic. Coupled characters at division degree also have an exact original-degree criterion from individual local feasibility alone.

The three-equal-quadratic example exhibits a parity obstruction to an integer signed table at original degree. It does **not** prove that no actual order can realize those arrays by another construction.

[Paper](paper.pdf) · [Source](paper.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](check.py)

Scope: arbitrary coupled transverse cyclic fields, actual inertia independent of transverse variables, split tiled formal grids and finite-depth modifications; internal mathematical audits. No claim of original-degree sufficiency for arbitrary coupled arrays without a signed lift, optimal amplification, global module equivalence, or external peer review.


**Subsequent exact refinement:** [Original-degree raw and tame actual signed-orbit criterion](Original-Degree-Exact-Raw-And-Tame-Actual-Signed-Orbit-Criterion/paper.pdf). The preceding paragraph's open actual-order obstruction is now proved within the precise tame split-inertial one-base-level grid class; the diagonal example's minimum amplification is two, and prime simplex-code families have exact unbounded minimum amplification. General wild and nonsplit actual scope is not asserted in this companion.


**Successor:** [All-characteristic exact actual signed-orbit criterion](All-Characteristic-Exact-Actual-Signed-Orbit-Criterion-Graded-Morita/paper.pdf). The actual-order criterion now covers arbitrary total periods and characteristic, arbitrary pulled-back inertia and finite-depth grid modifications under the precise specified framework. Earlier restrictions remain the scope of this paper, not the latest theorem.
