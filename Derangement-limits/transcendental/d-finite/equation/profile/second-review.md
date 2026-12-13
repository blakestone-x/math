# Second review of the recurrence profile for five-cell derangements

13 December 2026 · Independent internal mathematical review

**Pass.** Assuming the rational system, independence of its eleven functions and cyclicity established in the preceding manuscript, the new argument proves all three stated frontiers. I found no gap in the unbounded-degree obstruction, the conversion between Euler and shift operators, the normal forms or the modular rank certificates. I verified the five imported code and data files against main at commit a8fc0d2beaa279e537f4b2d7a5397c5acebe0a6c.

| Output of the Euler operator of width at most $s$ | Necessary and sufficient, with $s\ge70$ | Least $m$ at width 70 |
|---|---|---:|
| Polynomial | $m\ge10$ and $(s-69)(m-9)>593$ | 603 |
| Polynomial of degree below $s$ | $m\ge10$ and $(s-69)(m-9)>594$ | 604 |
| Zero | $m\ge11$ and $(s-69)(m-10)>655$ | 666 |

## Index conventions and singularities

In $p_a(\theta)z^a y$ the Euler polynomial is evaluated at the **output** exponent. At exponent $n+s$ the contribution is $p_a(n+s)d_{n+s-a}$, including $n=0$. In the opposite order $z^a p_a(\theta)y$ it would be evaluated at $n+s-a$. Moving between the orders translates polynomials and preserves the allowed degree. The first coordinate has limit $-13/3$ at infinity. Its positive Euler derivatives have zero limit. Since independence forces every polynomial output to lie in that coordinate, its degree is at most $s$ and its top coefficient in left-polynomial notation is $(-13/3)[z^s]a_0(z)$. This proves both the automatic recurrence from index 1 and the single additional condition at index 0.

In the quotient by the image of $\nabla-t$ only scalar multiplication over $\mathbb C(t)$ is needed. For each polynomial term $z^k e_0$ one may divide by $k-t$ before passing to the quotient. Conversely polynomial kernel coordinates may be evaluated by applying successive $\nabla$ to their row coefficients. This kills the entire $(\nabla-t)$ contribution by telescoping, which justifies the zero-output statement for the raw minors. That last step would be unsafe for a general rational function of $t$.

The endpoint valuations follow by the diagonal changes stated in the paper. A forbidden extra pole would give a nonzero leading eigenvector for a constant matrix at a transcendental eigenvalue. At ordinary finite points a moving pole over the algebraic closure of $\mathbb C(t)$ is impossible too, since differentiation raises the pole order and the other terms cannot match it. At a fixed nonzero singularity, the only potential resonance at a positive integer is $-5/4$ in the period block. I independently converted the blocks to SymPy rational functions, factored their denominators and computed the residue characteristic polynomials modulo each irreducible denominator factor. For a squarefree factor at a nonzero pole this means multiplying the numerator by the inverse derivative of the whole common denominator modulo the factor. I obtained the listed eigenvalue set and at $-5/4$ the precise matrix

$$
\begin{pmatrix}
0&0&0&0\\
5/4&1&0&0\\
21/8&21/10&0&0\\
525/104&105/26&0&0
\end{pmatrix}.
$$

Its characteristic polynomial is $t^3(t-1)$ and its row space has the stated direction. The two pole-order rows of the source agree with my factorization. The allowed partial fractions therefore give $795+20+1=816$ generators.

## Independent rank certificate for all degrees

The supplied calculation at $t=123456789$ over $\mathbb F_{1000000007}$ gave the stated minor 572123474. As a separate test I discarded the coefficient stacking and denominator clearing, built the partial-fraction basis directly, and evaluated the resulting rational rows at the 101 points $z=2,\ldots,102$ using $t=271828$ over $\mathbb F_{998244353}$. The resulting $1111\times887$ matrix had rank 886 both before and after removing the final column. The minor from the supplied sparse export with that column removed gave 974338594 at the same new specialization. Nonvanishing of a specialized minor forces the generic lower bound. A single specialization giving full column rank on the prefix rules out span 69 at every degree, whereas a deficient specialization alone could never give the desired upper bound.

## Division and the finite tradeoffs

Projecting away the rational coordinate leaves rank ten. A dependence before the first ten projected rows would propagate under the connection and contradict this rank. The primitive order-ten relation therefore controls every operator of order at most ten. Primitivity first forces a polynomial multiplier. Coprimality of $zH$ with $D$ then forces divisibility by $D$. I reproduced the degrees $484,179,655,593,663$ for $B_{10},D,H,G,U_{10}$. Inverting $H$ modulo $G$ works for the output and for every coefficient, producing the order-eleven operator with leading degree 70.

The degree bounds on the ten bottom coefficients follow by looking at the projected basis after all divisions. This avoids incorrectly assuming that each intermediate division preserves the original width. A further relation with leading degree $b<70$ at order $h\ge11$ would reduce the asymptotic dimension growth in the order cutoff from at least 70 to at most $b$, an impossibility. The same reasoning for actual zero output uses the full eleven-dimensional basis and the primitive order-eleven operator of leading degree 725. In both cases the high-order portion of the normal form is stable under $\theta$ because its coefficient degrees are below 70.

There are $k(d-1)$ records in $593-k$ coordinates in the eventual problem. Vanishing records leave no unrecorded large lower coefficients by the same basis growth argument. For all indices the extra entry is necessary because the inputs have no zeroth-order part and one subtracts their reduced remainders. For zero output the analogous count is $k(e-1)$ records in $655-k$ coordinates. The order-twelve operator works because $V_*y=z^8K$ and $R=LK+TH$. In the two modular inversions the leading coefficients of the moduli survive reduction and the inverse elements stay units. These conditions justify computing the rank tests over the chosen field. The order-ten boundary at width 663 is especially important. Its output has degree 663, so it is excluded at all indices but immediately works at width 664.

I repeated the finite tests over $\mathbb F_{998244353}$ using the exact $U,C,H,J,G$ from the operator generator. I built the modular operators again, then reduced the original monomials $z^aY_j$ directly by iterating $\theta-a$ in place of the manuscript's $\theta$ on each fixed-$a$ family. I transposed the matrices, placing the extra all-index coordinate last. This independent basis gave all 46 eventual ranks, all 15 all-index determinants and all 49 zero-output ranks. The following nonzero determinants at the three critical width-70 exclusions refer to this second ordering and prime.

| Requirement | Excluded degree | Matrix size | Determinant |
|---|---:|---:|---:|
| Eventual | 602 | 592 | 226077210 |
| All indices | 603 | 593 | 924503609 |
| Zero output | 665 | 654 | 111476711 |

## Recurrence generator and independent tests

The four supplied programs reproduced their stored transcripts byte for byte using python-flint 0.9.0. The generated matrix had 495,806 bytes and SHA-256 69e32f24fc121b9ae1f0062da25818d9ad847a9a3f1b3da7b79fd4140ff8e192. The generic full-array dependence follows from the dimension upper bound. Since the first 886 columns stay independent on restriction to the pivot rows, the null direction is unchanged by restriction. The column offset 816 is even, so the displayed signs are correct. Removing a common polynomial gcd preserves an eventual relation. The primitive direction must have maximum degree 603 by the proved threshold and uniqueness over the fraction field.

The supplied exact rational solves gave zero residuals against the moment expansion at indices 74, 100, 512 and 1024. For a separate comparison I used the previous order-eleven operator with SHA-256 baae462762d4e6b62da9d784b9bcf06ca7a8521f6937f8e87d971925fb6abb14 and nine census seeds to regenerate the sequence through 1536 modulo 998244353. I checked agreement with the remaining census entries through 50, then solved directly from the sparse pencil export at 74, 100, 317, 512, 1024 and 1536. All six residuals vanished with nonzero newest-term coefficients. The supplied evaluator correctly reported a singular pivot at 71. These point tests support the implementation. They cannot decide where the primitive coefficient vanishes or guarantee a seed count.

This is an internal review of the profile and addendum, conditional on the earlier system. I did not rederive the original combinatorial integral or claim formal verification.
