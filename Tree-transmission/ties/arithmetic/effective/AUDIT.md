# Author’s review checklist

13 December 2026 · Effective bounds for ties on quadrics

The first inequality of Theorem 1 uses the [earlier explicit strip](../../proof.pdf), the [score identity](../proof.pdf), projective Bézout, and the resultant check. The two numerical exclusions use the earlier finite census as well. Theorem 2 alone uses the quantitative Subspace Theorem.

## Critical proof steps

1. **Variables and signs.** The affine cubic uses $k,p,u$ while the polynomial height is in the doubled coordinates $K,J,N$. Substitute $n=2k^2+(h-5k-12u+16p)/3$ before comparing the cubic to nine times the score difference. The inversion of the shift has a plus sign before $h$. The $d=0$ parameter interval has 21 integers and the $d=1$ interval has 23.
2. **Projective curve.** The leading quadric has only the terms $A(p^2-2k^2)+B(u^2-3k^2)$ up to the doubling factor. The curve at infinity of the cubic is smooth. The four points are transverse by the inverse Jacobian, so counting degree on the reduced union through those points does not lose multiplicity there. For a residual irreducible conic, its plane cuts the cubic in the conic and a line. At the double residual direction, the tangent at $O$ meets the cubic at infinity three times at $O$.
3. **Paired lines.** The ordinary finite-slope resultant alone may vanish at a rational slope. Both signs of $v$ are needed. Test the gcd of its even and odd remainders after clearing powers of $4-3w$. The forbidden root $4/3$ is treated separately at $O$. The factor $w^3-2$ has no rational root. The infinite slope uses a different chart. A single line causes no difficulty.
4. **Analytic normalization.** The variables are $t=1/(3K)$ at the point and $\tau=t/M^2$. The integer $M$ is the product of two conjugate Jacobian denominators. Formal coefficients in $t^j$ require powers up to $\Delta^{2j-1}$ in the denominator. The same change to $\tau$ clears them at all four embeddings. For a direct bound on the contraction use $|\Delta|\le24H$ and $\rho=|\Delta|/(128H)$. The derivative norm is the maximum row sum.
5. **Cofactors.** Include all 24 basis columns before appending $R$ in descending order. The designated rows are independent. After the first dependence, any full-rank extension using those rows has kernel equal to the kernel of all 28 rows. In the exponent estimate the deleted column contributes its order with a plus sign.
6. **Nonvanishing.** If the polynomial vanishes on the formal branch, it contains its irreducible component. Galois conjugation then includes all the distinguished components. After division by the lowest power of $\tau$, the restriction at the fifth point contradicts independence. Otherwise order $q$ is identical at four conjugates, giving $4q\le36$. The bound on the tail after the leading coefficient uses $2^{669}B_*^{89}<K$. The separate upper bound uses $2^{168}B_*^{20}<K$.
7. **Separated sizes.** The projective point has a coordinate 1. Its height is the largest quadratic monomial, between $K^2$ and $4K^2$. The individual exponents in [Evertse–Ferretti, Theorem 3.3](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf) sum to $-10-2/5$. The one exceptional subspace is handled by separating odd and even positions of its own subsequence and using small determinants at the first dependence.

## What still fails

The old second product of four forms involved an algebraic shift depending on the unknown rational relation. Applying a norm estimate to one linear form with error $O(1/K)$ leaves three conjugates potentially of order $K$. The resulting norm upper bound grows like $K^2$. There is also no fixed norm equation here giving an immediate reduction to a finite set of units for a logarithm estimate.

The new argument gains nonvanishing from an extra point at infinity on a curve cut out by a supplied quadric. On the whole surface, the four conjugate points already impose more vanishing than the degree-three section at infinity permits. The last paragraph of page 7 makes this obstruction precise. An explicit count of exceptional intervals or subspaces still leaves their positions or heights unknown.
