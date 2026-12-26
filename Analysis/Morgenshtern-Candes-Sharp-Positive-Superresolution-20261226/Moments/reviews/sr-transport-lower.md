# Gaussian location mixing in Wasserstein distance

## Independent lower bound

I find the proposed lower rate valid for every \(n\ge1\), \(r\ge2\) and \(1\le p<\infty\), with an absolute constant. For \(s=2r-1\), \(D=\max\{d\in\mathbb N:d^d\le n\}\), the rate under review is
\[
 \min\{1,p/\min(s,D)\}\,
 \left[\min\{1,s^{s/2}/\sqrt n\}\right]^{1/\max(s,p)}.
\]
Here the loss is \(E W_p(\widehat\mu,\mu)\) for a probability mixing law on \([-1,1]^k\), based on \(n\) i.i.d. observations of \(\mu*N(0,I_k)\). The lower bound also applies to \((E W_p^p)^{1/p}\). The independent arguments below include a simpler way to choose the weights when \(p>s\), followed by checks on both proposed constructions.

### Common statistical reduction

Embed the line along the first axis. The remaining Gaussian factors cancel in the divergence and Euclidean transport on this axis agrees with line transport. Write \(\varphi\) for the standard normal density, \(f_\mu=\varphi*\mu\), \(b=\int u\,d\nu(u)\), and
\(\Delta_j(b)=\int(u-b)^j\,d(\mu-\nu)(u)\).
Jensen's inequality gives \(f_\nu(x)\ge\varphi(x-b)\exp(-\mathrm{Var}(\nu)/2)\). The integral of \(\varphi(x-u)\varphi(x-v)/\varphi(x-b)\) is \(\exp((u-b)(v-b))\). Expanding the latter uniformly on the square yields
\[
 \chi^2(f_\mu\Vert f_\nu)
 \le e^{1/2}\sum_{j\ge0}\frac{\Delta_j(b)^2}{j!}.
\]
This is the usual Gaussian Hermite expansion bound, cf. Wu–Yang, Lemma 9. In particular, raw moment matching through \(d-1\) kills the centered differences through the same order. Centering the denominator at its mean avoids having to exhibit a large atom at zero in either law.

It suffices to have \(n\chi^2\le1/16\). The total variation distance of the two sample laws is at most \(\sqrt{\exp(1/16)-1}/2<1/2\). Integrating the triangle inequality against the minimum of the sample densities gives maximum expected risk at least \(W_p(\mu,\nu)/4\). Estimates may be arbitrary laws, with any number of atoms. If the parameter space requires exactly \(r\) distinct atoms and our pair uses fewer, both have the same cardinality. Add a common small mixture of the missing number of distinct atoms off the union. The divergence cannot increase by convexity. Both transport laws converge back as the added mass tends to zero for each finite \(p\). This gives the same supremum lower bound. Use \(c=2^{-10}\) below.

### Gap construction for \(s>D\) at every order and \(s\le D,\ p\le s\)

Use \(d=s\) if \(s\le D\), and otherwise use the **smallest odd integer strictly greater than** \(D\). This ensures \(3\le d\le s\), and in the latter case \(d\le D+2\le3D\), \(n<d^d\), including \(n=1\). Set
\[
 R=c\min(1,\sqrt d\,n^{-1/(2d)}),\qquad a=\tfrac12\min(1,p/d).
\]
On \(K=[-1,-a]\cup[a,1]\) let \(\epsilon\) be the best uniform error in approximating the sign function by polynomials of degree at most \(d-1\). A best polynomial exists by finite dimensionality. Symmetrize to an odd best polynomial \(P\), using \(\epsilon\le1\). The even polynomial \(1-P(x)^2\), viewed in \(x^2\), has degree at most \(d-1\), value 1 at zero and absolute value at most \(3\epsilon\) on \([a^2,1]\). Extrapolation by the Chebyshev extremal inequality gives
\[
 3\epsilon\ge T_{d-1}\left(\frac{1+a^2}{1-a^2}\right)^{-1}
 \ge e^{-3(d-1)a}.
\]
Indeed the inverse hyperbolic cosine of the argument is \(\log((1+a)/(1-a))\le3a\) for \(a\le1/2\). The Chebyshev bound itself follows by interpolating at the \(d\) affine images of the extrema of \(T_{d-1}\), since extrapolation weights alternate.

For completeness the finite support restriction follows without any measure representation theorem. The convex hull of the vectors
\[
 \operatorname{sgn}(\operatorname{sgn}(x)-P(x))\,(1,x,\ldots,x^{d-1})
\]
over the active error set contains zero. Otherwise a separating linear functional provides a polynomial perturbation reducing the error strictly on a neighborhood of the active compact set and, for a small enough coefficient, preserving strict slack elsewhere. Carathéodory gives positive weights summing to 1 on at most \(d+1\) active nodes. Multiplying by the displayed signs gives a signed measure \(\lambda\) of variation 1 annihilating polynomials through degree \(d-1\), with \(\int\operatorname{sgn}\,d\lambda=\epsilon\). Vandermonde independence forces exactly \(d+1\) distinct nodes. The one-dimensional nullspace at ordered nodes \(x_i\) is spanned by \(1/\prod_{j\ne i}(x_i-x_j)\), by Lagrange interpolation. Thus the signs alternate. The two probabilities \(2\lambda^\pm\) each have \((d+1)/2\) atoms. Their positive-side masses differ by \(\epsilon\), forcing at least this much mass to cross the entire gap.

Dilate both probabilities by \(R\), obtaining \(\mu,\nu\). Every coupling costs at least \(\epsilon(2aR)^p\), so
\[
 W_p(\mu,\nu)\ge 2aR\epsilon^{1/p}
 \ge \tfrac13e^{-3/2}R\min(1,p/d).
\]
Since \(|\Delta_j(b)|\le2(2R)^j\) and \(nR^{2d}\le c^{2d}d^d\),
\[
 n\chi^2\le4e^{1/2+4R^2}n(4R^2)^d/d!
 \le 4e^{1/2+4c^2}(4ec^2)^d<1/16.
\]
When \(s>D\), \(R=c\) and \(\min(1,p/d)\ge\tfrac13\min(1,p/D)\). When \(s\le D,\ p\le s\), \(R=c(s^{s/2}/\sqrt n)^{1/s}\).

### Isolated endpoint for \(p>s,\ s\le D\)

Let \(A=s^{s/2}/\sqrt n\in(0,1]\), \(B=c^s A\). Choose \(t\in(0,1/2]\) by
\[
 B=\frac{2}{1+T_{s-1}(1/t)}.
\]
The right side increases continuously from zero to at least \(4^{-(s-1)}\). At \(x_i=t\cos(i\pi/(s-1))\), \(0\le i\le s-1\), let \(\lambda_i\) be the coefficients for polynomial interpolation at 1. Their signs are \((-1)^i\), so \(\sum|\lambda_i|=T_{s-1}(1/t)\). Hence
\[
 \mu-\nu=B\left(\delta_1-\sum_{i=0}^{s-1}\lambda_i\delta_{x_i}\right)
\]
has variation 2, annihilates through degree \(s-1\) and is the difference of two \(r\)-atomic probabilities. Mass \(B\) must travel at least \(1-t\), giving
\[
 W_p(\mu,\nu)\ge \tfrac12 B^{1/p}\ge\tfrac12 c A^{1/p}.
\]
Do not bound the interior weights in absolute value in the divergence calculation. For \(j\ge s\) interpolate the polynomial \((x-b)^j\) at the same nodes and evaluate the remainder at 1. On \([-t,1]\), \(|x-b|\le2\), so
\[
 |\Delta_j(b)|\le B\binom{j}{s}2^{j-s}(1+t)^s\le B4^j.
\]
Consequently \(n\chi^2\le e^{16+1/2}nB^2\,16^s/s!\le e^{16+1/2}(16ec^2)^s<1/16\), using \(s\ge3\). This construction removes the near-collision parameter and gives the isolated mass exactly.

### Checks on the proposed explicit variants

The center construction works and eliminates the alternation existence argument. Write \(d=2h+1\), \(h\ge1\), take \(a=\tfrac14\min(1,p/d)\), and choose \(h\) Chebyshev–Lobatto nodes on \([a^2,1/4]\) for degree \(h-1\). If \(h=1\), choose just \(1/4\). Their extrapolation weights \(\lambda_i\) at zero have
\[
 \sum|\lambda_i|=T_{h-1}((1+4a^2)/(1-4a^2))\le e^{6(h-1)a}.
\]
The symmetric difference
\(\zeta=\delta_0-\frac12\sum_i\lambda_i(\delta_{\sqrt{t_i}}+\delta_{-\sqrt{t_i}})\)
vanishes through \(2h-1=d-2\). Form \(\eta=(1-x)^{-1}\zeta-(\int(1-x)^{-1}\,d\zeta)\delta_1\). Testing against a polynomial \(g\) reduces to testing \(\zeta\) against \((g(x)-g(1))/(1-x)\), so \(\eta\) annihilates through \(d-1\). The coefficient at zero is one, and Vandermonde independence forces all \(d+1\) coefficients to be nonzero and alternate in sign. Normalizing to variation 2 gives center mass at least \(1/[2(1+e^{6(h-1)a})]\), since \(\|\eta\|_{\rm TV}\le4(1+e^{6(h-1)a})\) in the full variation convention. The center must travel at least \(a\) before dilation. The same \(R\) and statistical estimates apply. Specifying Lobatto extrema matters for the simple exact norm formula.

The near-collision version can use \(x_i=-1/4+i/(2s)\), \(0\le i<s\), with \(x_1\) replaced by \(x_0+b_0/(2s)\), \(0<b_0\le1\). Extrapolate from these \(s\) points to 1, and call the weights \(\lambda_i\). The absolute weight at zero index is at least \((3s/2)^{s-1}/[(s-1)!\,b_0]\ge1/b_0\). For every \(i\),
\[
 |\lambda_i|\le\frac{(5s/2)^{s-1}}{b_0 i!(s-1-i)!}.
\]
Only the first gap shrinks. All other pair distances involving the moved node increase. Summing gives \(\sum|\lambda_i|\le C^s/b_0\) with an absolute \(C\). Thus the normalized endpoint coefficient \(B'=2/(1+\sum|\lambda_i|)\) is between \(C^{-s}b_0\) and \(2b_0\). Choosing \(b_0=(c/2)^s A\) yields the previous divergence and transport bounds up to universal factors by the identical interpolation remainder calculation.

### Rank-one exception

For \(r=1\) the mean of the Gaussian observations locates the sole atom to expected error \(O_k(n^{-1/2})\) for all \(p\) in this loss. A two-point mean test gives the matching lower order. Hence the assumption \(r\ge2\) matters when \(p>1\).

## Comparison with the deterministic lower bound

For raw input moments with \(p\le s\) choose \(d\) the smallest odd integer at least \(\max(3,m)\) where \(m=\min(s,1+\log(1/\delta))\). Then \(d\le s\) and \(d\le3m\). Use the gap pair with \(R=\delta^{1/d}/2\). Relative to the requested rate, if \(d=s\) this gives the exact power. If \(d<s\), \(R\ge e^{-1}/2\). For \(j\ge d\), raw differences are bounded by \(2R^j\le\delta/4\), so the higher given moments do not identify the pair. For \(p>s\) take a point at 0 and compare it to the law after moving mass \(\delta/2\) to 1. In either case the midpoint of moment vectors has strict slack for perturbation to a rational input. The triangle inequality gives the deterministic lower bound. Rank one instead has deterministic rate \(\delta\) by opposite shifts of a single point, observed through the first moments.

## Literature and what the lower argument adds

I checked the following primary papers, with numbering from the linked arXiv versions. I use \(r\) for the atom bound even when the source calls it \(k\).

* [Heinrich and Kahn, Optimal rates for finite mixture estimation](https://arxiv.org/abs/1507.04313), Theorems 3.2 and 3.3 in this preprint, treats fixed component count and a univariate strong identifiability setting. The global \(W_1\) exponent \(1/(4r-2)\) and local refinements are established history. The published title and numbering differ.
* [Wu and Yang, Optimal estimation of Gaussian mixtures via denoised method of moments](https://arxiv.org/abs/1807.07237v2), Theorem 1 (8), Proposition 7 and Lemma 9 are particularly relevant. In one dimension for known variance the displayed high-probability \(W_1\) upper has factor \(O(r^{3/2})\) multiplying \(n^{-1/(4r-2)}\) at constant confidence. Their lower factor \(\Omega(1/\sqrt r)\) is **already the proposed small-order lower at \(p=1\)**. Theorem 5 and Proposition 8 cover the \(W_1\) large-order logarithmic regime. Propositions 1 and 10 concern \(W_1\) under raw moment errors. Their Gaussian divergence comparison is the one used here. None of these observations depend on a priority claim about their method.
* [Doss, Wu, Yang and Zhou, Optimal estimation of high-dimensional Gaussian location mixtures](https://arxiv.org/abs/2002.05818v2), Theorem 1.1 (1.9)–(1.10), gives \(W_1\) risk of order \(\min(1,(k/n)^{1/4})+n^{-1/(4r-2)}\) up to constants depending on \(r\) in their bounded-radius model. Their explicit stochastic upper uses factors \(\sqrt r\) and \(r^5\). Their eq. (4.49) as displayed in this version is for \(W_1\).
* [Wei, Mukherjee and Nguyen, Minimum Φ-distance estimators for finite mixing measures](https://arxiv.org/abs/2304.10052v2), Lemma 3.16 (31) gives \(W_s^s\le C(r,k,Q)\|M_s\mu-M_s\nu\|_\infty\) for two \(r\)-atomic laws. Theorem 3.26(a) gives \(E W_s^s\le C(r,k,Q,\Sigma)n^{-1/2}\) in the compact multivariate known-covariance location problem. This is a direct precedent for the critical exponent. Remark 3.4 explicitly derives the fixed-\(r\) minimax exponent for orders through \(s\), with lower bound inherited from \(W_1\). For \(p>s\), \(W_p^p\le\operatorname{diam}(Q)^{p-s}W_s^s\) yields the fixed-\(r\) upper exponent. The lower exponent in that case is also elementary for fixed \(r\ge2\), by shifting order \(n^{-1/2}\) in two positive weights one unit apart. Neither step resolves the \(s^{s/(2p)}\) factor uniformly in growing \(s,p\). Use their direct statements, as their historical Remark 3.17 points to two displayed bounds in other papers that are actually written in \(W_1\).
* [Rigollet and Weed, Uncoupled isotonic regression via minimum Wasserstein deconvolution](https://arxiv.org/abs/1806.10648v2), Theorem 4 and Corollary 1, give a one-dimensional \(W_p\) bound \(Cp\sup_{j\ge1}|\Delta_j|^{1/j}/j\), hence \(Cp\max\{1/d,1/\log(1/\epsilon)\}\) for bounded laws matching \(d\) raw moments to \(\epsilon\). The coarse regime in one dimension is close to this theorem. Proposition 3 gives \(c/d\) at \(p=1\) for exact matching on the interval, and a separate lower exhibit for the dependence on \(p\) without bounded support. The compact gap pair above gives the joint \(\min(1,p/d)\) order on \(d+1\) nodes even for matching through \(d-1\).
* [Fan and Li, Efficient Algorithms for Sparse Moment Problems without Separation](https://arxiv.org/abs/2207.13008v2), Theorems 4.1 and 5.2, give algorithmic recovery for \(W_1\) using precision of type \((\epsilon/r)^{O(r)}\) in one dimension and projected moment fits with dimension dependence and randomization in higher dimensions. Do not claim to be the first efficient sparse recovery without separation. [Musco, Musco, Rosenblatt and Singh](https://arxiv.org/abs/2408.12385v3) give a refined \(W_1\) bound in weighted Chebyshev moments, another distinct data norm.
* [Dedecker and Michel](https://arxiv.org/abs/1302.6103), Theorems 1–3, give supersmooth deconvolution, including Gaussian noise, under broader moment restrictions admitting unbounded tails. A lower bound on that larger model does not apply to the fixed cube. [Nguyen, Le, Bariletto and Ho, Local Latent Recovery in Infinite Gaussian Mixtures](https://arxiv.org/abs/2612.13478v1), Theorem 1, Proposition 5 and Lemma 3, give a sharp sub-Gaussian Orlicz–Wasserstein inverse radius of order \(1/\sqrt D\) at polynomially small density Hellinger error on compact support. This directly implies a \(C\sqrt{p/D}\) bound, weaker for \(p\ll D\). Their remote-mass lower construction already uses moment cancellation against nuisance mass on another region. It provides useful context for the isolated endpoint idea. Their loss, support restriction and dependence on \(p\) differ from the proposed uniform finite-order result.

I also checked the stated tasks and loss functions in [Ohn–Lin](https://arxiv.org/abs/2007.09284), [Zhang–Volgushev](https://arxiv.org/abs/2604.12087), [Bui](https://arxiv.org/abs/2611.36146), [Tuan–Hiep](https://arxiv.org/abs/2611.36890), and [Pham–Rinaldo–Ho](https://arxiv.org/abs/2612.08610). These target Bayesian contraction, local adaptation, unknown covariance, density recovery, or sparsity and separation, respectively. ArXiv phrase searches and Crossref title checks are incomplete aids to discovery. I found no theorem supplying the proposed simultaneous \(n,r,p\) dependence. The distinguishable lower contribution is the uniformly sharp joint dependence in the bounded-support model, including the transition at \(p=s\), with *no* novelty assigned to fixed-order \(n\) exponents, the \(p=1\) minimax lower bound, Le Cam comparison, or moment cancellation itself. I have verified the lower bounds only here. The upper construction and bit complexity require independent checks.
