# Inputs and audit notes

13 December 2026 · Author's checks

The mathematical starting point is [checkpoint 15](https://github.com/blakestone-x/math/commit/e8f681deffdbb2078a84d30c01b1d649903c762b).

| Input | Use |
|---|---|
| [Strip](../../../../../../proof.pdf), pp. 2–6 | Exact score and localization for $n\ge1024$ |
| [Arithmetic](../../../../../proof.pdf), pp. 2–6 and [transcript](../../../../../search.txt) | Score normalization, old small census, strict near misses and qualitative finiteness |
| [Effective reduction](../../../../proof.pdf), pp. 2–4 | Rounded offsets and exclusion of a degree-four union of components through the four conjugate points |
| [Height](../proof.pdf), pp. 2–7 and [algebra](../check.py) | Geometry, saturated intersection, dimension calculation, local column norms and the bound for residual rational lines |
| [Stacks Project, Lemma 53.22.4](https://stacks.math.columbia.edu/tag/0E3D) | Surjectivity for a finite subscheme on a proper integral curve |
| [Schmidt's theorem in Evertse's notes](https://pub.math.leidenuniv.nl/~evertsejh/dio19-7.pdf), Theorem 7.1 | The strip-only obstruction, with integer vectors and the maximum norm |

The new finite sieve overlaps most of the inherited range. The known small scores are 21,246 at $(27,4)$ and 2,267,292 at $(86,7)$. The height proof and strip obstruction are independent of both census computations.

## Analytic and arithmetic checks

* The coordinates on page 3 are deviations divided by $t$. Page 5 uses the original deviations. The first choice gives a disc whose radius is proportional to $|D_0|/H$. The second gives integral Taylor columns in $1,\sqrt2,\sqrt3,\sqrt6$.
* If the chart Jacobian vanishes at the tie then derivative rows need not be independent, even at a smooth point. The contraction excludes that case before interpolation. Exact tests at order 86 include four singular intersections and a smooth point with ramified parameter. The first two singular quadrics split over quadratic extensions. The third has a repeated residual direction. The tests also construct regular sections with the same leading pairs and verify the two jet ranks over a split prime.
* For the triangular change, write $t^{-m}W=t^{\ell-m}(t^{-\ell}W)$ on the curve and apply $\delta$ successively. Derivatives hitting the coefficient of $\delta$ give lower derivative order on $t^{-\ell}W$. The last $q$ entries of every local column stay zero until Taylor subtraction.
* Recover omitted local columns from the global multiples of $g$ and the remaining local columns. This is a rank argument over the rationals. The integer determinant uses integral uneliminated rows. The Cauchy bound after subtraction applies to divided tails holomorphic through zero.
* The sieve uses floor division on signed GMP integers. The determinant of consecutive convergents starts at 1 and changes sign under each update. Reduction modulo $W$ supplies the exact carries for both translated origins. Signed 128-bit lattice sums have modulus below $2^{110}$ by the program's checks on $u,v$ and the matrix entries. Unsigned arithmetic gives the intended low bits even for negative coefficients. The residue scored modulo $2^{48}$ is twelve times the score difference.
* Review caught a discrepancy in the first description of the lower endpoint. The code tests the interval $[0,11]$ enlarged by $1/4096$. Pages 8–9 now explicitly include the possible negative error $2^{-58}$ in that margin. No code or result changed.
* The short diagnostic uses a smaller $W$ determined by its own upper block index. At all 87,489 retained points it recovers the integer coordinates from both convergents, checks the scaled errors, uses three exact integer square roots and recomputes the base of the score with unbounded integers. This supplements the rigorous interval argument for the full run.
* In the nine-coordinate argument, a fixed relation involving the first six entries yields an integer norm of size $O(H^4/K)$. If it forces a fixed ratio of $A,B$, the second product uses $T$ times the original offsets. Both applications restrict only the small coordinates and preserve independence on the large ones. The argument allows $A=0$ or $B=0$.

## Scope and dead ends

Simply adding derivatives without first dividing out the common power $t^{\ell-m}$ would give the wrong power of $K$. A uniform low-height relation on the entire rounding strip is ruled out by Theorem 3 for every fixed exponent below $1/9$. The broader pigeonhole estimate $O(K^{1/5})$ is consistent with that obstruction. The exact score, or another stronger property of genuine ties, is needed to reach $K^{1/32}$. No effective last order, external peer review, priority claim or formal proof is asserted.
