# Audit notes for the absolute count

13 December 2026 · Author's checklist

## Inputs and evidence

The source versions used for this proposal are recorded at [checkpoint 13](https://github.com/blakestone-x/math/commit/97c8efba96a2247068b15a1b537d81b2d704d4e2).

| Input | Location | Role here |
|---|---|---|
| Exact score and strip | [Original comparison](../../../../proof.pdf), pp. 2–6 | Score polynomial for all comparisons and explicit order interval |
| Corrected score and census | [Arithmetic proof](../../../proof.pdf), eq. (2) and Prop. 3 | Remainder polynomial and the two orders through $2^{32768}$ |
| Explicit rounding, height and separated-size bounds | [Effective proof](../../proof.pdf), pp. 2, 7–8 | Uniform range of shifts and number of separated intervals for **one** triple |
| Surface geometry and window reduction | [Window proof](../proof.pdf), pp. 2, 4, 9, [check](../check.py) and [independent review](../independent-review.md) | Rational lines of the 88 surfaces, and collinearity for a cluster exceeding twelve |
| Quantitative theorem | Evertse and Ferretti, [*A further improvement of the Quantitative Subspace Theorem*](https://annals.math.princeton.edu/wp-content/uploads/annals-v177-n2-p04-p.pdf), Thm. 3.3, pp. 523–525 | Global number of height intervals outside one subspace, as applied in the effective proof |

The local proof uses no Subspace Theorem. The global argument uses the numerical interval count and the earlier explicit height bound on quadrics. The individual intervals are unknown. The qualitative finiteness result using Schmidt's theorem plays no role in obtaining the new count. The separate finite census is used only for the two small-order pairs.

## Checkpoints for a hostile replay

1. **Normalization.** The coordinate $P$ is twice the arithmetic proof's rounded $p$ error. The residual $L$ is $3/2$ times the old residual and $\theta=3\beta$. Thus $3D=KC+R$ and $G=54\cdot3D$. The script substitutes the formula before correction and compares the full polynomial. It checks all 88 triples. The lower bound $8<-KL$ uses $Q>20$ from completing squares and $|C|<2^{12}/K$.
2. **A genuine extra rational root.** The two auxiliary cubics have $y$-leading coefficients $-2997$ and $351$. Their resultant has one simple rational root $856244/1698929$. At this root the two cubics really share $y=-34670942/5096787$. The argument must exclude that slope explicitly. It is greater than $1/2$, separated from $\zeta\in(0.46,0.47)$ by more than $0.03$. The remaining quartic has four distinct conjugate roots. When bounding the cubics, vary the second variable **first** from the target, so its vanishing derivative applies.
3. **Normalization of the interval.** Use the actual extreme separation $qZ$ and start at the least tie, even if either endpoint is absent among the twelve independent rows. In $x=t/Z$, the large coefficients of $K$ only occur alongside $L$ in $C$. The two endpoint evaluations give $\|L\|_1\le180/X$. This bounds $\|C\|_1$ by $2^{12}\lambda$ while its values are below $2^{12}/X$.
4. **Singular or reducible sections.** A rational line of a tie surface always has projected slope $-1$ in $(K,V)$. The plane at infinity of the surface has no line by smoothness of its plane cubic. The three exceptional surfaces with a rational line therefore cause no exception. An irreducible cubic over the rationals that splits geometrically consists of three distinct conjugate lines in characteristic zero, and all rational points must lie on all three. Any remaining singularity, including a cusp or node, is harmless. Bézout only needs thirteen distinct points and geometric irreducibility. The coefficient calculations use neither a discriminant nor division by a derivative of the cubic.
5. **Two determinants.** In the coefficient basis the exponent of $\kappa$ is $3+2+2=7$. Division by $C$ in $P$ first removes powers $4,3,2$ and a second division of the quotient removes its quadratic term. The three coordinates left at $C,xC,PC$ are controlled even when the coefficient of $x^2$ in $C$ vanishes. The three extractions on $G,xG,PG$ have determinant $-1000/Z$. The substitution into all fifteen monomials has determinant $Z^{-20}$. This leaves the net factor $Z^{-19}$ in the evaluation bound. The leading $J^3$ coefficient $-10$ is independent of the slope, intercept and triple.
6. **Across all scales.** In the two-sided strip, $-KL$ is quadratic in $K$ with zero constant term on a line. The positivity and ratio argument takes at most two intervals of multiplicative width 15, covered since $X^{1/4096}\ge16$. The original collinearity theorem is used only on its narrower window with exponent $1+1/8192$.
7. **Global sum.** The separated-size proof's estimate *before* summing over triples is $10^8 2^{20}10^{14}(5/2)^2\log(300)+18<3.75\cdot10^{29}$. The script certifies $\log(300)<5.71$ with a positive partial sum for the exponential. Count 12 per window and multiply by 88 once. No recursive counting or knowledge of the first uncovered size is needed for this bound.

## Dead end and next question

If the three monomials involving the corrected quadratic in the twelve-column determinant are estimated by coefficient sizes alone, the gain of $X^{-4}$ disappears. The resulting power $3/19$ cannot contradict the upper spread exponent. Using the actual corrected values is essential here.

The argument requires a collection of points to establish the rank of evaluations. A single distant tie still gives no small-height relation. The strongest remaining question is to locate the last tie, or exclude individual orders beyond the existing census without requiring a cluster first.
