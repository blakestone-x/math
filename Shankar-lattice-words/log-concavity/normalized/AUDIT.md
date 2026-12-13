# Audit handoff for the normalized descent inequality

13 December 2026 · Author's checks and requests for independent review

## Scope and inputs

Read [the manuscript](proof.pdf) with the [preceding proof](../complete/proof.pdf), pages 2–4 for the exact representation and pages 12–13 for polynomiality and integer row generation. The full argument needs the actual cut weights and the telescoping correction. The entire earlier interval calculation and its use of matroid curvature are unnecessary here.

The source is [Shankar, Section 9](https://arxiv.org/abs/2608.30002) in the numbering of Conjecture 9.3. The descent variable refers to the three-row lattice words themselves. There is no relabeling of the alphabet or sum over underlying permutations. Only ordinary coefficient log-concavity is asked there. The additional binomial factor is the project’s strengthening.

## Checks to prioritize

1. **Indexing.** Start with $j$ descents and $\epsilon=0,1/2$ for even, odd $k$. Then $D-j+1=L-\epsilon$, $t=j+1$, $n=j$ and $2L=r+2$. For the lower columns the degree of the cleared difference increases by one because $D$ depends on $k$. For upper columns it increases by one because $j$ varies. In both cases use steps of two. The last upper interpolation value is $k=586$ at $r=194$.
2. **Swap identity.** Accumulate the four signed changes of $u_+v_+$ at a fixed pair of observed triples. When both coordinates increase, zeros in the old differences contribute. When both decrease, both old differences must be strictly positive. Omitting either boundary term fails. The pointwise signed sum is generally nonzero. Only the expectation of each separate swap vanishes.
3. **Second moments.** The two cross products use different color pairs. Check both variances and their two negative covariances. The two means of the sums are opposite. The [diagnostic](model.py) verifies the resulting sum of squares before taking a one-sided bound.
4. **Restoring the weights.** On page 6 the coefficient multiplying the second difference is the *backward* tilted ratio $r_-$. The imbalance $r_--r_+$ multiplies $F_t-F_{t+1}$. The tilt $\rho=t(t+1)/(L(L+1))$ used for the neighbors differs from $\rho_0=(t^2-1)/L^2$ used for the common scale. In particular $B_n^*/(\rho B_t^*)$ contains $(t-1)/(t+1)$ on page 10.
5. **Continuum certificate.** The [grid](grid.cpp) uses 60 by 24 parameter rectangles and 1,250 subintervals, or 1,800,000 boxes. In code, U and D denote the scaled R and T, C denotes the factor $(L+1)/L$, loss denotes $\lambda$ and V, H, J are the three moment bounds. Subtraction is truncated at zero. The branch with small $Y$ uses size $n$ and all other central cells use size $t$. The mesh encloses possible *cell centers* by enlarging each subinterval. A certified negative value must correspond to a supported cut, so the program requires $z\le1$ there. Check the lower exponential for negative values and upper exponential for positive ones.
6. **Full sum.** For $p\le2/3$ the worst upper bound for the integral over $[0,5]$ is $-20526453/2500000000$, as recorded for the first 40 strips. For the entire parameter range it is $-12261377/2500000000$. Only the first range can incur a positive surplus cost. Double the half-integral before adding two tails, the two endpoints together, and the single surplus correction. The manuscript uses relaxed bounds $-0.007$ and $-0.004$.
7. **Row arithmetic.** [The finite checker](finite.py) checks two hashes, the overlap of the rows, exact comparisons with the three binomials and all redundant column values before testing Newton coefficients. An independent audit could interpolate from the last available values of each column and recompute the cleared differences by evaluating in the binomial basis.

## Failed shortcuts

The ordinary cut curvature alone supplies roughly one unit of the desired curvature. Charging the variation between cuts against that margin leaves too little to pay the full binomial factor. Preserving both sample operations avoids this loss. Another shortcut would make the boundary contribution nonpositive by treating the two omitted-sample sizes as equal. They differ by $2d$, and the boundary statistic in [the small test](model.txt) is positive on 4,958 observed states and negative on 51,825. Finally, the stronger real-rootedness route already fails at multiplicity 11, as reported in Shankar's paper.

The finite replay is intended to expose algebra, precision and indexing mistakes. It does not replace the mathematical arguments or provide formal proof-assistant verification.
