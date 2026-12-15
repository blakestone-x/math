# Verification, sources and limits

14 December 2026 · Author's audit of the [proof](proof.pdf)

## Dependencies

The baseline is [ffe541bd](https://github.com/blakestone-x/math/tree/ffe541bdd8bc545708548d2dbe313da836492493/Tree-transmission/ties). The PDF pins the project references to this snapshot.

| Source | Use |
|---|---|
| [Rational lines](../../proof.pdf), pp. 1–2, 5, 10–13 | Cutoffs, localization, exact score and prior census. Doubling its $F=9D$ in half-sized variables gives the integer $F=18D$ used here. |
| [Score gaps](../../../proof.pdf), pp. 3–4 | At each of the four simple points at infinity the quadric section has a unique local curve. The union of the components meeting these points has degree at least five. The assertion is needed only at score zero. |
| [Quadratic spectrum](../proof.pdf), pp. 2–4 | Nonnegative rational weight with weight zero only for constants, and finiteness on every fixed rational algebraic surface in the strip. |
| W. M. Schmidt, [Norm form equations](https://doi.org/10.2307/1970824), Annals of Mathematics 96 (1972), 526–551. See [Evertse, Theorem 7.1](https://pub.math.leidenuniv.nl/~evertsejh/dio19-7.pdf) | For a fixed set of independent algebraic linear forms, a product bounded by a negative power of the sup norm on integer vectors forces a finite union of proper rational subspaces. |
| [Zhao, MIT 18.225, Theorem 7.9.4, p. 257](https://ocw.mit.edu/courses/18-225-graph-theory-and-additive-combinatorics-fall-2023/mit18_225_f23_lec22-25.pdf) | Minkowski's second theorem, upper product inequality in the real span. |

## Checks of the effective claims

* The determinant of two projected $(a,b)$ rows may be zero. Then an integral linear combination of height at most twice the product eliminates both quadratic terms. For nonzero determinant we reduce the cubic, then the residual quadratic, paying a second power of the height product. The last relation is linear. Its identical vanishing would put the complete intersection on the cubic, which is where the degree-five input enters.
* Leading proportionality alone does **not** exclude two rows. With one common offset, $(a,b)$ determines the three linear coefficients over the rationals, and evaluation determines the constant. This only bounds the dimension by two. For three rows it suffices to pair each of rows 2 and 3 with row 1. The small conjugate costs $2^{21}$, the other three cost $2^{17}$ each. Their product against $2^{-80}$ is strictly below one.
* In [check.py](check.py), the first two degree-one slots in the truncated series are assigned to $K,N$ in that order. Their formal exponent labels can be swapped without changing convolution. The constant term of the score must be zero before the substitution for $J$ is valid. The seven shifts are selected and asserted explicitly in the code. The exact score and the local substitution are written separately.
* The leading evaluation in the modular computation substitutes $U=(4P-\tau)/3+u/K$. This uses $u=-M/3$ in the manuscript's convention. The leading score has coefficient $-18$ on $u$ and vanishes after solving for it. The characteristic-zero expansions also use the manuscript convention directly. The code checks both sign choices implicit in this change of variable by two independent substitutions. Only one embedding into the residue field is needed to certify a nonzero minor or resultant.
* The 861 pivots are taken in the product block after quotienting out the local columns modulo 1009. Integer lifting uses full maximal minors of the original matrix. This avoids dividing an integer point by the derivative of the cubic or assuming that derivative is a unit at primes dividing $g$. In the lift, the local columns are full multiples of the cubic. Only their low-degree truncations enter the matrix.
* A vanishing low-order Taylor series is insufficient on its own because the resulting polynomial could vanish at the point. The two degree-36 profiles have coprime reductions. After coefficient clearing, the integer norm of their resultant gives a lower bound in the actual real embedding. The error budget uses $47\,000\,000+163\,000<50\,000\,000$ bits. The common divisor bound applies to the exact denominator and supplies no estimate for approximation at nearby denominators.
* The transcript records all 88 constants, the degree and rank checks and seven nonzero resultant residues. The [prior large census](../../sieve.txt) was not rerun.

## Checks of the ineffective claim

Using only the full lattice determinant would give an average exponent $3/19$. The top-part norm instead confines sufficiently short rows to a rank-fifteen kernel. A single moving equation in that space would yield only a weight-one saving. The proof uses the full module of equations, whose weight is controlled by primitive maximal minors. The slot ideals need not be principal. Their gcds suffice because the codimensions after gcd removal are only $O(d)$, and each omitted term costs at most $d$.

The minimal moving subspace is chosen over a rational function field. Every fixed denominator or nonzero minor can be excluded on a finite set by the earlier strip theorem. At each use of Schmidt, the auxiliary degree is fixed before passing to the integer sequence. The sixteen evaluation coordinates span the dual over constant scalars, making the alternating contraction nonzero. The generic pencil and that nonvanishing impose two nonempty open conditions on the same seven-point parameter space. In the final diagonal identity one polynomial has degree four while the last free evaluation has degree at most three.

No arithmetic threshold comes from the moving-subspace argument. No external peer review, formal verification or priority determination is claimed. The sharpest next question is effective exclusion of the fixed score cubics on the strip, even without a general effective ordinary cubic spectrum.
