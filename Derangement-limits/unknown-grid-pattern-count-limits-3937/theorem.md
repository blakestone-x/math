# Joint Gaussian limits for every fixed pattern in unknown bounded-template grids

December 19, 2026 UTC. Independently internally audited. Use the model of [3930](https://github.com/blakestone-x/math/blob/c4326d4bfdff85fc569c2aef989743a3cf7ac636/Derangement-limits/unknown-bounded-grid-templates-3930/theorem.md) and the stage Brownian parameters \(\mu,\Sigma\) of [3932](https://github.com/blakestone-x/math/blob/c59520e744f3a7eb47657596b6687422957d8a4f/Derangement-limits/unknown-grid-stage-brownian-profiles-3932/theorem.md). Thus the number of stages \(k\ge2\), the finite family of allowed pin patterns and its maximum width \(M\) are fixed, but the chosen template is unknown. Let \(C_{\pi,n}\) count occurrences of a fixed classical pattern \(\pi=(\pi_1,\ldots,\pi_r)\), \(r\ge2\), in a uniform distinct permutation. An occurrence uses any increasing \(r\)-tuple of positions; the count is equivalently over the set of selected values.

For a stage word \(v=(v_1,\dots,v_r)\in[k]^r\), let \(\operatorname{sort}(v)\) be the sequence of indices obtained by sorting \((v_h,h)\) in lexicographic order. Set
\[
S_\pi=\{v:\operatorname{sort}(v)=\pi\},\qquad
c_\pi=\frac1{r!}\sum_{v\in S_\pi}\prod_{h=1}^r\mu_{v_h},
\]
and for \(j\in[k]\) define
\[
g_{\pi,j}(t)=
\sum_{v\in S_\pi}\sum_{h:v_h=j}
\frac{t^{h-1}(1-t)^{r-h}}{(h-1)!(r-h)!}
\prod_{\ell\ne h}\mu_{v_\ell}.
\]
Then for any fixed finite list of patterns, possibly of different lengths, the variables \((C_{\pi,n}-c_\pi n^r)/n^{r-1/2}\) converge jointly to a centered Gaussian vector with covariance
\[
V_{\pi,\tau}=\int_0^1 g_\pi(t)^T\Sigma g_\tau(t)\,dt .
\]
Their first and second moments converge as well. The variance of an individual pattern is positive exactly when \(\pi\) has at most \(k-1\) descents; otherwise \(C_{\pi,n}=O_{r,M}(n^{r-1})\) on all outputs. Any linear combination of the Gaussian limits is identically zero exactly when the stage coordinates of the corresponding combination of the vector polynomials \(g_\pi\) are identical polynomials. This is a finite coefficient test. In a common length \(r\), it just equates the stage coefficients for each of the \(r\) Bernstein basis elements.

## Reduction to stage subwords

For a normalized record, successive tokens occupy disjoint consecutive value bands of width at most \(M\). Positions within each stage from different bands follow the order of those bands. Therefore for \(r\) selected values from distinct bands, their pattern is exactly the stable sort of their labels in increasing value order. The number of sets with a collision in a band is at most \((M-1)n\binom{n-2}{r-2}\) for \(n\ge r\ge2\): at most \((M-1)n\) choices of a same-band pair and then choose the remaining values. This bound holds for every representation, whether or not it decodes; on decoded outputs the normalized record is canonical. Hence deterministically the pattern count differs from the sum of increasing-value stage-subword counts for \(v\in S_\pi\) by at most \(O_{r,M}(n^{r-1})\). The uniform decoded output and uniform normalized record experiments differ in exponentially small total variation, by 3930, and polynomially bounded scaled statistics are unaffected in distribution and fixed moments.

## First-order expansion of stage subword processes

Under a uniform normalized record let \(F_{j,n}(t)=N_j(\lfloor nt\rfloor)/n\). For a word \(v\) of length \(r\) let \(J_{v,n}(t)\) be \(n^{-r}\) times the number of increasing value indices at most \(nt\) spelling \(v\). For \(u\) the word before its last letter \(j\), use the exact recursion
\[
 J_{v,n}(t)=\int_{[0,t]}J_{u,n}(y-)\,dF_{j,n}(y),\qquad J_{\varnothing,n}=1 .
\]
Let \(L_v(t)=t^r\prod_h\mu_{v_h}/r!\), \(L_\varnothing=1\), and \(E_{j,n}=\sqrt n(F_{j,n}-\mu_j t)\). The stage limit gives \(E_n\Rightarrow B\) jointly in uniform topology after interpolation; the step version differs by at most \(1/\sqrt n\). Here \(\operatorname{Cov}(B(s),B(t))=(s\wedge t)\Sigma\).

Define \(G_{v,n}=\sqrt n(J_{v,n}-L_v)\), with \(G_{\varnothing,n}=0\). The recursions give
\[
G_{v,n}(t)=
\mu_j\int_0^tG_{u,n}(y)\,dy+\int_{[0,t]}L_u(y)\,dE_{j,n}(y)
+\int_{[0,t]}G_{u,n}(y-)\,d(F_{j,n}(y)-\mu_j y).
\]
The second term is, by integration by parts, \(L_u(t)E_{j,n}(t)-\int_0^tL_u'(y)E_{j,n}(y)\,dy\), since \(E_{j,n}(0)=0\). The last term is \(o_P(1)\) uniformly in \(t\) whenever \(G_{u,n}\) is asymptotically tight for the sup norm with continuous limits. Indeed the signed integrators have total variation at most two and their cumulative functions tend uniformly to zero in probability. For one continuous test, uniformly approximate it by a step function; for the step function all truncated integrals are bounded by a fixed multiple of the sup norm of the cumulative function, including any left limits. For a continuous compact set of tests, take a finite sup-norm net and use the total variation bound again. The step/interpolated and left-limit versions of \(G_{u,n}\) differ uniformly by \(O(n^{-1/2})\): its unscaled count can gain at most \(n^{|u|-1}\) occurrences at one new value. This proves the assertion for these random varying tests as well, without independence.

Induction on length and the continuous mapping theorem now give joint limits \(G_v\), satisfying
\[
G_v(t)=\mu_j\int_0^tG_u(y)\,dy+\int_0^tL_u(y)\,dB_j(y).
\]
The latter Brownian integral has a deterministic polynomial integrand and equals the integration-by-parts expression above. Inductively the stochastic response to inserting the Brownian increment at letter \(h\) by time \(t\) is
\[
\int_0^t
\frac{x^{h-1}(t-x)^{r-h}}{(h-1)!(r-h)!}
\prod_{\ell\ne h}\mu_{v_\ell}\,dB_{v_h}(x).
\]
This follows by integrating the trailing constant-density factors. If swapping the time and Brownian integrals, it is justified by the bounded deterministic kernel and Itô isometry, or by applying ordinary integration by parts to the continuous Brownian paths. Sum at \(t=1\) and over \(S_\pi\) to give the claimed Gaussian covariance.

To obtain convergence of actual moments, use the exact alternative recursion \(G_{v,n}=\int G_{u,n}(y-)\,dF_{j,n}+\int L_u\,dE_{j,n}\). Integration by parts and \(F_{j,n}(1)\le1\) give an inductive deterministic bound \(\sup|G_{v,n}|\le C_v\sum_j\sup|E_{j,n}|\). The bounded fourth moments of these stage sup norms were proved in 3932 by the Poisson martingale, prefix coupling and exponential decoder error. This yields uniform integrability for the first and second powers of all the normalized pattern counts; the deterministic collision error is \(O_{r,M}(n^{-1/2})\) on that scale.

## Exact variance criterion

Because \(\Sigma\) is positive semidefinite and has kernel exactly the constant vectors, the variance of a linear combination vanishes precisely when its \(g\)-polynomial vector is constant across stages: if not, a strictly positive value of the continuous integrand persists on a positive-length interval. Rewrite the term for each \(h\) using the linearly independent Bernstein polynomials of degree \(r-1\) to check the criterion coefficient by coefficient.

In a word from \(S_\pi\), the labels \(v_{\pi_1},\ldots,v_{\pi_r}\) must be nondecreasing, with a strict increase at each descent of \(\pi\); these conditions are also sufficient. Hence \(S_\pi\ne\varnothing\) exactly if \(\pi\) has at most \(k-1\) descents, by labeling successive increasing runs with successive distinct stages. If \(\pi\) has at least one descent and \(S_\pi\ne\varnothing\), choose a value \(h\) just after a descent in the displayed positions of \(\pi\). In the \(h\)-th Bernstein coefficient, stage 1 has zero weight, since \(h\) must use a higher label than its predecessor; at least one other stage has strictly positive weight, since every \(\mu_j>0\). For the identity pattern the coefficient for \(h=1\) in stage \(j\) is the weighted sum of all nondecreasing tails using stages in \([j,k]\). It is strictly decreasing with \(j\), because \(r\ge2\) and the tail consisting entirely of \(j\)'s contributes positive weight and disappears at \(j+1\). This proves positivity for every attainable individual pattern. The deterministic count bound for the other patterns is the collision bound.

For \(r=2\), the decreasing pattern is the inversion count: the coefficients reduce to \(g_j(t)=t\sum_{\ell>j}\mu_\ell+(1-t)\sum_{\ell<j}\mu_\ell\), as in 3932. This result adds arbitrary fixed lengths, joint covariances and the sharp descent criterion.

## Attribution

Stable sorting of labels is classical in riffle-shuffle and \(P\)-partition theory; see [Fulman and Petersen, Card shuffling and P-partitions](https://doi.org/10.1016/j.disc.2021.112448). See [Janson and Szpankowski, Hidden words statistics for large patterns](https://www.combinatorics.org/ojs/index.php/eljc/article/view/v28i2p36) for fixed-word subsequence CLTs in i.i.d. settings and growing words. The contribution here is the induced distribution from the dependent regular-language ensemble of canonical grid records, exact Gaussian covariance and rank test, and the complete positivity criterion. No priority claim.

The [token-band companion](rare-patterns.md) finds the exact leading power for every rarer pattern and handles complete avoidance. Run `node check.cjs` for 25,368 stage words, 17,736 exact descent classifications, 6,562 exact positivity checks, 646,965 geometry comparisons, and 133,405 collision bounds.