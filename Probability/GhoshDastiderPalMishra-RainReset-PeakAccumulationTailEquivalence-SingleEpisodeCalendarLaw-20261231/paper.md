# Peak--accumulation tail equivalence and extreme rain episodes under stochastic resetting

**Abstract.** In the intermittent geometric-Brownian resetting model of GhoshDastider, Pal, Pal and Mishra, wet-spell durations have a fitted stretched-exponential density and rainfall intensity has a stationary law even when its positive moments diverge. We study the distinct random variable of total accumulation within a wet spell. For every completely monotone proper wet-time survival, its tail is asymptotic to an explicit constant times the spell's peak-intensity tail, and is regularly varying, possibly with index zero. The constant and index depend only on the bottom of the rate-mixing support. We give exact moment criteria including the boundary moment, an exact saddle equivalent for the fitted stretched-exponential model, and show that for nonnegative log drift the cumulative rain over long calendar records is asymptotically carried by a single largest episode. These are mathematical predictions of the idealized model, not empirical validation of precipitation extremes.

## 1. Definitions

Let $B$ be standard Brownian motion, $a\in\mathbb R$, $\sigma>0$, and let $Y_t=at+\sigma B_t$. Let $T$ be an independent almost surely finite strictly positive wet duration whose survival function is
$$S(t)=\int_{(0,\infty)}e^{-\lambda t}\,\nu(d\lambda),\qquad t\ge0,$$
where $\nu$ is any probability measure on $(0,\infty)$. This is exactly a normalized completely monotone proper survival without a mass at infinity. Set
$$R=\int_0^T e^{Y_t}\,dt,\qquad M=e^{\sup_{0\le t\le T}Y_t},\qquad \lambda_0=\inf\operatorname{supp}\nu\ge0.$$
The original model's intensity is $x_0e^{Y_t}$ with fixed $x_0>0$; our variables have divided out this factor. The paper's log drift is $a=\mu-\sigma^2/2$, not the Itô drift $\mu$.

Define, for $\lambda\ge0$,
$$d(\lambda)=\sqrt{a^2+2\sigma^2\lambda},\qquad k(\lambda)=\frac{d(\lambda)-a}{\sigma^2},\qquad b(\lambda)=\frac{d(\lambda)+a}{\sigma^2},$$
and
$$C(\lambda)=\left(\frac2{\sigma^2}\right)^{k(\lambda)}\frac{\Gamma(1+b(\lambda))}{\Gamma(1+b(\lambda)+k(\lambda))}.$$
Subscripts zero denote evaluation at $\lambda_0$. These functions extend continuously to $\lambda=0$, including $a=0$. In particular $k_0=0$ is allowed.

## 2. Universal tail and moment theorem

**Theorem 1.** Under the hypotheses of Section 1,
$$\mathbb P(R>x)\sim C_0\mathbb P(M>x)=C_0\int x^{-k(\lambda)}\,\nu(d\lambda),\qquad x\to\infty. \tag{1}$$
The two tails are regularly varying of index $-k_0$. For every $p>0$ their $p$th moments are both finite for $p<k_0$ and infinite for $p>k_0$. If $p=k_0>0$, they are both finite precisely when
$$\int\frac{\nu(d\lambda)}{\lambda-\lambda_0}<\infty, \tag{2}$$
where an atom at $\lambda_0$ makes the integral infinite.

**Proof.** Conditional on the sampled rate $\lambda>0$, the duration is an independent exponential time. The Brownian first-passage exponential transform gives
$$\mathbb P(M>x\mid\lambda)=e^{-k(\lambda)\log x},\quad x\ge1.$$
For completeness, the transform of the first hitting time $H_y=\inf\{t:Y_t=y\}$ for $y>0$ is $\mathbb E[e^{-\lambda H_y};H_y<\infty]=e^{-k(\lambda)y}$. This follows from the bounded solution of $(\sigma^2/2)f''+af'=\lambda f$ on $(-\infty,y)$, with boundary value one at $y$, or the exponential martingale stopped at a lower boundary then sent to minus infinity.

The classical identity of Yor for exponential Brownian functionals (1992), reproduced as Theorem 2.1 in Dufresne's *Stochastic life annuities*, North American Actuarial Journal 11(1), 136--157 (2007), gives
$$R\mid\lambda\ \stackrel d=\ \frac2{\sigma^2}\frac{U_\lambda}{G_\lambda}, \tag{3}$$
where $U_\lambda\sim\mathrm{Beta}(1,b(\lambda))$ and $G_\lambda\sim\mathrm{Gamma}(k(\lambda),1)$ are independent. The scaling follows by setting $s=\sigma^2t/4$ in the standard functional $\int e^{2(B_s+\theta s)}ds$, with $\theta=2a/\sigma^2$ and rate $4\lambda/\sigma^2$. The identity itself is an antecedent, not a new result.

For any positive gamma shape $k$ and $z\ge0$,
$$e^{-z}\frac{z^k}{\Gamma(k+1)}\le\mathbb P(G_k\le z)\le\frac{z^k}{\Gamma(k+1)}.$$
In (3), the argument is $z=2U_\lambda/(\sigma^2x)\le2/(\sigma^2x)$. The beta moment integral is $\mathbb E U_\lambda^{k}=\Gamma(1+k)\Gamma(1+b)/\Gamma(1+b+k)$. Consequently the following estimate is exact and uniform even over all $\lambda>0$:
$$e^{-2/(\sigma^2x)} C(\lambda)x^{-k(\lambda)}\le\mathbb P(R>x\mid\lambda)\le C(\lambda)x^{-k(\lambda)}. \tag{4}$$

Write $L(y)=\int e^{-k(\lambda)y}\nu(d\lambda)$. The probability measures with density proportional to $e^{-k(\lambda)y}$ relative to $\nu$ concentrate at $\lambda_0$ as $y\to\infty$. Indeed for any $\epsilon>0$, compare the positive mass on $[\lambda_0,\lambda_0+\epsilon/2)$ with all rates at least $\lambda_0+\epsilon$; the strictly increasing continuous function $k$ gives exponential separation. It follows that for each fixed $h\in\mathbb R$,
$$\frac{L(y+h)}{L(y)}\to e^{-k_0h}. \tag{5}$$
For $h\ge0$, use the convergence of bounded continuous $e^{-k(\lambda)h}$ under the tilted probabilities. For $h<0$, take reciprocals with $y+h\to\infty$. This gives regular variation of the maximum tail.

To pass (4) through the mixture, fix $\epsilon>0$. On the compact rate interval $[\lambda_0,\lambda_0+\epsilon]$, the coefficient $C$ is continuous and tends uniformly to $C_0$ as $\epsilon\downarrow0$. On larger rates, stochastic monotonicity of the positive integral in its duration gives
$$\int_{\lambda>\lambda_0+\epsilon}\mathbb P(R>x\mid\lambda)\nu(d\lambda)
\le\mathbb P(R>x\mid\lambda_0+\epsilon)=O(x^{-k(\lambda_0+\epsilon)}).$$
This is $o(L(\log x))$ by the same lower-rate denominator comparison. Integrate (4) on the compact interval, discard the negligible larger-rate region, and let $\epsilon\downarrow0$. This proves (1).

For the boundary moment of $M$, conditional on rate and for $p<k(\lambda)$, $\mathbb E[M^p\mid\lambda]=k(\lambda)/(k(\lambda)-p)$; otherwise it is infinite. If $p=k_0>0$, $d(\lambda_0)>0$, and $k(\lambda)-p\sim(\lambda-\lambda_0)/d(\lambda_0)$. The conditional formula is bounded away from that endpoint. Thus (2) characterizes the boundary moment of $M$. The tail equivalence with finite nonzero constant gives the same criterion for $R$ and the strict-side claims by regular variation. Alternatively, (3) gives the exact conditional moment
$$\mathbb E[R^p\mid\lambda]=\left(\frac2{\sigma^2}\right)^p\frac{\Gamma(p+1)\Gamma(1+b(\lambda))}{\Gamma(1+b(\lambda)+p)}\frac{\Gamma(k(\lambda)-p)}{\Gamma(k(\lambda))}$$
when $0<p<k(\lambda)$, and infinity otherwise. This completes the proof.

## 3. Consequences for the fitted stretched-exponential duration

The rainfall preprint GhoshDastider--Pal--Pal--Mishra, *Intermittency in rainfall: insights from stochastic resetting*, arXiv:2612.48547v1 (2026), actual equations (1),(4),(6),(8) and Section IV, has wet density
$$f_T(t)=\frac{\beta}{\Gamma(1/\beta)}e^{-t^\beta},\quad t>0,$$
with empirical exponents between zero and one. For $0<\beta<1$, the survival $S(t)=\Gamma(1/\beta,t^\beta)/\Gamma(1/\beta)$ is completely monotone. In fact $e^{-t^\beta}$ is the Laplace transform of the positive stable law of index $\beta$ (classical Bernstein representation, also obtained from the Lévy measure $c_\beta u^{-1-\beta}du$); writing the density as this mixture and integrating from $t$ to infinity gives the survival's mixing measure as the stable mixing law weighted by $\beta/(\Gamma(1/\beta)\lambda)$. Its normalization follows from the density integral, and it is carried by positive rates. Its support bottom is zero, since otherwise the density would be bounded above by a fixed exponential, contrary to $e^{-t^\beta}$. Its mean time is finite because the density has all polynomial moments. Therefore Theorem 1 yields
$$k_0=\frac{2(-a)_+}{\sigma^2},\qquad
C_0=\begin{cases}(2/\sigma^2)^{k_0}/\Gamma(1+k_0),&a<0,\\1,&a\ge0.\end{cases} \tag{6}$$
When $a<0$, the positive moment of order exactly $k_0$ is finite, because (2) is $\int\lambda^{-1}\nu(d\lambda)=\mathbb E T<\infty$. All higher moments diverge. When $a\ge0$, the tail is slowly varying and every positive moment diverges.

Here is an explicit multiplicative equivalent, including the nontrivial power factors, for $0<\beta<1$. Put $y=\log x$, and let $t_y>0$ be the unique solution
$$a^2t_y^2+2\sigma^2\beta t_y^{\beta+1}=y^2.$$
Define
$$\Phi_y(t)=t^\beta+\frac{(y-at)^2}{2\sigma^2t},\qquad
V_y=\frac{a^2}{\sigma^2t_y}+\beta(\beta+1)t_y^{\beta-2}>0.$$
Then
$$\mathbb P(R>x)\sim C_0\frac{y}{\sigma\Gamma(1/\beta)}\frac{t_y^{-1/2-\beta}}{\sqrt{V_y}}\,e^{-\Phi_y(t_y)}. \tag{7}$$
No expansion truncation of the saddle exponent is required.

Indeed the first passage time's defective density (reflection principle or the Brownian hitting transform above) is
$$\frac{y}{\sigma\sqrt{2\pi}\,t^{3/2}}\exp\left[-\frac{(y-at)^2}{2\sigma^2t}\right],\quad t>0.$$
Thus $\mathbb P(M>x)$ is its integral against $S(t)$. The incomplete gamma asymptotic gives $S(t)\sim t^{1-\beta}e^{-t^\beta}/\Gamma(1/\beta)$. The unique saddle is $t_y$, which tends to infinity, and the displayed $V_y=\Phi_y''(t_y)$.

We justify the moving saddle estimate explicitly. Let $A=a^2/(2\sigma^2)$ and put $t=t_yu$. The saddle equation gives the exact decomposition
$$\Phi_y(t_yu)-\Phi_y(t_y)=At_y(u+u^{-1}-2)+t_y^\beta[u^\beta-1+\beta(u^{-1}-1)]. \tag{8}$$
Both bracketed functions are nonnegative and vanish only at $u=1$. Their derivatives there are zero and second derivatives are $2$ and $\beta(\beta+1)$. Let $K_y=2At_y+\beta(\beta+1)t_y^\beta\to\infty$. On a fixed compact neighborhood of $1$, Taylor's theorem gives the quadratic approximation with uniform $O(K_y|u-1|^3)$ and a lower bound $c K_y(u-1)^2$. Outside that neighborhood, if $a\ne0$ the first bracket has coefficient comparable with $K_y$, and if $a=0$ the second does; either is separated from zero on closed subintervals away from $1$ and grows at least a positive multiple of $u^\beta$ at infinity and $1/u$ at zero. This bounds the integrals of any fixed power $u^m$ outside the neighborhood by $O(e^{-c K_y})$ via splitting off a fixed part of the coercive exponential. The actual survival is bounded above by $C(1+t^{1-\beta})e^{-t^\beta}$ for all $t\ge0$ by continuity and its large-$t$ asymptotic. Thus the same argument handles the true prefactor, including the region of small $t$, with powers $u^{-3/2}$ and $u^{-1/2-\beta}$ and at most polynomial $t_y$ factors. On the neighborhood the gamma asymptotic is uniform and rescaling $z=\sqrt{K_y}(u-1)$, dominated by the Gaussian lower bound, gives the factor $\sqrt{2\pi/K_y}$. Since $K_y=t_y^2V_y$, this yields (7) after (1). This argument gives the full equivalent for all signs of $a$, rather than the logarithmic leading scale alone.

At zero log drift, the saddle explicitly equals $t_y=(y^2/(2\sigma^2\beta))^{1/(\beta+1)}$, and (7) reduces to
$$\mathbb P(R>x)\sim\frac{\sqrt{2/(1+\beta)}}{\Gamma(1/\beta)}t_y^{1-\beta}\exp[-(1+\beta)t_y^\beta]. \tag{9}$$
For $a\ne0$, $t_y\sim y/|a|$ and the prefactor in (7) is asymptotic to $C_0t_y^{1-\beta}/\Gamma(1/\beta)$, but one must retain $\Phi_y(t_y)$ for a multiplicative equivalent. In particular for $\beta>1/2$ subleading saddle-exponent terms cannot generally be dropped just because they are of lower order than the leading stretched power of $y$.

## 4. Relation to stationary instantaneous extremes

For a renewal cycle of wet duration $T$ and an independent dry duration $D$ of finite mean, set $m=\mathbb E(T+D)<\infty$. During the dry period take intensity one, as in the normalized model, or zero; either choice gives the same upper tail for $x>1$. The stationary time-occupation tail $F_{\rm occ}(x)$ is by the renewal-reward formula
$$F_{\rm occ}(x)=\frac1m\int_0^\infty S(t)\mathbb P(Y_t>\log x)dt.$$
Conditional mixing and the exponential-time log-Gaussian resolvent give the exact expression
$$F_{\rm occ}(x)=\frac1m\int\frac{x^{-k(\lambda)}}{k(\lambda)d(\lambda)}\nu(d\lambda),\qquad x>1. \tag{10}$$
To check the resolvent, integrating the Gaussian density over an independent exponential time gives on $y>0$ the density $\lambda e^{-k(\lambda)y}/d(\lambda)$ (the Gaussian integral $\int_0^\infty t^{-1/2}e^{-A/t-Bt}dt=\sqrt{\pi/B}e^{-2\sqrt{AB}}$). Integrating over $y>\log x$ and dividing by $\lambda$ in the occupation integral gives (10). In particular if $k_0>0$, the coefficient $1/(k d)$ is bounded and continuous down to the support bottom and hence
$$F_{\rm occ}(x)\sim\frac{\mathbb P(M>x)}{m k_0d_0}
\sim\frac{\mathbb P(R>x)}{m k_0d_0C_0}. \tag{11}$$
This constant-ratio statement does not apply at $k_0=0$; the coefficient is then unbounded at the mixing endpoint. Nevertheless at $k_0=0$ and finite mean cycle, (10) is regularly varying of index zero by applying the same tilted-measure proof to the finite positive measure $\nu(d\lambda)/(k(\lambda)d(\lambda))$: the total mass is at most $\int\lambda^{-1}\nu(d\lambda)=\mathbb ET$, since $\lambda/(kd)=b\sigma^2/(2d)\le1$.

For the purely exponential wet survival $S(t)=e^{-t}$, the stationary upper-tail density for dimensionless intensity $x>1$ is exactly $e^{-k(1)\log x}/(m d(1)x)$. Thus the stationary density exponent in equation (43) of the source, if read literally with its equation (31) unit rate and equation (6) log drift, should be $1+(\sqrt{a^2+2\sigma^2}-a)/\sigma^2$ (not $1+(\sqrt{a^2+\sigma^2}-a)/\sigma^2$). This follows directly from its own Gaussian integral (37), without the accumulated-rain result. We give this correction separately and do not claim novelty for the exponential-time resolvent.

## 5. Single-largest-episode calendar accumulation

Assume $k_0=0$ and finite mean cycle time $m$. Take iid independent-cycle copies $(T_i,D_i,B^{(i)})$, with dry durations having a light tail in the sense that $D_i$ has any positive finite moment; in particular the fitted stretched-exponential dry duration in the source satisfies this. Let $Q_i=R_i+D_i$ be the dimensionless reward of a full cycle when dry intensity is one; for dry intensity zero use $Q_i=R_i$. Since $R$ has a slowly varying tail, so does $Q$, and $\mathbb P(Q>x)\sim\mathbb P(R>x)$: the lower bound is immediate, and for fixed $0<c<1$ the upper bound uses $\mathbb P(R>cx)+\mathbb P(D>(1-c)x)$, the latter negligible by Markov and slow variation. Define $\bar F(x)=\mathbb P(R>x)$.

Let $A(t)$ be the total accumulated dimensionless intensity on calendar interval $[0,t]$ starting at a fresh wet spell. Let $L(t)$ denote the largest accumulated wet-spell amount within that observation window, including the observed part of the final wet spell. Then
$$\frac{A(t)}{L(t)}\longrightarrow1\quad\text{in probability},\qquad
\frac{t}{m}\bar F(A(t))\Rightarrow\mathrm{Exp}(1). \tag{12}$$
Also $(t/m)\bar F(L(t))\Rightarrow\mathrm{Exp}(1)$. The denominator is positive almost surely for $t>0$ under the fresh start. These results use no independence of the per-cycle reward and the cycle duration.

Here is the iid slow-tail argument underlying (12). For positive iid rewards $R_i$ of continuous distribution and slowly varying tail, let $S_N=\sum_{i\le N}R_i$, $M_N=\max_{i\le N}R_i$. The variable $N\bar F(M_N)$ converges in law to an exponential of mean one by the probability integral transform. Karamata's theorem gives $\mathbb E[R\mathbf1_{R\le x}]=\int_0^x\bar F(u)du-x\bar F(x)=o(x\bar F(x))$. Conditional on $M_N=x$ and its unique index, the other variables are independent with the law conditioned on $R\le x$. Consequently the conditional expected ratio $(S_N-M_N)/M_N$ is $(N-1)o(\bar F(x))/(1-\bar F(x))$. This tends to zero in probability at $x=M_N$ since $M_N\to\infty$ and $N\bar F(M_N)$ is tight. Conditional Markov, truncating the bound at one, proves $S_N/M_N\to1$ in probability (Darling's classical slow-tail maximum-dominance phenomenon). Continuity of the law of $R$ follows already from the beta-gamma mixture (3). Slow variation and this ratio give $\bar F(S_N)/\bar F(M_N)\to1$ in probability by a fixed-multiplier sandwich.

Now let $N(t)$ be the number of completed renewal cycles. The elementary renewal strong law gives $N(t)/(t/m)\to1$ almost surely. Fix $0<\epsilon<1$, define deterministic integers $n_-=\lfloor(1-\epsilon)t/m\rfloor$, $n_+=\lceil(1+\epsilon)t/m\rceil+1$. With probability tending to one, $n_-\le N(t)<N(t)+1\le n_+$. On this event
$$M_{n_-}\le L(t)\le M_{n_+},\qquad
L(t)\le A(t)\le S_{n_+}+\sum_{i\le n_+}D_i.$$
If $M_{n_+}=M_{n_-}$, the largest wet spell is among the completed ones and $L(t)=M_{n_+}$. The probability of inequality of the deterministic maxima is exactly $(n_+-n_-)/n_+$ by exchangeability and continuity. On the order-$t$ deterministic range, the dry contribution divided by $M_{n_+}$ tends to zero in probability: $\sum D_i=O_P(n_+)$ by finite mean, and $M_N/N\to\infty$ in probability since $N\bar F(KN)\to\infty$ for every fixed $K>0$ and hence $\mathbb P(M_N\le KN)\le e^{-N\bar F(KN)}\to0$. Using iid maximum dominance and then letting $\epsilon\downarrow0$ proves the ratio in (12).

Finally, for the tail transform, on the renewal sandwich event the monotone function $\bar F$ gives
$$\frac tm\bar F(M_{n_+})\le\frac tm\bar F(L(t))\le\frac tm\bar F(M_{n_-}).$$
The limiting lower and upper variables have laws $\mathrm{Exp}(1)/(1+\epsilon)$ and $\mathrm{Exp}(1)/(1-\epsilon)$ respectively. Let $\epsilon\downarrow0$ in the distribution-function bounds. This gives the limit for $L(t)$, and the ratio and slow variation give the limit for $A(t)$. Thus long observations in the source's empirical range $0<\beta<1$ and nonnegative log drift exhibit a mathematically precise one-spell-dominance law, despite iid wet and dry regeneration.

## 6. Scope and references

The source paper computes instantaneous time-dependent and stationary rainfall intensity, including moment conditions and tail scales; it does not identify the total wet-spell integral tail, its constant ratio to the peak, or calendar single-spell dominance. Classical ingredients here include Yor's exponential-duration beta-gamma identity, the Brownian hitting transform, Bernstein's positive stable Laplace representation, Karamata's theorem and Darling's maximum-dominance theorem. Dufresne (2007) also gives exact finite linear combinations of exponential-horizon accumulated annuity tails (Theorem 4.5); the result here is a uniform bottom-of-support tail relation for arbitrary probability mixtures and its consequences for the source resetting model. There is no claim of a new exponential-horizon identity or general slow-tail summation theorem. The measured weather records, finite sample bias and physical validity of this idealization are not investigated.

- Joya GhoshDastider, D. Pal, Arnab Pal and Pankaj Kumar Mishra, *Intermittency in rainfall: insights from stochastic resetting*, arXiv:2612.48547v1 (2026), https://arxiv.org/html/2612.48547v1.
- D. Dufresne, *Stochastic life annuities*, North American Actuarial Journal 11(1), 136--157 (2007), Theorem 2.1 (Yor), Eq. (2.2), and Theorem 4.5; author PDF https://www.ozdaniel.com/A/DufresneStochLifeAnn2007.pdf.
- M. Yor, *On some exponential functionals of Brownian motion*, Advances in Applied Probability 24 (1992), 509--531.
- D. A. Darling, *The influence of the maximum term in the addition of independent random variables*, Transactions of the American Mathematical Society 73 (1952), 95--107.
