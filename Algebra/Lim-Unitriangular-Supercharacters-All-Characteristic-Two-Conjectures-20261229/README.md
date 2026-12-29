# Characteristic-free degree and constituent bounds for unitriangular supercharacters

**Complete answers to Lim's Conjectures 2.16 and 1.3, and the conjectural removal of the characteristic restriction after Theorem 1.7**, in [On asymptotics of unitriangular groups, arXiv:2612.35750v1](https://arxiv.org/abs/2612.35750v1).

For every finite field, each constituent degree exponent e obeys the proposed bound d(Λ)−(|Cr(Λ)|+m(Λ))/2, and the number of constituents of a labelled supercharacter shape is at most q^m(Λ). For all prime powers q tending to infinity with fixed n and 1≤e≤n/2−1, the number of irreducible characters of UT_n(q) of degree q^e equals (n−2e−1)q^(n+e−2)+O_n(q^(n+e−3)).

The proof combines Halasi's classical monomial induction over F_q with Lim's triangular commutator submatrix. Opposite echelon pivots force a nontrivial central commutator in any inducing subalgebra of excessively small codimension. A separate finite Fourier argument gives the characteristic-free constituent count; Marberg's earlier arbitrary-characteristic orbit-count formula is explicitly credited. The new result concerns the local degree and constituent bounds and their small-degree asymptotic implication, not the overall class-count growth (see [Nilradical's December 15 research draft](https://nilradical.ai/results/higman/)) or total fixed-n Conjectures 1.5/5.3 or polynomiality.

[Five-page PDF](manuscript.pdf) · [LaTeX](manuscript.tex). Two independent hard cold audits of each of the three statements, director primary-source verification and proof review. No external peer review or confirmed first priority. PDF SHA-256 `5fbae74e9f19a913342c3aba9f330732b851c7ffb9394d59ed7347cfae800955`.

Publication provenance: the earlier [FPSAC 2026 proceedings paper, SLC 95B Art. 3](https://www.mat.univie.ac.at/~slc/wpapers/FPSAC2026/3.pdf) states the same minimum-degree result as Conjecture 2.7, and its Proposition 1.2 was conditional; both are now answered unconditionally in this packet. Its aggregate Conjecture 1.3 corresponds to the expanded arXiv Conjecture 1.5 and is not claimed here.


[Actual Lean opposite-pivot commutator obstruction](Lean-Actual-Opposite-Pivot-Obstruction/README.md): 12 declarations, two fresh builds, exact linear-algebraic mechanism. Group-character proof remains prose.
