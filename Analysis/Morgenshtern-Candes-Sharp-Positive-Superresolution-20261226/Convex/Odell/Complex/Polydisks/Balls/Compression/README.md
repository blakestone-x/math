# Exact Euclidean balls from subexponentially many copies of a plane

**27 December 2026 · proposed proofs for independent evaluation**

[20-page manuscript](paper.pdf) · [Editable source](paper.tex) · [Proof and research record](HANDOFF.md) · [Mathematical reviews](reviews) · [Partial Lean checks](formal/README.md) · [Quasianalytic obstruction](../README.md)

## Statement

Over either field, there is a fixed two-dimensional normed space \(Y\), with smooth positively curved unit sphere and norm arbitrarily close to Euclidean in \(C^2\), such that for every \(n\ge2\)
\[
  \ell_2^n\text{ is linearly isometric to a subquotient of }
  \ell_\infty^M(Y),\qquad M\le\exp(C_Y n^{1/3}(\log(2n))^{2/3}).
\]
The complex result uses a complex plane and complex linear maps. The constant may depend on the chosen plane. The [earlier construction](../construction.tex) used \(\exp(O(n))\) copies. The companion paper rules out every finite number if the smaller balls are analytic.
The improved logarithmic exponent comes from [Theorem 8](cm-cube.tex). The earlier construction is retained as the starting point. The [independent review](reviews/cm-cube-review.md) covers the wider window and the new coefficient estimates. These parts are written mathematics.


## Why exactness is possible

Imagine cutting a stack of identical two-dimensional disks by equations through the center, then projecting the slice onto \(n\) coordinates. We want a perfectly round ball. With ordinary round disks this fails for \(n>2\). A smooth change in a small part of each disk changes the answer.

For each pair of unit vectors we recover their inner product exactly. A random projection discards much of the information, so we first design a polynomial reading that removes the bias. We then select one finite list of projections that can reproduce the requisite averages exactly for every direction. A cubic arc on the disk gives the needed freedom to realize these readings without exceeding the unit norm. In the complex case two offsets on a parabolic patch recover the imaginary component.

The representation is existential. The proof does not give a practical design algorithm or show the bound optimal. Specialist review and priority are open.
