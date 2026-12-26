# Internal check of the selection rule and grid transition

26 December 2026. I inspected the fixed-layout selection argument, Section 8, and the refining-lattice supplement, including the continuum estimates they invoke. I found no counterexample or gap in these claims. This is a mathematical review and computational cross-check. It does not certify priority, formalize probability, or cover the other results in full.

## Weighted independent sets

The nonpeak rate bound really is at least one. An incident edge minimum assigned to the earlier endpoint contributes one minus the intervening gap, which is complemented by that endpoint's private width. A peak outside the shrinking set has a uniformly positive private rate. Consequently dropping the ordering constraints separately in each orientation bounds its mass at the claimed exponent. The strict positivity of all weights on the induced path makes each optimizer maximal. Forcing just those peaks excludes every unselected shrinking vertex, even across several disconnected components. Each selected peak can be integrated separately because no two are adjacent. The remaining coordinates have the uniform exponential majorants claimed in the paper, and the normalizing coefficient is finite and positive. One can set the maximum over no neighbors to zero for a one-car layout. The manuscript now specifies the zero wall times at first use.

For the five-car example the two regions of the displayed double integral give $2/5+4/5=6/5$. The two competitors have coefficients $36/25$ and $2/9$. Their ratio after normalization gives $162/187$ for the middle car. The submitted five-car program reproduced both sides of the transition and the equality case.

I also checked integer exponents by extracting the exact leading power and coefficient of each chronological order integral, without using a large finite scale. For $n=1,\ldots,6$ I used every gap exponent vector in $\{0,1,2\}^{n+1}$ and gaps $(1+(i\bmod 3))r^{-b_i}/5$ for $i=0,\ldots,n$. Keeping cases with at least one shrinking width left 4, 16, 60, 200, 644 and 2016 families respectively. For a pending set $U$ each reciprocal waiting factor is the inverse of the total private width in $U$ plus the shared weights internal to $U$, with that sum taken before inversion. I grouped the leading terms by restricted peaks. All powers, maximizing sets and unnormalized coefficients agreed with the theorem, using rational arithmetic to integrate the reduced complement independently over its order cones.

## Refining grids and the common criterion

The discrete count of a width $jh$ uses $j$ ordered decompositions since the private width has the extra $h$. Interior oriented endpoint rates are one, and the center with both incident minima assigned to it has rate $2-h$. The boundary factor includes the case of a contact at the nearest possible exterior distance, leaving the extra $h$ term in the bound. In both regimes $\log L=O(\log N+d)=o(t)$, using $N$ as in the supplement. In the diverging-$d$ regime, $L$ can be too large for simultaneous coupling on logarithmic buffers in $N$, but the costs being controlled there are weighted by $e^{-d}$. The actual late count uses domination conditional on the finite street, avoiding that issue. The same weight makes the local block variance vanish. The entropy replacement on the lower triangle integrates out censored neighbors and uses that its small relative deficit multiplies a bounded aggregate first moment. The upper triangle pair estimate uses four distinct fills, even in the case of a common earlier anchor. I do not see a mesh dependence missing from those bounds.

For finite nonzero limiting $\Xi$ and finite $ht\to\lambda$, $\log\min(t,1/h)\sim\log t$ and the conversion factor is $\lambda^2e^{-\lambda}/(1-e^{-\lambda})^2$, continuous at zero. At $ht\to\infty$ the supplement's parameter is asymptotically $\Xi$. Monotonicity extends the result to both endpoints. At the last-arrival scale $Lh^2 e^{-ht}/(1-e^{-ht})^2=z^2/(Lc_h^2)+zh/c_h$ exactly. The two bounds on $N$ suffice separately for the two terms.

## Fixed grid, thinning and dimers

A length-$1-h$ free gap kills precisely the shared edge. Forcing the two relevant proposals first inside a tile works for fixed $k$, and independent copies give exponential component tails. Truncation leaves finitely many component types whose spatial counts satisfy the stated law of large numbers. For minimal-width sites the conditional density relative to the original exponential decreases strictly on some interval when there is a positive incident edge. This holds away from the trivial one-car exact fit, irrelevant to the limit. Thus the terminal multiplier is strictly between zero and one. Pair bounds do not require conditional independence of adjacent cars. Condition on all times except the first member to gain a factor $q$, then apply domination again to the second. The single-flag marginal comparison plus the pair bounds gives the required total variation error per component. Large components cost at most their expected population times $2q$.

Under the uncorrected product law the absence factors have total log $v(m_h-c_hh)+o_{\mathsf P}(1)$, with the few flagged sites contributing negligibly to that log. The empirical mark convergence in total variation allows direct Poisson coupling of the flagged marks. The positive-part test is bounded, so very small marks do not cause a uniform-integrability problem. Distinct total rates and a shared empty configuration give the strict interior limit. Monotone censoring gives both extreme limits.

For dimers the string and its two exterior starts have position factor $2h^{m+2}=h^{m+1}$. Each exterior integral is $(2/e)\int_0^1xe^x\,dx=2/e$. The $2^m$ Jacobian and both internal endpoint factors are needed, including $x^2$ for a singleton. At a marked internal zero the two adjacent kernels supply the missing end factors of the two shorter strings. Direct integration gives $K e^x=e^x-x$ and $\|K\|_{HS}^2=1/2$. I reproduced the rational transfer calculation and its tail bound. The resulting dimensionless raw ratio is $1.52786138279865\ldots$. The next independent derivation also recovers the physical intensity $1-13e^{-2}/3$.

## Additional derivation for the raw intensity on every fixed mesh

A first-arrival recursion gives a closed quadrature for $m_h$ even when $k>2$. This also exposes the difference between raw and corrected mean counts as the grid refines. This derivation carries no separate priority claim.

In a street of $n$ lattice cells let $A_n$ be the probability the left edge is covered. Take $A_0=1$, interpreting the opposite wall as a touching neighbor. Let $B_n$ be the expected number of cars with no free space on either side, counting contact with a wall. For $0<n<k$, $A_n=0$, and $B_n=0$ for $0\le n<k$. Split at the first accepted car. Its two sides are independent conditional on the split. The two child streets retain exactly the correct wall contact convention, while the first car qualifies only when both adjacent sides touch it. For $n\ge k$ this gives

$$
(n-k+1)A_n=\sum_{j=0}^{n-k} A_j,\qquad
(n-k+1)B_n=\sum_{j=0}^{n-k}(2B_j+A_j A_{n-k-j}).
$$

Write $A,B$ for ordinary generating functions. Put

$$
P(z)=\sum_{i=1}^{k-1}z^i/i,\quad F(z)=(1-z)e^{P(z)},\quad
J(z)=\int_0^z e^{P(t)}dt,\quad U(z)=F(z)+z^{k-1}J(z).
$$

The recurrences give $[z^{1-k}(A-1)]'=A/(1-z)$ and $[z^{1-k}B]'=2B/(1-z)+A^2$. Since $F'/F=-z^{k-1}/(1-z)$, integrating with factors $F$ and $F^2$ yields

$$
 FA=U,\qquad B(z)=\frac{z^{k-1}}{F(z)^2}\int_0^z U(t)^2dt .
$$

The numerator after extracting $(1-z)^{-2}$ is entire for each fixed $k$. Subtracting the principal part at one thus gives $B_n=n e^{-2H_{k-1}}\int_0^1 U(t)^2dt+O_k(1)$. Since $L=n/k$ and the empirical mass is bounded, the fixed-grid result identifies

$$
 m_h=c_h h\int_0^1 U(t)^2dt .
$$

When $k=2$, $U(t)=e^t-t$. As a numerical check I ran the real-valued finite recurrences up to $n=9000$ and removed the constant boundary term by a two-size slope $k(B_{9000}-B_{4500})/4500$. At $k=2,3,5$ these slopes were $0.413547105974678$, $0.248111907403705$, $0.130834300416401$, respectively, matching independent numerical quadratures to the displayed precision.

There is a further consequence as $k\to\infty$. Since $F=\exp(-\sum_{i\ge k}z^i/i)$ on $[0,1)$,

$$
 0\le\int_0^1(1-F^2)dz\le 2\sum_{i\ge k}\frac1{i(i+1)}=2/k .
$$

Also $J(z)\le-\log(1-z)$, so the cross term in $\int U^2$ is at most $2H_k/k$. Finally $J(1-x/k)\sim\log k$ for every fixed $x>0$. For the lower bound integrate to $1-M/k$ with fixed $M>x$, using $F(t)\ge\exp(-e^{-M}/M)$ on that interval, and then let $M\to\infty$. For the upper bound use $-\log(1-z)$. Changing variable to $x=k(1-z)$, the integrand $z^{2k-2}(J(z)/\log k)^2$ is dominated by $C e^{-x}(1+|\log x|)^2$ for $k\ge2$, giving

$$
 \int_0^1 z^{2k-2}J(z)^2dz\sim\frac{\log^2 k}{2k},
 \qquad m_h-c_hh\sim\frac c2 h^2\log^2(1/h).
$$

The constant here concerns the raw excess of mean rates. It is twice the coefficient in the refining-grid TV exponent. The proof of the TV transition needs the statistical distinguishability argument, which this mean calculation alone does not supply.
