# An odd-degree obstruction to exact complex subquotients of finite polydisks

**27 December 2026 · proposed proofs for specialist evaluation**

**27 December 2026** · [Sharper count for exact Euclidean lifts over both fields](Balls/Compression/README.md) and [matching exponents for a single orientation with fixed parabolic equations](Balls/pricing-lower.tex).

**27 December 2026** · [Quasianalyticity and exact representations of Euclidean balls](Balls/README.md) · [14-page manuscript](Balls/paper.pdf) · [Independent construction and reviews](Balls/reviews) · [Numerical implications in Lean](Balls/formal/README.md)

[14-page paper](paper.pdf) · [Editable source](paper.tex) · [Verification and handoff](HANDOFF.md) · [Internal reviews](reviews) · [Earlier contact bounds and infinite models](../README.md)

Imagine a description of the ordinary Euclidean ball in two complex coordinates by adjoining finitely many auxiliary complex coordinates, imposing complex linear equations, and requiring that each new coordinate have absolute value at most one. The paper proves that such a description is impossible, even if one can choose arbitrarily many auxiliary coordinates. With a sequence of coordinates tending to zero one can recover every length as an infimum. **For every such model the infimum is missed at every nonzero vector.**

## Statements

* **Theorem 1.** For a finite-dimensional complex space of dimension at least two, smoothness of the norm or the dual norm off zero to all orders rules out every isometric subquotient representation over a finite-dimensional \(\ell_\infty\) or \(\ell_1\). This closes the Euclidean and remaining power-of-two cases from the [contact argument](../contacts.tex). Together with the earlier positive construction the least ordinal endpoint for \(\ell_p^n\), \(2\le n<\infty,\ 1<p<\infty\), is \(\omega\).
* **Theorems 2 and 8.** Let \(Q:E\to X\) be a metric quotient from a closed subspace of complex \(c_0\). Suppose \(2\le\dim X<\infty\) and either the norm or its dual is real analytic off zero, or \(X=\ell_p^n\) for \(1\le p<\infty\). The image of the closed unit ball is exactly the **open** unit ball. [Corollary 9](exponents.tex) gives a consequence in \(E^*\). Every isometric Euclidean plane there misses every nonzero norm-attaining functional.
* **Theorems 3, 8 and 10.** A unit vector has a finite certificate if a norm-one functional taking value one there pulls back to a functional extendible at norm one using just finitely many coordinates. For the same targets and even with bounded sequences as the ambient space, these vectors form a meagre set of Hausdorff dimension at most \(2n-2\). This bound is sharp in the Euclidean plane, where a single finite list can certify every real unit vector and every common phase rotation of one.

## Key step

When an average of points of the closed disk reaches its boundary, every term of positive weight must coincide. A finite certificate therefore fixes a tuple of phases uniquely after a common rotation. The real solutions of polynomial equations have a parity constraint when only one such tuple exists. This gives a sum-of-two-squares identity over the original coefficient field. For Euclidean length it would force the irreducible polynomial \(1+t^2+u^2\) to occur with even multiplicity in itself. [Short proof](odd.tex)

For an analytic norm the corresponding obstruction is topological. A phase chosen on the complex projective line would have an even number of turns around each possible singularity, while changing coordinates at infinity adds one turn. [Local parity](winding.tex) · [Analytic and dual applications](application.tex) · [Openness of attained directions](open.tex)

The manuscript has no full formal verification. [Exact calculations](checks.txt) support the examples. Priority, completeness of the literature comparison and external review remain open.
