# Certified strict joint local minimizer for the balanced six-mark body

**Theorem.** For the six-mark limiting packing problem, there is a strictly locally minimizing lattice at the balanced weight shape \((0,0,0,1,1,1)\), jointly with respect to lattice deformations and the two shape parameters in \(0\le s\le t\le1\). It lies in the explicit box below on the contact continuation of the index-79 construction. The improved rigorous global upper bound is
\[
 C_6\le \frac{6059126881379604057335554825}{50625000000000000000000000000}
 =0.11968645691614033\ldots
\]
and is given by the rational center of the box, not by a claimed explicit expression for the strict local minimum. Neither a global optimality result nor an exact value of \(C_6\) is asserted.

## Setup and exact box

Use the compressed norm
\[
N_{s,t}(x)=\tfrac12(\|x\|_1+|(0,s,t,1)x|+|(1,1-s,1-t,0)x|).
\]
At \((s,t)=(0,1)\) this is \(N(x)=\max(|x_1|,|x_2|,|x_1+x_2|)+\max(|x_3|,|x_4|,|x_3+x_4|)\). Let \(\Lambda\subset\mathbb Z^4\) be the index-79 lattice \(x_1+24x_2+4x_3+17x_4\equiv0\pmod{79}\) from 4000/4002; use matrices \(A/T\) acting on this lattice, \(T=15{,}000{,}000\). The coefficient-matrix center is
\[
A_0=\begin{pmatrix}
2895503&288909&-463097&-434397\\
-288909&2606594&434397&-28700\\
-4424&-444533&2937195&-300753\\
444533&440109&300753&3237948
\end{pmatrix}.
\]
Write \(A(w)=A_0+\sum_{i=1}^3 w_iD_i\), \(|w_i|\le2\), with the integer directions in the checker. Each \(D_i\) has value 237 in its own one of the last three flattened matrix entries and zero in the other two; they are linearly independent. The checker enumerates the finite box \(N(x)\le6\) of original integer vectors, finds no nonzero lattice points except precisely 15 contact pairs at \(N(x)=5\), and checks that all 15 contact linear forms take the value \(T\) on \(A(w)x\) throughout the box. Each of the six physical absolute-value inputs at each contact has nonzero constant sign throughout, by a strict interval bound. All other lattice vectors have \(N(x)\ge7\). The twelve vertices of the balanced unit ball give the uniform induced norm bound \(\|A(w)-3{,}000{,}000I\|_N\le843885\), hence \(N(A(w)x)\ge 7(3{,}000{,}000-843885)> T\) outside the checked range. Thus the entire box is admissible at the balanced shape. The exact center determinant yields the advertised global upper bound, via the critical determinant limit in 3975.

## Exact existence and fixed-shape Hessian

Put \(P(w)=\det A(w)\), an integer polynomial of degree at most four; \(g=\nabla P\), \(H=\nabla^2P\). For a polynomial with integer coefficients, bound its departure from its constant term on the box by summing the absolute coefficients of nonconstant monomials times \(2^{\text{degree}}\). The checker uses this rule on the Hessian entries. It checks the three positive leading principal minors of \(H(0)\), and, for \(J=H(0)^{-1}\), checks
\[
 \sup_{w\in[-2,2]^3}\|I-JH(w)\|_\infty<1/8,\qquad \|Jg(0)\|_\infty<1/4.
\]
These two comparisons use an integer adjugate and the positive determinant to clear denominators. Consequently \(w\mapsto w-Jg(w)\) carries the closed box to its interior and contracts; it has a unique fixed point \(w_*\) there. The Hessian is nonsingular throughout the box by the contraction bound and positive definite throughout by continuity from the center. The 15 balanced contact rows have span of rank exactly 13: the checker finds 13 independent rows and their common nullspace contains the three independent \(D_i\). Thus the Hessian of the full determinant with respect to matrix entries is strictly positive on the nonzero contact-null directions at \(A_*=A(w_*)\). Its gradient annihilates that nullspace at the stationary point.

## Strict joint minimum, including both inward shape directions

Let \(F_j\) denote each of the 15 contact rows \(H\mapsto f_jHx_j\) in the full sixteen-entry matrix chart with the current signs, and let \(\beta_j\) be the coefficient of \((0,s,t,1)\) in its linear support form. At the stationary point \(\nabla_A\det(A_*)\) is in the row span of the \(F_j\). The checker explicitly solves the 13-row representation, with the last two coefficients prescribed as a positive rational fraction of the determinant. In detail it represents \(25T\) times the determinant gradient as \(\sum_j L_jF_j\), fixes \(L_{14}=L_{15}=4\det(A_*)\) (one-based indexing), and clears a single positive denominator after exact Gaussian elimination on 13 pivot columns. Because the gradient is in the full row span, satisfying the pivot-column equations gives the equality everywhere. The polynomial bound above independently checks \(L_j>0\) for all \(j\) at \(w_*\), and also
\[
 -\sum_j L_j\beta_j(A_*x_j)_2>0,\qquad
 \sum_j L_j\beta_j(A_*x_j)_3>0.
\]
In these polynomial checks the dependent coefficients are defined by the pivot-column equations for all \(w\); only the value at the stationary point is asserted to give the full gradient identity. In log-determinant normalization, the checker even bounds the multipliers below by .15 and each shape cost by .30. The two signs are exactly the objective costs for the inward movements \(ds\ge0\), \(-dt\ge0\).

For completeness take a small nonzero joint deformation \((H,u,v)\) from \((A_*,0,1)\), with \(s=u\ge0,\ t=1-v\le1\), which preserves admissibility. The signs of each contact are smooth locally, so the contact inequalities give
\[
 F_j(H)+\beta_j\big[u(A_*x_j)_2-v(A_*x_j)_3\big]
 \ge -O((u+v)\|H\|).
\]
Their positive multiplier sum shows the linear determinant term is at least \(\gamma(u+v)-O((u+v)\|H\|)\) for some \(\gamma>0\). Suppose a sequence of such deformations has nonincreasing determinant. Normalize its deformation vectors by their total Euclidean size and pass to a subsequence with unit limiting direction. The linear term must be nonpositive in the limit; the displayed estimate then forces normalized shape direction zero. The normalized contact inequalities reduce to \(F_j(H_{\rm lim})\ge0\); since all multipliers are positive, they all vanish. Thus the nonzero limiting matrix direction is in the common kernel. Strict Hessian positivity there gives a positive quadratic determinant term for the entire tail of the sequence, while the unnormalized linear term is already nonnegative for sufficiently small deformations (the \(\gamma\)-term absorbs the cross term). Since the shape direction tends to zero, the limiting normalized matrix direction is nonzero. The quadratic term dominates the cubic remainder, a contradiction. This proves strict local minimality for every sufficiently small admissible joint perturbation, not merely along the three chosen parameters.

**Context.** [4002](https://github.com/blakestone-x/math/blob/070c78be26b4a86844a56627e9288d829a91197a/Additive-Sumsets/six-mark-contact-shear-balanced-upper-bound-4002/theorem.md) gave the previously best rational witness and [4015](../six-mark-joint-contact-stationarity-4015/theorem.md) proved that witness not even locally minimizing. The new certificate exhibits an actual stationary successor, validates the strict constrained Hessian and both transverse shape costs, and verifies admissibility without any optimization or floating point at reproduction time. Fixed-shape eutaxy terminology and extremal context: Swinnerton-Dyer, *Extremal lattices of convex bodies*. No priority or external review claim. Run `node check.cjs`. Independent internal audit checked the contact constraints, both strict shape costs, and the interval stationary proof; it separately verified the global-witness scaling using exact Bareiss elimination. Since the operator perturbation is smaller than 3,000,000, a straight-line homotopy from 3,000,000I stays nonsingular and fixes the positive determinant orientation.