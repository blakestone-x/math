# Sharp high-dimensional critical-size and metastability-barrier phases on the hypercube

Internally audited companion (two independent mathematical/source audits passed), December 27 2026. Dependent on the closed finite-binomial answer to den Hollander–Nardi–Taati Question6.5 (preprint8.5), exact 11694B SHA3e9cd0932a53b5b2c2adeab25c0d3ba41869ae9d774422d1d390f3ea4c419863. Same program, not an additional named problem. No external priority guarantee.

## Result

Fix 0<α<1. Put q=1/(2+α), p=1−q, k=1+α=p/q, entropy H=−q log q−p log p, and A=k^q/√(2πpq). For a real t define δ_+(t)={t} (zero at integers) and δ_−(t)=1+ t−ceil(t) (one at integers, fractional part elsewhere). Define for 0≤u≤1,
\[
 c(u)=\frac{A}{\alpha}k^{-u},\qquad
 b(u)=\frac{A k^{1-u}}{\alpha pq}(u+1/\alpha).
\]
In particular b(0)=b(1), so b descends to a continuous periodic function on the unit circle; c has a jump there. Define positive, bounded, periodic phase functions on real t by the absolutely uniformly convergent series
\[
 P_B(t)=\sum_{\ell=0}^\infty e^{-\ell H}b(\delta_+(t-\ell q)),\qquad
 P_\pm(t)=\sum_{\ell=0}^\infty e^{-\ell H}c(\delta_\pm(t-\ell q)).
\]
Let s_m^- and s_m^+ be respectively the smallest and largest critical sizes on ordinary Q_m, and B_m^*=max_s [D_m(s)−α(s−1)] the maximal barrier (not the earlier row notation B_j(r)). As m→∞, for fixed α,
\[
 \boxed{
 B_m^*=\frac{e^{(m-1)H}}{(m-1)^{3/2}}
 [P_B(mq)+O_\alpha(m^{-1})],\quad
 s_m^\pm=\frac{e^{(m-1)H}}{\sqrt{m-1}}
 [P_\pm(mq)+O_\alpha(m^{-1})].}
\]
In particular the true sharp orders are e^{mH}/m^{3/2} for the barrier and e^{mH}/√m for the critical size, with bounded positive phase factors and barrier/size ratio of order 1/m. These are asymptotic for ordinary vertex boundary on Q_m and thus the hard-core rate exponent on Q_{m+1}. No interchange of the source's low-noise limit (fixed dimension) and growing dimension is implied.

More generally, for any choice of maximizing size, allow δ_j=q(j+1)−r_j to be the fractional part when nonintegral and either 0 or 1 when integral, where r_j is a maximizing row index. Uniformly over these choices,
\[
 \frac{s_m}{e^{(m-1)H}/\sqrt{m-1}}
 =\sum_{\ell=0}^{m-2}e^{-\ell H}c(\delta_{m-1-\ell})+O_\alpha(m^{-1}).
\]
This supplies the exact phase even when several tied sizes coexist.

The normalized barrier has no single convergent prefactor for any α∈(0,1). If q is irrational its set of limit points is exactly the image P_B([0,1]), a nondegenerate closed interval. If q is rational with reduced denominator D, it is exactly the nonconstant finite phase set {P_B(i/D):0≤i<D}. Likewise neither the lower nor upper normalized critical-size sequence has a single prefactor limit; rational q gives finite explicitly defined phase sets. We do not claim that the discontinuous critical-size phase functions have a common continuous image in the irrational case.

## Row asymptotic

The audited finite formula states that the barrier is 1+Σ_{j=1}^{m−1}M_j, where M_j=C(j,r_j)−α S_j(r_j) and S_j(r)=Σ_{i<r}C(j,i); any critical size is 1+Σ S_j(r_j). Maximizing r_j values are floor or lower ceiling of q(j+1). Thus with N=j+1 and δ=qN−r in [0,1], r=qN−δ and N−r=pN+δ. Every expansion below holds uniformly for bounded δ in this interval with r integral. Write β=q/p=1/k∈(0,1). The exact binomial lower-tail ratio is
\[
 \frac{S_j(r)}{{j\choose r}}
 =\sum_{h=1}^{r}
 \prod_{i=0}^{h-1}\frac{r-i}{N-r+i}
 =\sum_{h=1}^r\beta^h
 \prod_{i=0}^{h-1}\frac{1-(\delta+i)/(qN)}
                          {1+(\delta+i)/(pN)}.
\]
Every individual product is in [0,1] (because δ≥0 and i<r). For h≤N^{1/4}, Taylor of log(1±x) with uniform quadratic remainder gives
\[
 \log\prod_{i<h}\frac{1-(\delta+i)/(qN)}
                         {1+(\delta+i)/(pN)}
 =-\frac{h\delta+h(h-1)/2}{pqN}
  +O_\alpha((h+1)^3/N^2).
\]
The first term is O_\alpha((h+1)^2/N), uniformly small there. Exponentiating therefore yields product
\[
 1-\frac{h\delta+h(h-1)/2}{pqN}
       +O_\alpha((h+1)^4/N^2).
\]
For h>N^{1/4}, the actual summands are bounded by β^h, and likewise the omitted expansion terms have exponentially small sums after geometric weighting. Summing uniformly, the polynomial error is O_\alpha(N^-2), because Σβ^h(h+1)^4<∞. Using the geometric derivative sums, exact
\[
 \frac{S_j(r)}{{j\choose r}}
 =\frac{\beta}{1-\beta}
 -\frac{1}{pqN}
 \left(\frac{\delta\beta}{(1-\beta)^2}
       +\frac{\beta^2}{(1-\beta)^3}\right)+O_\alpha(N^{-2})
 =\frac1\alpha-
 \frac{k}{\alpha^2pqN}(\delta+1/\alpha)+O_\alpha(N^{-2}).
\]
Consequently the cancellation of leading binomial and cumulative-tail terms in M_j costs one full power of dimension:
\[
 M_j={j\choose r}\left[
 \frac{k}{\alpha pq(j+1)}(\delta+1/\alpha)+O_\alpha(j^{-2})\right].
\]

Stirling, uniformly for r=qj+q−δ with bounded offset, gives
\[
 {j\choose r}
 =\frac{e^{jH}}{\sqrt{2\pi j pq}}\,
   e^{(q-\delta)\log(p/q)}(1+O_\alpha(j^{-1}))
 =\frac{e^{jH}}{\sqrt j}\,A k^{-\delta}(1+O_\alpha(j^{-1})).
\]
Putting these together,
\[
 S_j(r)=\frac{e^{jH}}{\sqrt j}[c(\delta)+O_\alpha(j^{-1})],\qquad
 M_j=\frac{e^{jH}}{j^{3/2}}[b(\delta)+O_\alpha(j^{-1})].
\]
This explicitly handles δ=1 or0 at tied rows. In fact b(1)=b(0) as required by exact tied barrier row equality, while c(1)=c(0)/k captures the distinct tied sizes.

## Summation and phase

Set n=m−1. Suppose X_j=e^{jH}j^{-a}[f_j+O_\alpha(j^-1)] with bounded f_j (the two cases above a=1/2,3/2). Uniformly for 0≤ℓ≤n/2,
\[
 \frac{n^a X_{n-\ell}}{e^{nH}}
 =e^{-\ell H}
 \left[f_{n-\ell}+O_\alpha((1+\ell)/n)\right],
\]
by the mean-value theorem on (1−ℓ/n)^(-a). Sum the error using finite geometric first moments. The remaining terms j<n/2 are exponentially small at this normalized scale: the asymptotic implies |X_j|≤C_\alpha e^{jH}j^{-a} for all j≥1 after raising a finite constant, and the sum of early terms is ≤C_\alpha n^{a+1}e^{-nH/2}. The added constant 1 in each finite formula is also negligible. For the prescribed extreme tie choices, f_{n−ℓ}=c(δ_\pm(mq−ℓq)) or b(δ_+(mq−ℓq)); extending their bounded weighted sum to ∞ changes it by O(e^{-nH}). This proves every phase formula including the uniform arbitrary tie version. All positive functions on the indicated compact offset interval are bounded away from zero, establishing sharp two-sided orders.

Finally b has a strictly positive rise above endpoints on (0,1), because log b is strictly concave there (its second derivative is −(u+1/α)^−2) and both endpoints equal. Thus it is nonconstant. The uniform backward sum P_B is continuous and obeys P_B(t)=b({t})+e^{-H}P_B(t−q). It cannot be constant on the circle, or on the finite orbit of zero of any rational q, since that would make b constant there. Rational denominator D≥3 in our q-range, so that orbit contains zero and at least one point strictly inside (0,1), contradicting strict rise. Irrational q gives a dense sequence mq mod1, hence exact interval of accumulation values by continuity; rational q cycles through the D points. Both have no single normalized barrier limit. For critical sizes, use the exact difference s_m^\pm−s_{m−1}^\pm=S_{m-1}(r_{m-1}^\pm). If e^{-(m-1)H}√(m-1)s_m^\pm had a limit L, the separately normalized row difference would tend (1−e^{-H})L. But the row asymptotic says it equals c(δ_\pm(mq))+O(m^-1), which has at least two distinct subsequential values (dense irrational fractional parts away from endpoints or distinct rational orbit interior points). Contradiction. The rational phase set statement directly follows from the exact periodic formula.

## Source scope and prior

Source den Hollander–Nardi–Taati EJP23 (2018) paper97, §6.4 Question6.5, arXiv1710.10232 earlier §8.4 Question8.5. Harper theorem and pointwise profile recursion prior, the closed optimizing sum derived in the parent. This is a rigorous high-dimensional asymptotic consequence of that exact answer: entropy exponent, different polynomial scales for critical size and barrier, and arithmetic phase instead of a universal limiting prefactor. Standard Stirling and geometric binomial-tail expansions are not themselves novel. Conventional author/hypercube critical-size source search surfaced original open question, not this optimizing formula or asymptotic. No critical-gate or prefactor in transition-time-as-noise-vanishes claim is made.
