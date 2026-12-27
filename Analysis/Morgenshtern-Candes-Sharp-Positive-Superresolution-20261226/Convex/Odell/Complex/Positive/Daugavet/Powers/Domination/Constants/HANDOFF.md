# 27 December 2026 · Little Grothendieck constants

[Current results](README.md) · [Manuscript](paper.pdf) · [Formal scope](formal/README.md)

The immediate outstanding problem is the exact constant √2 for a single functional in the diffuse case of [KPP, Questions 1.2 and 7.1](https://arxiv.org/abs/2002.12273v3). For this question it suffices to work with weak-star to weak continuous operators to a Hilbert space on JBW*-triples. [Normal restriction](normal.tex) and the bitranspose show equivalence. Do not substitute the one-state Jordan inequality. Its sharp constant is 2, as proved by the [matrix corner](state.tex).

## What works

* [The image perturbation](metric.tex) gives the sharp infimum √2 and uses no structure decomposition. The squared distance penalty is applied on the image of the unit ball. The perturbed function attains its maximum there. Pull back and use a first derivative to get a normal functional. In the second variation the error is a multiple of the same positive quadratic expression. Two other proofs use a [small operator perturbation](image.tex) or a [support inequality](baire.tex) with a formal [Lean check](formal/README.md).
* A dimension-independent extension of the method of KPP Proposition 3.4 would fail. [The exact finite formula](majorant.tex) shows the loss can approach two even in the presence of a tiny secondary functional. A fixed type II corner already exhibits a discontinuity. It is crucial to choose the perturbation before forming the seminorms.
* [Atomic triples](atomic.tex) permit passage to the endpoint. Bounds on individual ordered singular values survive weak-star passage against compacts. Keep the common limiting list and dominate each limiting density separately. The paired eigenvalues for skew factors and the alternating form for spin factors need their own arguments.

## Next mathematical operation

The direct comparison of b58d985c was invalid since the conjugated right density is just the left density. The [corrected comparison](obstacle.tex) uses transverse commutators. Its extra tail hypothesis fails on the [explicit endpoint functional](odometer.tex). The resulting [if and only if criterion](necessity.tex) concerns only densities commuting with all core diagonal generators. The proof compares two flips enclosing a block of large energy. The sign of that block has a large moment, and the conjugating unitary approximately commutes with both test operators at infinity.

For weights at positions 2^(6j) with magnitude 2^(−j−1) the commuting criterion fails. [Theorem 11](odometer-sparse.tex) now constructs a noncommuting functional for every summable weight sequence in the test, using products of fermionic generators on disjoint intervals and rotations. The diagonal gates on the separating coordinates must be adjusted so the polar lift changes the sign of each rotation axis. The defect is checked for simultaneous linear combinations. [Appendix A](odometer-all.tex) gives a second method in the recurrent case. A norm-convergent sequence of inverse eigenvalue adjustments handles neighboring intervals sharing endpoints. See [review](reviews/odometer-all-analysis.md) for a suggested extension of the second argument.

The general endpoint remains open. The next operation is to test the weak-limit argument for a diffuse type I algebra with a fixed finite-dimensional fiber. Can weak limits of the two positive densities be replaced by pointwise matched spectra using the retained second term of the image-perturbation inequality? Plain weak compactness is insufficient because left and right eigenvectors may oscillate differently. A proposed obstruction must survive noncommuting corrections, even if its initial data are diagonal.

## Verification

Use `latexmk -pdf -halt-on-error paper.tex`, `python3 -B verify.py | diff -u checks.txt -` and the command in [formal/README.md](formal/README.md). The reviews refer to earlier concatenated drafts. The final files split these at input boundaries. The reviews of the sharp lower bound and both image proofs are in [reviews](reviews). The additional endpoint sections have two separate reviews. Run `python3 -B check-odometer.py | diff -u odometer-checks.txt -` for exact identities. No external refereeing or claim of priority is implied. The mission retains the repository authorization to publish substantive dated math checkpoints on main, refresh before integration and never force-push.
