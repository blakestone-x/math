# Exact coupled cyclic Brauer realizations and unbounded necessary amplification

Companion to the stable coupled cyclic Brauer realization manuscript, [immutable revision c0c92f27](https://github.com/blakestone-x/math/commit/c0c92f2729ad707dce94c752e673c2b90b6d5738). Independently internally audited proof; external review and priority remain provisional.

**Actual-order theorem.** For tame cyclic degrees, split inertial Brauer class, one base level per active axis, and exact completed grids, a finite prime order of the specified degree exists if and only if the normalized local orbit tables, after permitted cyclic shifts, are the marginals of a signed integer table. The result allows zero joint-cell widths and arbitrary ground fields, including missing roots of unity. Reflexive crossed powers give the exact root lift even where ordinary ideal powers fail. Equal semilinear descent factors give the required raw projective residue vector without assuming a raw-projective origin.

**Raw-projective theorem.** For the explicitly specified raw-projective split-flag construction, the signed criterion is necessary and sufficient for all cyclic degrees, all characteristics, arbitrary raw matrix size and all base counts. The proof computes the entire residue-vector image using classical skew-polynomial K-theory and reconstructs the full signed table by integer base interactions across crossed strata.

**Unbounded necessary actual amplification.** For every prime p and rank d≥2, genuine coupled classes with orbital quotient of order p^d have individually feasible, coherent local tables whose exact minimum actual amplification is p^(d−1), under every allowed shift. This holds both for uniform positive tables and for a two-concentrated-direction example with missing cells. The minimum is |O|/p, near-sharp relative to the previous bound |O| and unbounded even at a fixed prime.

The original tame diagonal quadratic three-pair instance is a concrete special case: no degree-four order realizes the three locally feasible width-one split grids, while factor two suffices. This is actual-order nonexistence, not just an obstruction to one construction.

**Not asserted:** an unrestricted actual-order criterion with nonsplit inertia, wild cyclic degrees, additional base levels or arbitrary finite-depth modifications. The raw-projective equivalence has its own broader but distinct scope.

[Proof PDF](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md) · [Simplex diagnostic](check-simplex.py) · [Interaction diagnostic](check-interactions.py) · [Root-power diagnostic](check-root-powers.py) · [Parity diagnostic](check-parity.py) · [Hashes](MANIFEST.sha256)


**Successor:** [All-characteristic exact actual signed-orbit criterion](../All-Characteristic-Exact-Actual-Signed-Orbit-Criterion-Graded-Morita/paper.pdf). The actual-order criterion now covers arbitrary total periods and characteristic, arbitrary pulled-back inertia and finite-depth grid modifications under the precise specified framework. Earlier restrictions remain the scope of this paper, not the latest theorem.
