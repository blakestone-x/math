# Independent review of adjacent marks on twelve-cycles

**PASS · 13 December 2026 · Internal adversarial review**

I found no blocking error in the [manuscript](../Erdos-614-fifteen-vertices/adjacent/proof.tex), [certificate](../Erdos-614-fifteen-vertices/adjacent/check.py) or [summary](../Erdos-614-fifteen-vertices/adjacent/README.md). The multiplier $189/100$ affects the negative $n^{14/15}$ term. The lower bound with multiplier $567/50$ tends to zero. Neither conclusion changes the limsup linear interval $[2/5,11/20]$.

I checked the hypotheses and uses of the earlier [girth reduction and split estimates](../Erdos-614-fifteen-vertices/linear-error/proof.tex), [prefix incidence and excess bounds](../Erdos-614-fifteen-vertices/clipped-scores/proof.tex), [endpoint estimates](../Erdos-614-fifteen-vertices/twelve-cycles/proof.tex) and [pressure argument](../Erdos-614-fifteen-vertices/pressure/proof.tex). The present proof uses those results, including trim uniqueness and the original-label restrictions. This review does not independently reprove that sequence of results.

## Exact replay and independent score computation

I ran **python3 -B check.py** with assertions enabled and compared its output byte for byte with [verification.txt](../Erdos-614-fifteen-vertices/adjacent/verification.txt). The transcript matched, including all 531,441 words, 24,192 rooted directed cage cycles and six mark selections.

I independently recomputed all $381\times257=97\,917$ mesh values with rational arithmetic. I represented $a=j/100$, $x_k=ak/512$, both cuts and both weights as fractions, used $\lfloor\sqrt{\lfloor10^{20}x\rfloor}\rfloor/10^{10}$ in the positive terms, and took the minimum of the two affine intercepts before comparing with the score. I used the exact average of the 256 endpoint-pair means. The minimum margin and the margin left after interpolation were respectively

$$
\frac{25183156866149}{247726080000000000}
\quad\text{at }j=200,\qquad
\frac{18990004866149}{247726080000000000}>0 .
$$

The square roots appear with nonnegative coefficients, including in the cap intercepts, so the rounding is safe. In the half-interval the cap is below the score at each possible upward kink. At equality its slope lies between the one-sided derivatives of the minimum in the required order. The same argument applies in $a$ at a moving penalty kink for fixed $p=x/a$. With one argument fixed at $1/\lambda$, the positive terms of the score are concave in the other argument. The penalty kinks of that line lie at $1.60,1.80,2.00$, and the slope changes at $2.12,2.68$. All lie on the mesh. The added bilinear term has second derivative at most $9/8$, while the uncut score along a ray has second derivative at most $3W_0/(8\sqrt a)$. Subtracting $a^2$ therefore suffices and a hundredth interval costs at most $1/40000$. I also checked the two outer integrals and that their differences from $a-\rho$ are minimized at the adjoining endpoints.

## The edge multiplier

For either threshold the squared weights on a left prefix sum to at most $\sum Y\le t^2$. Counting ordered pairs on the restricted right side and then using Cauchy–Schwarz yields the stated charge. A chart's total incoming and outgoing counts agree, so exceptional starts cost $O(B/t^2)$ after scaling. Reversal permits the symmetrization.

The tournament minimization uses the fact that reversing an edge from larger to smaller indegree increases the spread, including an edge between equal scores. For partial charts the bounded-range completion cost is at most $W_1 f/t+W_0a\sqrt{mf/t}$. For the large range, a set of $k$ vertices of outdegree below $\lambda^2t$ has $\binom{k}{2}-f\le k\lambda^2t$. The indegree version is identical. The slack $(W_1/2-1)100>W_0+5W_1$ covers the displayed linear errors uniformly in this range.

Summing the resulting local estimates gives $\sum m^2\le \rho tS+tF+O(S+B/t)$. Using $E\le\sum m^2/2$ and the bound on $F$ gives the claimed coefficient of $C_1$. In the excess inequality the $S$ coefficient is $3\rho t/8+O(1)$, and the $C_1$ coefficient is at most $3t/4+O(1)$, covered by five times the former. Solving with $\Delta=3B/4-\mathcal L+O(B/d)$ yields

$$
2\mathcal L\le \left(\frac32-\frac4{\rho t}\right)B+O(B/t^2),
\qquad \frac4\rho=\frac{189}{100}.
$$

The division by the factor of order $t$ is essential. The walk estimate then bounds $d-D$ by $11/10-(189/500)D^{-1/3}+O(D^{-2/3})$ for $D=(n/2)^{1/5}$. Multiplication by $n/2$ gives the stated negative coefficient and error $O(n^{13/15})$. The survival threshold based on the original order implies the minimum-degree hypothesis for the surviving order. The girth cost $O(n^{4/5})$ fits the remainder, and the positive linear term minus the sublinear correction increases on the nonnegative integers. This also handles small surviving orders.

## Spectral and spacing audit

- For a random edge of the branch-support graph, the expected uncovered neighborhood complement is $O(N/d)$ by Cauchy–Schwarz and the triangle bound. The expected total internal edges of the two neighborhoods are at most $3NT/e$ for $T$ triangles and $e$ edges. Choosing one edge good for their normalized sum gives the claimed $O(N^2/d)$ edit bound, including missing cross pairs. This is sharper than the earlier single-neighborhood bound.
- Since $N\asymp d^5$, the Frobenius error to a complete bipartite matrix is $O(d^{9/2})$. Immediate reversals cost operator norm $O(d^4)$ by symmetry and the row-sum bound, while the five-path excess costs $O(\sqrt B)=O(d^{9/2})$. The two nonzero singular values of the bipartite matrix are both $\asymp d^5$. Singular-value perturbation therefore leaves exactly two exceptional eigenvalues of $A$ of magnitude $\asymp d$ and all others $O(d^{9/10})$.
- For $v=\mathbf1_U$ the exceptional projection has squared norm $O(N|U|^2/d^{10}+|U|/d)=O(|U|/u)$. The remaining eigenspaces contribute $O(d^{9/5}|U|)$ to $\|Av\|^2$, absorbed because $u\le d^{1/5}$. This step needs both the size hypothesis on $U$ and the stated upper bound on $u$.
- Extending the mark once gives $AP-I\le R+L\mathsf P_3$, where $I$ denotes its support. Applying the small-set bound to columns of $I$ now saves $1/u$. The residual contribution is $O(nd^6)$ after squaring, using $A\mathsf P_3\le\mathsf P_4+L\mathsf P_2$. The identity for $\|APA\|_{\rm F}^2$ follows by cyclic trace. Splitting the trace at the two given factors works also for gap six. Division by $nd^7$ gives $O(h/(Bu)+d^{-1})$.
- The seven-path frequency bound uses the total nonnegative excess pairing to control positive deviations and the total cycle count to control deficits. Extending shorter prefixes costs $O(nd^{k+1/2})$ per length-$k$ step by the variance estimate. These are absolute errors uniform over the selected families. For order $+,-$ at gaps two and three, reversing the underlying path of the second mark costs at most $O(d^2/u)$ and $O(d^3/u)$ extensions respectively before completing the seven-step window. This uses reversal closure. Outside the exceptional event only adjacent $+,-$ pairs survive.

## The failure multiplier and quantifiers

In the nontrivial case $\eta\le12/t$, the old first-arc estimate gives $S+F=O(B/t)$. Keeping the unsquared completion terms costs $O(B/t^{3/2})$ after summation. The smaller charts cost $O(St^{-1/3})$. The remaining chart count is $O(B/t^{5/3})$, so removing low indegrees and low outdegrees costs $O(B/t^{4/3})$, including the Cauchy–Schwarz contribution involving $F$. The threshold $u=t^{1/3}$ is in the spectral range for large $d$.

Given an interior $T$, the two outside neighbor lists each have size $k(T)$ by trim uniqueness and reversal. Arbitrary cross choices stay simple by girth, giving exactly $k(T)^2$ compatible windows. Counting marks minus adjacent pairs gives $24h/B-12\sum k(T)^2/(dB)$ up to the stated absolute error. The bound on $\sum k(T)^2$ uses $k(T)\le D_a$ and $\sum|D_a-d|=O(n\sqrt d)$. Its excess contributes $O(d^{-1/2})$. Thus

$$
\eta\ge12h/B-O(t^{-4/3})
\ge\frac{24}{\rho t}-O(t^{-4/3})
=\frac{567}{50}d^{-1/3}-O(d^{-4/9}).
$$

The case $\eta>12/t$ is immediate since $567/50<12$. The conditional refinement explicitly uses the larger cutoff $24/t$. Its hypothesis concerns the actual selected family. The formal color construction has $r\to\infty$ even at $\theta=0$, where $\alpha=d^{-1/6}$, and $\alpha/(8r)\sim d^{-1/3}$. Its girth excludes ten-cycles, so it tests only the spacing argument. It gives no obstruction specific to genuinely heavy pairs. The exact cage checks are illustrative. Only the continuous score certificate uses a finite computation in the proof.

No correction is requested. This is an internal mathematical review, with no external peer review, formal verification or priority determination.
