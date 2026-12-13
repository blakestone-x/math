# Audit notes for the sharp exponents

13 December 2026 · Author's checks and suggested independent tests

## Scope and source

[Shankar, equation (7.4)](https://arxiv.org/html/2608.30002v2#S7) specifies the three-letter lattice words avoiding the subsequence $321$. The adjacent descents of these words determine the coefficient index. The first four rows given in the paper agree with [the direct recursion](model.txt). [Conjecture 9.3](https://arxiv.org/html/2608.30002v2#S9.SS2) concerns ordinary coefficient log-concavity. The sharp exponent questions arose in this project.

The [proof](proof.pdf) uses the [earlier ordinary argument](../complete/proof.pdf) for support, the cut representation, polynomiality, row generation and the Bernoulli factorization. It rederives the key identities from the [exponent-one argument](../normalized/proof.pdf). The proof neither assumes that raising a known normalization preserves log-concavity nor relies on the old integral check.

## Checks to prioritize

1. **Bases and omitted comparisons.** At $k=3$, $D=3$, $j=2$ the actual binomials are $3,3,1$. Thus the square ratio is $3$. Along the odd penultimate column $B_j=2(j+1)/j$ instead. At the limiting exponent, compare $R_j^2$ with $(9245/3288)^2(B_j/2)^3$. Every omitted position refers to an inequality, with neighboring entries still present. The [finite checker](finite.py) computes the three binomials and independently tests the cleared polynomial on the odd edge. The [direct recursion](model.py) uses an exact rational log enclosure only for the displayed decimal values.
2. **Upper offsets.** For $r=3k-2j-2$ the identities are $2L=r+2$ and $D-j=\lfloor r/2\rfloor$. The left neighbor raises $r$ by two and uses interpolation index $i-1$. The right neighbor lowers $r$ by two and uses $i+1$. The leading coefficient in $k$ divides a top forward difference by $2^r r!$. The nominal degree-15 term of $\Delta_*$ vanishes. The checker tests this cancellation exactly. A fresh audit could interpolate the columns from the last available values and compare at large nonconsecutive points.
3. **Thinning on page 7.** The count $A'$ must be independent of $A$ and jointly sampled with $C$. Conditional on $C$, the removed count $H$ is hypergeometric with $C$ draws, not $t$ draws. Its conditional mean is $\theta C$ and its covariance with $u_+$ is nonpositive. Use $\Pr(u>0)\le1/2$ before completing the square. The inner and outer positive parts in $S_*$ both matter. The conditional-mean bound for $v$ uses $V-x$ inside the second term, then $t-\mathbb EC=t(V-x)/V$.
4. **Restoring the weights.** The central tilt target is $1-0.76M$. The sample ratios still use the earlier $\rho$ and $\rho_0$. The central cost is $1.52$ before the two variable terms and the small-color cost begins at $3.54$. In the code the two population ratios $R,T$ are named U,D. Check that the second difference has multiplier $r_-$ and that the imbalance multiplies $F_t-F_{t+1}$.
5. **Continuum coverage.** The [checker](grid.cpp) subdivides into 4,320 parameter rectangles. On 3,600 it enlarges each of 1,250 integration intervals by half the maximal spacing on either side. On the other 720 it sums possible centers for each parity, half weight at zero. A negative bound is allowed only for $z\le1$ where the cut exists and the cell is fully inside $[0,5]$ on the positive side. Cells partially overlapping the right endpoint must use nonnegative bounds. In multiplying a negative sum by the spacing use its lower endpoint. The shared denominator is $250\cdot10^7$. The 4,622,686 boxes exclude the separate diagnostic.
6. **Surplus on page 13.** The lower neighbor contributes at least $0.94/A$ times $C_t$, the upper neighbor at least $(A-0.041)C_t$. The latter remains valid at $t=k$ with zero actual contribution. Before scaling, the cost is at most $0.11 B_t^*$. The scaled bound is $0.00088$ once, together with two tails of $10^{-6}$ each and a combined endpoint cost of $10^{-6}$. Double the signed half-integral before adding these terms.

## Failed shortcuts

* At $(2,1)$, $R_j=9$ and $B_j=4$. The polynomial relaxation $B_j(1+B_j)/2=10$ exceeds $R_j$ even though $B_j^{3/2}=8$ is smaller. Direct integer comparisons are essential where this relaxation loses too much.
* The [recorded diagnostic](grid.txt) replaces the new moment estimate by the previous one in parameter rectangle $(0,47)$. Its upper bound becomes $9633795/2500000000>0$. This is a failure to certify, not a counterexample to the inequality.
* The old scaled correction allowance of $0.012$ would exceed the certified margin of $0.003$. Keeping the forward neighbor as well as the backward one fixes this loss.
* The limit along odd rows gives a genuine obstruction to any uniform $3/2$ claim after deleting just the single equality, since $(9245/3288)^2<8$.

The numerical certificates prove their stated finite inequalities. The infinite conclusion also uses the combinatorial, analytic and polynomial arguments. Specialist review, formal verification and priority confirmation remain open.
