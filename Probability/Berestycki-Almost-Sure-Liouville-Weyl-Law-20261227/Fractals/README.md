# Weyl asymptotics and the transition from periodic to constant behavior

**27 December 2026** · [Manuscript](paper.pdf) · [LaTeX](paper.tex) · [Sources](sources.tex) · [Internal proof audit](reviews/fractal-review.md) · [Transition and prior art](reviews/transition-audit.md) · [Main project](../README.md)

Let $U$ be a simply connected open subset of the unit disk. Take planar similarities with contraction ratios $r_i$, disjoint open images in $U$, and attractor meeting $U$. The closed images may touch. Give the branches positive probabilities $p_i$ and call their self-similar probability measure $\sigma$. Its dimension is

$$\alpha=\frac{\sum p_i\log(1/p_i)}{\sum p_i\log(1/r_i)}.$$

Multiply $\sigma$ by subcritical Gaussian multiplicative chaos using the planar field with exact log covariance or the Dirichlet free field on $U$ and the circle-average normalization. Write $\mu_\gamma$ for the result. Count eigenvalues of the planar Brownian Green kernel on $L^2(\mu_\gamma)$ at least $1/\lambda$. This fixes the operator even when the support is a proper subset of $U$.

**Theorem 1.** At every fixed $0<\gamma<\sqrt{2\alpha}$, for some $\delta>0$,

$$N(\lambda)=\frac{\lambda\mu_\gamma(U)}{\pi(\alpha-\gamma^2/2)} + O(\lambda^{1-\delta})$$

almost surely and in mean absolute error. [Mass estimates](mass.tex) sum over neighbors at the same geometric scale, avoiding an assumption that nearby cylinders have comparable probabilities. [Green comparison](green.tex) identifies the total [renewal source](renewal.tex) as $\pi^{-1}\sum p_i\log(1/r_i)$. [Conditioning](decoupling.tex) uses disjoint families of disks.

**Theorem 2 and Propositions 7–8.** Without randomness the coefficient $1/(\pi\alpha)$ holds for the logarithmic mean. It holds for the ordinary count if the $\log p_i$ generate a dense subgroup. If they generate $a\mathbb Z$, normalized counts at fixed phase of $\log\lambda$ have a [periodic limit](arithmetic.tex) $P_0$. For a family with equal probabilities and small ratios we prove gaps at every depth. The ratio of upper and lower limiting counts after normalization can be arbitrarily large.

**Theorem 9.** In the arithmetic case take deterministic $\gamma\to0$ and $t=\log\lambda\to\infty$ with $\gamma^2t\to\tau$ and $t$ converging modulo $a$ to $x$. For $0<\tau<\infty$ the normalized count tends in $L^1$ to

$$\mathbb E P_0\left(x+\frac{\tau}{2\alpha}+\sqrt{\frac{\tau}{\alpha}}Z\right),\qquad Z\sim N(0,1).$$

At $\tau=0$ this holds at continuity points of $P_0$. At infinity the answer is the mean of $P_0$. The [proof](transition.tex) uses uniform estimates for renewal occupation and overshoot. The deterministic example retains oscillations at every finite positive time. In the nonarithmetic case the limit always equals $1/(\pi\alpha)$.

[Endo’s Theorem 3.7](https://arxiv.org/abs/2612.13162v1) gives strong deterministic nonarithmetic results, including Neumann data, under different containment hypotheses. Here the qualitative change due to arbitrarily weak randomness, the transition law, and the almost sure estimate for the planar field are the main proposed advances. The paper does not address intrinsic fractal diffusions, overlaps of the open images or critical chaos. The proofs are analytical and internally reviewed, with neither external priority certification nor formal verification.

Rebuild with `latexmk -pdf -halt-on-error -outdir=/tmp/lqg-fractals paper.tex`. The [handoff](../HANDOFF.md) records the next tests.

## The first correction at fixed small coupling

[Theorem 10 and Corollaries 11–12](resonances.tex) give an almost sure and mean expansion of the normalized count in powers $\lambda^\zeta$ with random coefficients. The exponents solve

$$\sum_i p_i^{1+\zeta}r_i^{-\gamma^2\zeta(1+\zeta)/2}=1.$$

The strip of validity has width bounded below as $\gamma\downarrow0$. The error constants may depend on the fixed coupling. Each amplitude is a limit computed from the actual field on stopping cells. The amplitudes have a joint density in real coordinates modulo conjugation. On the separated equal-weight examples the first correction has sharp relative exponent $(2\pi/a)^2\gamma^2/(2\alpha)+O(\gamma^4)$. Its signed extrema have opposite signs and equal random magnitude. For every prescribed number of conjugate pairs, the spectral zeta function has at least that many genuine pole pairs approaching the leading line for all sufficiently small fixed coupling. The [additional references](resonance-refs.tex) compare branching-process expansions and complex Gaussian chaos.

[Independent check of Theorem 10 and the zeta extension](reviews/resonance-audit.md)
