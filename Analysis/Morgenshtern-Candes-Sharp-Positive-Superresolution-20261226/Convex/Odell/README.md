# Ordinal subquotients and Odell’s Problem 4

**26 December 2026 · proposed solution and representation theorem for evaluation**

**27 December 2026** · [Quasianalyticity and exact representations of Euclidean balls](Complex/Polydisks/Balls/README.md) · [11-page manuscript](Complex/Polydisks/Balls/paper.pdf) · [Independent construction and reviews](Complex/Polydisks/Balls/reviews) · [Numerical implications in Lean](Complex/Polydisks/Balls/formal/README.md)

**27 December 2026** · [Odd-degree obstruction and nonattainment](Complex/Polydisks/README.md) · [Paper](Complex/Polydisks/paper.pdf) · [Bochner spaces and absolute sums](Complex/Cycles/README.md) · [Complexity of fixed ordinal models](Complex/faces-fixed.tex)

**27 December 2026** · [Cycle criterion for exact complex subquotients](Complex/Cycles/README.md) · [Theory and applications](Complex/Cycles/paper.pdf) · [All countable ordinal heights in complex dimension two](Complex/faces-hierarchy.tex) · [Independent arguments and continuation](Complex/Cycles/HANDOFF.md)

**27 December 2026** · [Complex isometries and the sharp modulus threshold](Complex/README.md) · [57-page paper](Complex/paper.pdf) · [Simultaneous obstruction, audits and continuation](Complex/HANDOFF.md)

[One quotient and one subspace for each Szlenk class](Universal/README.md) · [18-page paper](Universal/paper.pdf) · [Sharp compact-operator threshold and next questions](Universal/HANDOFF.md)

[12-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Direct proof for sequence spaces](direct.tex) · [Formal scope and replay](formal/README.md) · [Historical comparisons](prior.tex) · [Research handoff](HANDOFF.md)

## The question

In [Section 3, Problem 4](https://arxiv.org/abs/math/9201219), p. 11 of the preprint, Edward Odell records a problem he calls well known. The article appeared in 1992. If one takes a quotient of the continuous functions on the ordinal interval \([0,\omega^\omega]\), must every infinite-dimensional closed subspace still contain a copy of \(c_0\), the space of sequences tending to zero?

**The proposed answer is no.** Some quotient contains a closed subspace isometric to real \(\ell_2\), which is reflexive. This also answers the more general question on quotients of \(\ell_1\)-preduals attributed to Rosenthal by [Gasparis, p. 2](https://arxiv.org/abs/0809.1808). Earlier examples of reflexive quotients of \(c_0\)-saturated spaces include spaces explicitly proved unable to embed into any such countable compact continuous function space. The order of the two operations matters. Neither a direct quotient onto \(\ell_2\) nor an embedding of \(\ell_2\) into the original space is possible.

A quotient identifies functions whose difference belongs to a chosen closed linear subspace. A subquotient means we both restrict to a subspace and identify functions in this way. In the construction, each vector has a bounded encoding by continuous functions. The encoding itself can be nonlinear. Every scalar measurement of the vector can be read back exactly by averaging evaluations of its encoding. All the ways of encoding a given vector then agree in the quotient, and there the correspondence is linear and preserves lengths.

## General results

Write \(K_\xi=[0,\omega^{\omega^\xi}]\) with the order topology, where \(0<\xi<\omega_1\). The Szlenk index measures how long it takes to remove pieces of small norm diameter from the dual unit ball using relatively weak-star open sets, over all positive accuracies.

* **Theorems 1 and 4.** Every separable real space \(X\) with \(\mathrm{Sz}(X)\le\omega^\xi\) is isometric to a subquotient of \(C(K_\xi)\). This bound is necessary even for isomorphic representation when \(X\) contains no copy of \(c_0\). A bounded real operator with separable range and the same index bound factors through such a subquotient with product of norms exactly its norm. Necessity holds if the closure of the range contains no \(c_0\).
* **Corollaries 3, 11 and 12.** Varying the countable compact metric space gives exactly the separable real spaces with separable dual. At each index bound the displayed ordinal is least possible even for reflexive targets. At \(\xi=1\), one fixed quotient contains every separable space of index at most \(\omega\) isomorphically, using [Causey–Lancien, Theorem A](https://arxiv.org/abs/2203.13128v2). The isometric statement permits the quotient to depend on the target.
* **Theorem 13.** Every quotient of \(C(K)\) is \(c_0\)-saturated exactly when \(K\) has finite Cantor–Bendixson height. This holds for arbitrary compact Hausdorff \(K\). Finite height means that repeatedly removing isolated points empties the space in finitely many rounds.
* **Corollary 14.** For every compact Hausdorff \(K\) of infinite height a convex 1-Lipschitz function on \(C(K)\) has best global convex twice continuously differentiable minorant error on each centered ball equal to its radius. For compact metric \(K\) this gives the exact dichotomy for the [Azagra–Mudarra approximation questions](../README.md).
* **Proposition 7.** Arbitrarily small distortion is possible for complex scalars. Exact isometry can already fail for complex \(\ell_1^2\).

## How to check it

1. [Single accuracy](compact.tex). Approximate all functionals in a weak-star compact set by a countable compact family of possibly nonlinear functions on the primal unit ball. The last surviving derivative supplies finitely many representatives. Use lower-rank approximations away from that derivative. Each input determines when the representative becomes accurate enough. This controls the topology of the parameter space without needing a countable dense set in the operator domain.
2. [Reconstruction](reconstruction.tex). Use only finite tuples compatible with a common functional. Feed the error on each successive level into a clipped scalar recursion. For input in the open ball, all corrections tend uniformly to zero, exactly what continuity at the final added point requires. A geometric series of evaluations recovers all scalar pairings. Pass to the kernel quotient to recover a linear map.
3. [Converse](converse.tex). Unless a map on a subspace fixes a copy of \(c_0\), finitely many initial summands must control it at each accuracy. The compact relation estimate transfers that bound to the Szlenk derivatives. The ordinal cost is sharp by the generalized Baernstein examples of [Causey, Proposition 4.2](https://arxiv.org/abs/1308.5416).
4. [Applications](examples.tex) and [elementary specialization](direct.tex). For the original problem read Section 5.2 together with Section 3 and the last part of Lemma 6. One can bypass the general transfinite model and the converse entirely.

## Verification status

**[Complete Lean counterexample on the specified ordinal](formal/README.md).** The theorem [Predictor.odellOrdinal](formal/OrdinalQuotient.lean) proves the existence of a closed \(N\subset C([0,\omega^\omega],\mathbb R)\), a linear isometric inclusion of real \(\ell_2\) into the quotient and failure of \(c_0\)-saturation. It uses the order topology, with both endpoints included. The [separate countable compact construction](formal/Counterexample.lean) has also been retained. Neither proof has any remaining model or pairing hypotheses. The [83 axiom reports](formal/receipt.txt) have been independently replayed with Lean 4.37.1 and pinned Mathlib. The formal proof updates an inner product predictor whenever its error exceeds the requested accuracy. Every such update spends at least the squared accuracy in squared norm. Finite lists of updates can be encoded by clopen ordinal intervals. The general Szlenk criterion, the common universal quotient and the convex application are outside these Lean statements. [Rational tests](verify.py) exercise the direct construction and both interior and endpoint behavior of clipping. They are finite diagnostics.

~~~sh
latexmk -pdf -halt-on-error paper.tex
python3 -B verify.py | diff -u checks.txt -
set -o pipefail
bash formal/check.sh /path/to/mathlib4 | diff -u formal/receipt.txt -
~~~

The [original independent sampling proof](reviews/convex-poly.md) gives arbitrarily small distortion. Two reviewers started from the statement before seeing this proof. See the [first challenge](reviews/odell-first.md), [second assessment](reviews/odell-second.md), [adversarial review of both routes](reviews/odell-strong.md), [independent converse](reviews/odell-classes.md) and [line-by-line audit of the four main source files](reviews/odell-final.md). The reviews include earlier variants, one failed finite truncation, and explorations beyond the manuscript. They are internal research-agent reports. The searches described there have not located a previous resolution. Priority and external peer review remain open.
