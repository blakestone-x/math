# Fixed subgroups of finite abelian groups: an exact height criterion

[Proof PDF](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md)

This paper gives a necessary and sufficient test for a prescribed actual subgroup of a finite abelian group to be exactly the fixed subgroup of one automorphism. For odd-primary groups every subgroup occurs. For the 2-primary part one tests explicit dimension inequalities at the singleton homocyclic levels.

The criterion yields complete corrected classifications of the fixed-subgroup family's sublattice and strict-interval-density properties. In particular:
- the five realized subgroups of C2 × C4 form a sublattice, although the group has singleton homocyclic factors;
- C2² × C4 is not interval-dense, since no line of the direct factor C2² is realized.

These are corrections to the two abelian assertions in Section 3 of [Obreja and Tărnăuceanu, arXiv:2611.07224v1](https://arxiv.org/abs/2611.07224v1). The paper also gives an independent proof of their all-subgroups result (Theorem 1.2), whose statement is retained.

The work is scoped to finite abelian groups and actual fixed subgroups, not arbitrary nonabelian groups. The classical automorphism structure and earlier particular fixed-point count papers are credited. Two independent analytic reviews and two exact finite-checking implementations passed; no absolute priority or external review is asserted.

## Files and reproducibility
- manuscript.tex: full proof.
- verify.js: dependency-free supplementary exact finite census. Run `node verify.js`; arrays encode cyclic exponent lists. It checks actual automorphisms, every subgroup, and the resulting lattice/density tests.
- verify-independent.js: independently implemented exhaustive census of endomorphisms, automorphisms and subgroups for the same fixtures.
- VERIFICATION.md: scope and verification status.

[Companion: exact counts for every prescribed actual fixed subgroup](Prescribed-Fixed-Subgroup-Exact-Counting/README.md), with pointwise product and Möbius inversion over elementary subgroups. It is separately audited and credits earlier cardinality and rank-two counts.
