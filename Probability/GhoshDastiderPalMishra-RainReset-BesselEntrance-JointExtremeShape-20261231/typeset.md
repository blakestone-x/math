# Bessel entrance law and joint extreme peak--accumulation shapes for resetting rain spells

**Abstract.** We strengthen the scalar accumulation--peak tail equivalence for exponentially mixed wet durations to a joint extreme-value law. Conditioning on a high peak splits the wet episode exactly into an Esscher-tilted pre-hit path and a fresh exponentially killed post-hit path. The pre-hit accumulated intensity in threshold units converges to an explicit Bessel entrance hitting-time law. At positive tail index, the normalized peak and the accumulation/peak shape become independent, and conditioning on high accumulation size-biases the shape by the tail index. At zero tail index, the normalized logarithms of peak and accumulation coincide asymptotically after multiplication by the sampled rate's Brownian hitting exponent. The theorem covers arbitrary rate mixtures, including the empirical stretched-exponential duration in the resetting-rain model.

## 1. Definitions and statement

Use the notation of the companion *Peak--accumulation tail equivalence and extreme rain episodes under stochastic resetting*: $Y_t=at+\sigma B_t$, $\sigma>0$, independent wet duration obtained by sampling $\Lambda\sim\nu$ on $(0,\infty)$ then an independent conditional exponential time $T$ of rate $\Lambda$. The rate law need not have a density. Write
$$R=\int_0^T e^{Y_t}dt,\quad M=e^{\sup_{0\le t\le T}Y_t},\quad Z=R/M,\quad \lambda_0=\inf\operatorname{supp}\nu,$$
and set
$$d(\lambda)=\sqrt{a^2+2\sigma^2\lambda},\quad k(\lambda)=(d(\lambda)-a)/\sigma^2,\quad b(\lambda)=(d(\lambda)+a)/\sigma^2,$$
$$C(\lambda)=(2/\sigma^2)^{k(\lambda)}\Gamma(1+b(\lambda))/\Gamma(1+b(\lambda)+k(\lambda)).$$
Subscript zero denotes evaluation at $\lambda_0$. We use the exact scalar antecedent of the companion:
$$\mathbb P(M>x)=\int x^{-k(\lambda)}\nu(d\lambda),\quad \mathbb P(R>x)\sim C_0\mathbb P(M>x),$$
and this tail is regularly varying with exponent $-k_0$.

For $d\ge0$, define the positive finite random variable $J_d$ by its Laplace transform, for $u>0$,
$$\mathbb E e^{-uJ_d}=\frac{(\sqrt{8u/\sigma^2}/2)^{2d/\sigma^2}}{\Gamma(1+2d/\sigma^2)I_{2d/\sigma^2}(\sqrt{8u/\sigma^2})}. \tag{1}$$
Here $I_\gamma$ is the modified Bessel function, and the transform at zero is one. Equivalently $J_d$ has law $(4/\sigma^2)$ times the hitting time of radius one by a Bessel process of dimension $2+4d/\sigma^2$ issued at zero. The law and its transform will be established directly below; the Bessel identification is classical.

Define a post-hit pair $(R_*,M_*)$ using a fresh Brownian motion with original drift $a$ and volatility $\sigma$, at an independent exponential time of rate $\lambda_0$ if $\lambda_0>0$, and at infinite time if $\lambda_0=0$ and $a<0$. These are precisely the cases $k_0>0$, and the pair is finite almost surely. Take $J_{d_0}$ independent of the post-hit pair, and put
$$Z_*=(J_{d_0}+R_*)/M_*.$$

**Theorem 1 (positive index).** Suppose $k_0>0$.
1. Given $M>x$, the pair $(M/x,R/M)$ converges in law to $(W,Z_*)$, where $W=M_*$ is Pareto with survival $\mathbb P(W>w)=w^{-k_0}$ for $w\ge1$, and $W$ and $Z_*$ are independent. In particular $Z_*$ is almost surely strictly positive and finite.
2. The shape's moment is exact:
$$\mathbb E Z_*^{k_0}=C_0. \tag{2}$$
3. Given $R>x$, the pair $(R/x,R/M)$ converges in law to independent $(W',Z_*^{\rm sb})$, where $W'$ has the same Pareto law and the size-biased probability law of the shape is
$$\mathbb P(Z_*^{\rm sb}\in dz)=z^{k_0}\mathbb P(Z_*\in dz)/C_0. \tag{3}$$
Equivalently, the extreme accumulation and extreme peak share the same radial power law but generally different conditional shape distributions.

**Theorem 2 (zero index).** Suppose $k_0=0$, equivalently $\lambda_0=0$ and $a\ge0$. Given $M>x$, both $M/x$ and $R/x$ diverge in probability, while
$$\left(k(\Lambda)\log(M/x),\ k(\Lambda)\log(R/x)\right)\Rightarrow(E,E),\qquad E\sim\mathrm{Exp}(1). \tag{4}$$
The latent sampled rate $\Lambda$ here is the original mixture rate of that wet spell; no claim is made that it is observable from intensity alone. In both theorems its conditional law given high peak concentrates at $\lambda_0$.

## 2. Exact first-hit splitting

Fix $y=\log x>0$ and condition on a sampled rate $\lambda>0$. Write $H_y=\inf\{t:Y_t=y\}$. The event $M>x$ agrees almost surely with $H_y<T$, by continuity and the immediate Brownian crossing above the level. Its probability is $e^{-k(\lambda)y}$. This also gives the tilted conditional rate law
$$\nu_y(d\lambda)=\frac{e^{-k(\lambda)y}\nu(d\lambda)}{\int e^{-k(\omega)y}\nu(d\omega)}. \tag{5}$$
It concentrates at $\lambda_0$ by strict increase of $k$ as shown in the companion.

Conditional on hitting before killing, the pre-hit path has the law of a Brownian motion with log drift $d(\lambda)$ and volatility $\sigma$, stopped at its first hit of $y$. To see this, Girsanov's density of drift $d$ relative to drift $a$ restricted to the stopped path on $H_y\le t$ is
$$\exp\left[\frac{d-a}{\sigma^2}y-\frac{d^2-a^2}{2\sigma^2}H_y\right]
=e^{k(\lambda)y-\lambda H_y}.$$
This application is justified by first using bounded stopping $H_y\wedge t$, then letting $t\to\infty$; the tilted drift $d>0$ hits $y$ almost surely and the weighted probability is the hitting transform above. The factor $e^{-\lambda H_y}$ is exactly the event of no exponential killing before the hit. Independently, the post-hit increments retain the original drift $a$ and are killed after a fresh independent exponential time of rate $\lambda$, by strong Markov and exponential memorylessness.

Let $J_{d,y}=\int_0^{H_y^{(d)}}e^{Y_t^{(d)}-y}dt$ denote the pre-hit amount in units of $x$, with $Y^{(d)}$ starting at zero and drift $d$. Let $(R_\lambda,M_\lambda)$ be the post-hit pair of original model variables with fixed rate $\lambda$. We have established the exact conditional identity
$$\left(M/x,R/x\right)\Bigm|\{M>x,\Lambda=\lambda\}
\ \stackrel d=\ \left(M_\lambda,J_{d(\lambda),y}+R_\lambda\right), \tag{6}$$
with $J_{d(\lambda),y}$ independent of the post-hit pair. The peak before the first hit is precisely $x$, so the peak of the combined path in threshold units is $M_\lambda\ge1$.

## 3. The pre-hit Bessel law and uniform moment control

For drift $d\ge0$, the first hitting time of any positive level is finite almost surely. For $u>0$, put $c=\sqrt{8u/\sigma^2}$, $\gamma=2d/\sigma^2$. On the logarithmic state interval $z\le0$ define
$$f(z)=e^{-dz/\sigma^2}\frac{I_\gamma(c e^{z/2})}{I_\gamma(c)}.$$
The modified Bessel equation gives $(\sigma^2/2)f''+df'-ue^z f=0$ and $f(0)=1$. Its power series
$$I_\gamma(w)=\frac{(w/2)^\gamma}{\Gamma(1+\gamma)}\sum_{m\ge0}\frac{(w^2/4)^m}{m!\,(1+\gamma)_m}$$
shows $0<f\le1$ and boundedness on $z\le0$: the prefactor $e^{-dz/\sigma^2}$ cancels $(e^{z/2})^\gamma$, and the remaining series is increasing in $e^z$. Apply Itô's formula to $f$ times the exponential of minus the integrated potential, stopping at zero and at bounded times (and if needed at a lower boundary before localization). Boundedness and almost sure finite hitting of zero give
$$\mathbb E e^{-uJ_{d,y}}=f(-y)=e^{dy/\sigma^2}\frac{I_\gamma(c e^{-y/2})}{I_\gamma(c)}. \tag{7}$$
The ratio of the series to its leading term at $c e^{-y/2}$ tends to one uniformly for $\gamma\ge0$, since the extra sum is bounded above by $\exp(c^2e^{-y}/4)$. Therefore whenever $y\to\infty$ and $d\to d_0\ge0$, the transform (7) tends to (1), a continuous function of $d_0$ with limit one at $u\downarrow0$ by the same series. The continuity theorem for Laplace transforms gives convergence in distribution to $J_{d_0}$, finite almost surely. The law is strictly positive since (1) tends to zero as $u\to\infty$: the Bessel series denominator after cancellation is at least its $m=1$ term, tending to infinity.

For the Bessel interpretation, the same formula is the transform of the first hit of one of a Bessel process of dimension $2+2\gamma$, issued at zero, at Laplace argument $4u/\sigma^2$: solving the radial equation $(1/2)g''+(2\gamma+1)g'/(2r)=sg$ with $g(1)=1$ and finite limit at zero gives $r^{-\gamma}I_\gamma(\sqrt{2s}r)/I_\gamma(\sqrt{2s})$. Alternatively this is the standard Lamperti clock of the drifted Brownian exponential.

We need one uniform bound as well. For $d\ge d_*>0$, and every fixed $p\ge1$,
$$\sup_{y>0,\ d\ge d_*}\mathbb E J_{d,y}^p<\infty. \tag{8}$$
Indeed write $y=n+v$ with $n$ an integer and $0\le v<1$. Successive first hits of $v,v+1,\ldots,v+n$ split the pre-hit amount into independent blocks by strong Markov. In threshold units their laws have weights $1,e^{-1},\ldots,e^{-(n-1)}$ times the amount for a unit-level ascent, and the first partial ascent has weight $e^{-n}$. Before hitting $h\le1$ its normalized intensity is at most one, so the corresponding amount is bounded by its hitting time $H_h^{(d)}$. Coupling all drifts with the same Brownian motion gives $H_h^{(d)}\le H_1^{(d_*)}$ for $d\ge d_*$, $h\le1$. The latter has all finite moments, e.g. its inverse-Gaussian density has an exponential tail for positive drift. The triangle inequality in $L^p$ and the geometric weights prove (8).

The convergence (7) suffices for tightness as $d\to0$; no uniform moment bound at $d_*=0$ is asserted.

## 4. Conditional positive-index shape and independence

Assume $k_0>0$. Then $d_0>0$. When $\lambda\to\lambda_0>0$, couple post-hit killing times as $E/\lambda$ with a common independent $E\sim\mathrm{Exp}(1)$ and common Brownian path. Time continuity gives almost-sure convergence of $(R_\lambda,M_\lambda)$ to the pair at rate $\lambda_0$. If $\lambda_0=0$, necessarily $a<0$, and the killing times tend to infinity. Since $Y_t/t\to a<0$ almost surely, $R_\lambda$ and $M_\lambda$ increase to finite limits, giving the post-hit pair at infinity.

Combining this continuity with (7), independence in (6), and the rate-law concentration (5), we obtain
$$\mathcal L(M/x,R/x\mid M>x)\Rightarrow\mathcal L(M_*,J_{d_0}+R_*). \tag{9}$$
For clarity, the mixture step uses the following elementary sequential argument: the conditional laws in (6) converge to the indicated limit along every deterministic sequence $y\to\infty,\lambda\to\lambda_0$ with $\lambda>0$. For each bounded continuous test, any violation of convergence uniformly in a sufficiently small neighborhood of the endpoint for sufficiently large $y$ would provide a contrary sequence. Integrate over that neighborhood using (5); the rest has vanishing conditional probability. This also applies below.

The post-hit peak has the Pareto law with index $k_0$, by the hitting transform for $\lambda_0>0$, or by its $\lambda\downarrow0$ limit for $a<0$. Taking ratios in (9) gives the claimed joint limit with $Z_*$. Although it is not apparent from the formula for $Z_*$, the limiting peak and shape are independent. For every fixed $c\ge1$ and bounded continuous test $g$ of the shape,
$$\mathbb E[g(Z)\mathbf1_{\{M/x>c\}}\mid M>x]
=\frac{\mathbb P(M>cx)}{\mathbb P(M>x)}\mathbb E[g(Z)\mid M>cx]
\longrightarrow c^{-k_0}\mathbb E g(Z_*).$$
The threshold parameter $cx$ also tends to infinity and the ratio's law in (9) is the same. Since the limiting peak has a continuous distribution, these identities imply independence, proving part 1 of Theorem 1.

## 5. Small-peak exclusion and accumulation-conditioned limit

We now prove the uniform bound, for a fixed $p>\max(1,k_0)$,
$$\sup_{z>1}\mathbb E\left[(R/z)^p\mathbf1_{\{M\le2z\}}\mid M>z\right]<\infty. \tag{10}$$
Under (6) with $x=z$, the pre-hit term has uniformly bounded $p$th moment by (8), because every sampled rate is at least the support bottom and $d(\lambda)\ge d_0>0$. For the post-hit term on $M_\lambda\le2$, if $\lambda_0>0$ then $R_\lambda\le2T_\lambda$ and $T_\lambda$ is stochastically bounded by an exponential time of rate $\lambda_0$. If $\lambda_0=0$ and $a<0$, choose $0<\theta<1$ with $\theta p<k_0$. On the event $M_\lambda\le2$,
$$R_\lambda\le2^{1-\theta}\int_0^\infty e^{\theta Y_t}dt.$$
The right side has finite $p$th moment: this is Dufresne's classical infinite-time inverse-gamma functional for negative drift $\theta a$ and volatility $\theta\sigma$, with gamma shape $k_0/\theta>p$. The same conclusion follows from a direct Minkowski estimate
$$\left\|\int_0^\infty e^{\theta Y_t}dt\right\|_p\le\int_0^\infty \exp[(\theta a+ p\theta^2\sigma^2/2)t]dt<\infty,$$
so no additional distributional identity is required. In either case the bound is uniform in $\lambda$. Using the triangle inequality for $p\ge1$ and (6), then integrating the conditional rate law, proves (10). The same two post-hit arguments show $\mathbb E[R^p\mathbf1_{M\le K}]<\infty$ unconditionally for every fixed $K>1$.

Let $\bar G(x)=\mathbb P(M>x)$. For $0<\epsilon<1$, cover the region $M\le\epsilon x$ above a fixed sufficiently large threshold $K$ by dyadic intervals $z<M\le2z$, $z=\epsilon x/2^{j+1}$, retaining those $z\ge K$ and treating the remainder $M\le2K$ separately. By (10),
$$\mathbb P(R>x,z<M\le2z)\le C(z/x)^p\bar G(z).$$
The regularly varying tail $\bar G$ has Potter bounds: for any $0<\delta<p-k_0$, $x\ge z\ge K$ one has $\bar G(z)/\bar G(x)\le C_\delta(x/z)^{k_0+\delta}$. Summing the geometric bounds over $j$ and using the finite truncated moment on $M\le2K$, which gives $O(x^{-p})=o(\bar G(x))$, proves
$$\lim_{\epsilon\downarrow0}\limsup_{x\to\infty}
\frac{\mathbb P(R>x,M\le\epsilon x)}{\bar G(x)}=0. \tag{11}$$

For each fixed $\epsilon>0$, apply part 1 with threshold $\epsilon x$. Regular variation gives the prefactor $\bar G(\epsilon x)/\bar G(x)\to\epsilon^{-k_0}$. The limiting pair $(M/x,Z)$ conditional on $M>\epsilon x$ has law $(\epsilon W,Z_*)$ with independence. The boundary $\epsilon W Z_*=1$ has probability zero since $W$ is continuous and independent of the finite positive shape. Therefore
$$\frac{\mathbb P(R>x,M>\epsilon x)}{\bar G(x)}
\longrightarrow \epsilon^{-k_0}\mathbb P(\epsilon W Z_*>1)
=\mathbb E\min(Z_*^{k_0},\epsilon^{-k_0}).$$
Let $\epsilon\downarrow0$. By (11), monotone convergence and the already established scalar tail equivalence, we obtain (2).

More generally for any bounded continuous $g$ on $(1,\infty)\times(0,\infty)$, the same argument with test $g(R/x,Z)$ on $R>x$ gives the limit, first with $M>\epsilon x$, then with $\epsilon\downarrow0$, under division by $\bar G(x)$:
$$\int_0^\infty\int_0^\infty \mathbf1_{\{wz>1\}}g(wz,z)\,k_0w^{-k_0-1}dw\,\mathbb P(Z_*\in dz).$$
The passage to $\epsilon=0$ is justified by (11) at the finite level and by domination by $\|g\|_\infty Z_*^{k_0}$ in the limit, using (2). Change variables $r=wz$, and divide by $C_0$, the limiting ratio $\mathbb P(R>x)/\bar G(x)$. We obtain
$$\int_1^\infty\int_0^\infty g(r,z)\,k_0r^{-k_0-1}dr\,\frac{z^{k_0}\mathbb P(Z_*\in dz)}{C_0}.$$
This is the product law in (3), completing Theorem 1.

## 6. Zero-index regime

Now $\lambda_0=0$ and $a\ge0$. Under the conditional rate law (5), $\lambda\to0$ in probability. For deterministic $\lambda\downarrow0$ the post-hit horizon $E/\lambda$ tends to infinity almost surely in the previous coupling. The supremum of $Y$ over all time is infinite almost surely, since drift is nonnegative. The time integral of its exponential is also infinite almost surely: if $a>0$ this follows from the strong law of Brownian motion; if $a=0$, Brownian recurrence and strong Markov give infinitely many disjoint intervals of positive occupation at levels above zero (e.g. repeat the excursions from zero to one and back, each duration above zero positive, iid). Thus $(M_\lambda,R_\lambda)$ both diverge almost surely along this coupling. The pre-hit term is nonnegative, so (6) and endpoint concentration prove the unscaled divergence claim.

For the scaled claim, under fixed rate $\lambda$ the variable $k(\lambda)\log M_\lambda$ is exactly standard exponential. By the beta-gamma identity of Yor, $R_\lambda=(2/\sigma^2)U_\lambda/G_\lambda$ in distribution, with shapes $b(\lambda)$ and $k(\lambda)$ as above. As $\lambda\downarrow0$, $k=k(\lambda)\to0$, while $b(\lambda)$ remains bounded. For any $v>0$ the gamma small-argument sandwich gives
$$\mathbb P(-k\log G_\lambda>v)=\mathbb P(G_\lambda<e^{-v/k})\to e^{-v}.$$
For $v\le0$ the probability tends to one by monotonicity and then $v'\downarrow0$ through positive values. This proves $-k\log G_\lambda\Rightarrow E$. Also $k\log U_\lambda\to0$ in probability: $U_\lambda\in(0,1)$ and the beta density $b(1-u)^{b-1}$ is bounded uniformly for $u\le1/2$ for bounded positive $b$, including $b\downarrow0$. Thus $k\log R_\lambda\Rightarrow E$.

These marginal limits are in fact the same random variable in the joint limit. The pathwise bound $R_\lambda\le T_\lambda M_\lambda$ implies
$$k\log R_\lambda\le k\log M_\lambda+k\log T_\lambda,$$
and $k\log T_\lambda\to0$ in probability since $T_\lambda=E'/\lambda$, $k\log(1/\lambda)\to0$ (as follows from $k=(\sqrt{a^2+2\sigma^2\lambda}-a)/\sigma^2$ for $a\ge0$), and $k\log E'\to0$ in probability. The joint laws are tight by the marginal limits. Every subsequential limit therefore has its second coordinate at most the first almost surely, and both coordinates have the same exponential distribution, forcing equality almost surely. This gives the diagonal exponential limit for the post-hit pair.

For any deterministic $y\to\infty$, $\lambda\to0$, the independent pre-hit term $J_{d(\lambda),y}$ is tight by (7), whereas $R_\lambda\to\infty$ in probability. Thus $k\log(J_{d(\lambda),y}+R_\lambda)-k\log R_\lambda\to0$ in probability, because it equals $k\log(1+J_{d(\lambda),y}/R_\lambda)$. Apply (6) and the same endpoint mixture argument as in (9). This yields (4).

## 7. Antecedents and precise scope

The base resetting model is J. GhoshDastider, D. Pal, A. Pal and P. K. Mishra, *Intermittency in rainfall: insights from stochastic resetting*, arXiv:2612.48547v1 (2026), actual Section II and IV, https://arxiv.org/html/2612.48547v1. It specifies independent wet/dry episodes and GBM intensity; its stationary tail analysis does not describe the conditional episode-shape limit here. Our scalar tail and rate-tilt antecedent is the companion manuscript. Classical tools include the Brownian hitting transform, strong Markov/exponential memorylessness, Girsanov, Lamperti's Bessel clock, Yor's exponential-horizon beta-gamma identity (Dufresne 2007, actual Theorem 2.1), modified Bessel radial hitting transforms, and Potter bounds for regular variation. We do not claim novelty for these tools or for an exact fixed-rate Brownian functional identity. The new claims are the arbitrary-mixing endpoint joint conditional laws, shape independence and size-bias with its exact moment, and the latent-rate scaled zero-index diagonal law. No observable estimation of the latent rate or weather validation is claimed.
