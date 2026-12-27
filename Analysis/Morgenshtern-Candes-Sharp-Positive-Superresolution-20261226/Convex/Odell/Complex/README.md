# Complex isometries in subquotients of spaces of continuous functions

**27 December 2026 · proposed proofs for review**

[28-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Proof map, checks and continuation](HANDOFF.md) · [Independent reviews](reviews) · [Real case and Odell’s question](../README.md)

A subquotient is obtained by taking a closed linear subspace and then a quotient by another closed linear subspace. The order can be reversed. Here the resulting complex linear map has to preserve every length exactly. A space is called representable in this paper if it is isometric to a subquotient of the complex continuous functions on a scattered compact Hausdorff space. Scattered means that every nonempty subset has a relatively isolated point. For separable targets a countable compact space suffices whenever any scattered one works.

## Why the field matters

For real spaces the companion paper gives a representation with an optimal ordinal bound in terms of the Szlenk index for spaces containing no copy of \(c_0\). Over the complex numbers it gives arbitrarily small distortion, and an obstruction in the plane with the sum norm. The new results show how to recover exact isometries in some cases and why even small geometric changes in a norm can make this impossible in others.

* **Theorems 1 and 7.** Complex \(\ell_p\) for every \(1<p<\infty\) is isometric to a subquotient of \(C[0,\omega^\omega]\). So are \(\ell_p\)-sums of finite-dimensional \(\ell_{r_j}^{n_j}\) spaces for arbitrary \(1<r_j\le\infty\). There is no common bound on the dimensions or separation of the inner exponents from one. The ordinal is least possible even up to isomorphism for infinite sums. For finite sums one may use \(c_0\). [Deficits](defect.tex) · [Finite grids](rounding.tex) · [Phases](phase.tex) · [Reconstruction](reconstruction.tex)
* **Theorems 3 and 15.** In finite dimensions a quadratic lower bound on the modulus of convexity suffices. The same bound on the dual modulus suffices if the original norm is strictly convex. A smooth norm in complex dimension two demonstrates failure without that strictness. For every positive nondecreasing \(\mu(t)=o(t^2)\) there is already a nonrepresentable norm in complex dimension two with modulus at least \(c\mu(t)\). [Pair obstruction](pairs.tex) · [Dual case](duality.tex)
* **Theorem 17.** The same weaker lower bound can hold simultaneously for the space and its dual while both fail to be representable, in complex dimension five. For example one norm and its dual can each have a lower bound of every power strictly above two, with constants depending on the power. [Interpolating contacts](contact-interp.tex) · [Proof by incompatible partial derivatives](contact-kernel.tex)
* **Theorem 4.** On a complex Banach space of dimension at least two the representable equivalent norms form a meagre set. They are dense when the space and its dual are separable. In finite dimensions a residual set of norms precludes representation on every two-dimensional subspace simultaneously. The topology here is uniform relative error on the whole unit sphere.
* **Theorem 11 and Proposition 13.** Along any outward ray in an isometric subquotient of a finite polydisk the excess norm is locally zero or has order \(2^L\). The least ambient dimension for order \(2^L\), \(L\ge1\), is \(2L-1\) for a ray and \(2L+2d-1\) for all nonzero directions of a complex \(d\)-plane at one point. This gives the least height two for \(\ell_p^n\) when \(n\ge2\), \(1<p<\infty\) and \(p\) is not a power of two. The Euclidean case remains open here. [Finite contact argument](contacts.tex)
* **Theorem 2.** Every finite-dimensional complex norm occurs as a metric quotient of an equivalent strictly convex norm on \(c_0\) that is real analytic off zero. Thus even these two regularity properties together are insufficient for representability in infinite dimensions. [Analytic renorming](negative.tex)

## A way to see the obstruction

A norm-one complex measurement that gives exactly one on a unit vector forces agreement of all its averaging terms at that vector. On a countable compact space some averaging point must be shared by many measurements. When a second measurement nearly agrees in absolute value, the variance bound forces their phases at the shared point to agree up to a controlled error.

The five-dimensional example forces the angle at that point to be constant along every horizontal segment of a small square. Its vertical rate of change would simultaneously have to depend on the horizontal position. These requirements are incompatible. A curve moving at unit speed with small oscillations at infinitely many scales lets the example retain the stated quantitative convexity on both sides.

The formal proof in the parent directory concerns the real Odell counterexample. These complex theorems have mathematical proofs, internal reviews and [supporting computations](verify.py). They have no Lean certification. External peer review and completeness of the literature comparison remain open.
