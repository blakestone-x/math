# Determinacy threshold for overlap-one permutation packings

Primary formulation: [Blitvić–Kammoun–Steingrímsson, Part II](https://arxiv.org/html/2611.12829v1), Conjecture 10.6. Let \(K\ge2\) be the pattern length, \(c=|\pi_K-\pi_1|\ge1\), \(p=K-1-c\), and \(M_n=N_\pi^1(n+1)\). For \(p\le2\), if \((M_n)\) is Stieltjes, then its probability law is unique. For each overlap-one family established directly in BKS (one endpoint extreme, or \(c\le2\)), this is sharp: there are explicit continuously many representing probability laws when \(p\ge3\). This theorem neither assumes nor proves Stieltjes existence outside those known families. In particular, the gap-four length-seven internal pair would have a determinate law if one exists.

## Universal uniqueness when \(p\le2\)

By value complementation orient the two endpoint ranks increasingly. The packing poset has a chain through the \(n+2\) endpoint anchors and the \(c-1\) between-anchor ranks in every occurrence; its length is \(1+c(n+1)\). Write \(h=1+(K-1)(n+1)\) for total size. A uniform random ordering of all \(h\) poset vertices respects this fixed chain with probability \(1/(1+c(n+1))!\). Consequently
\[
 M_n\le \frac{h!}{(1+c(n+1))!}\le h^{p(n+1)}.
\]
Since \(h=O(n)\) and \(n^{1/n}\) is bounded, \(M_n^{-1/(2n)}\ge C n^{-p/2}\) for \(n\ge1\), with \(C>0\) depending on \(K\). Stieltjes Carleman gives uniqueness for \(p\le2\). For \(p=0\) all vertices form the chain and \(M_n=1\). This direct argument does not presuppose a moment formula.

## Explicit indeterminacy continuum in established families

BKS equations (4.11)–(4.12) for \(c=1\), Proposition 5.2 for an extreme endpoint, and equation (8.7) with Theorem 8.4 for fully non-rooted \(c=2\) express \(M_n\) as moments of
\[
 W=C\, V\prod_{j=1}^{p} G_{\alpha_j},
\]
where the rate-one gamma variables and the nonnegative compactly supported factor \(V\) are independent, \(C>0\), and \(P(V>0)>0\) (the first moment \(M_1\) is positive). Check the factor counts: for \(c=1\) the \(d=K-1\) entries in (4.11) omit one, leaving \(d-1=p\); for an extreme endpoint Proposition 5.2 has \(\ell=K-\pi_K=p\) after transforming so \(\pi_1=1\); for non-rooted \(c=2\) (8.7) omits two of \(d\), leaving \(d-2=p\). In the last case \(V\) is the product of the beta factor (or constant 1) with \(Z^2\).

For \(p\ge3\) let \(A=\sum_j\alpha_j\). Set \(S=\sum_j G_{\alpha_j}\) and \(U_j=G_{\alpha_j}/S\); the gamma density change of variables, with Jacobian \(S^{p-1}\), gives independent \(S\sim\mathrm{Gamma}(A,1)\) and Dirichlet proportions \(U\). Write \(B=C\,V\prod_j U_j\), independent of \(S\), bounded, and positive with positive probability. Put \(\theta=\pi/p<\pi/2\). For \(-1\le\varepsilon\le1\) let \(S_\varepsilon\) have density
\[
 \frac{x^{A-1}e^{-x}}{\Gamma(A)}
 \left(1+\varepsilon\sin(x\tan\theta-A\theta)\right)\quad(x>0).
\]
It is nonnegative. Taking the imaginary part of the gamma integral with parameter \(1-i\tan\theta=e^{-i\theta}/\cos\theta\), for real \(t\ge0\) the signed contribution at exponent \(pt\) is
\[
 \frac{\Gamma(A+pt)}{\Gamma(A)}
       \cos(\theta)^{A+pt}\sin(\pi t).
\]
At \(t=0\) this gives total mass one, and at all nonnegative integers \(t=n\) it shows that \(W_\varepsilon=S_\varepsilon^p B\) has the same integer moments \(M_n\) when \(S_\varepsilon\) is taken independent of \(B\). At \(t=1/2\) the fractional moment of \(W_\varepsilon\) is affine with strictly positive slope because \(E[B^{1/2}]>0\). The laws are pairwise distinct. Related established product-gamma threshold: [Lin–Stoyanov](https://arxiv.org/abs/1406.1654); do not claim novelty for the gamma perturbation itself. The transfer of an explicit perturbation to the packing representations and the universal trunk uniqueness criterion are the contribution.


BKS already proves determinacy for the included example \(21354\) (Corollary 8.5) and some shorter patterns. Among patterns with neither endpoint extreme, the new conditional uniqueness statement under \(p\le 2\) concerns exactly one unused rank on each side and internal gap \(c\ge3\). This includes the gap-four length-seven case; existence there remains open. No claim is made here about indeterminacy outside the primary-paper product families. The factor counts and perturbation were independently checked internally against the cited formulas.
