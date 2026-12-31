# Exact iid-oracle fractional entropy constants for the linear Langevin last iterate

## Abstract

For additive independent-noise linear stochastic-gradient Langevin dynamics, the last-iterate minimax relative entropy has a third-moment transition. In the fractional phase, allowing different oracle laws at different steps can improve the adversarial constant because each error is attenuated by a different linear drift weight. We now determine the exact constants when a **single iid** centered oracle law must be used at every step, including nonzero strictly convex quadratic drift. The limiting constants are explicit one-variable optimizations of the exponential drift weights, with closed forms in two attenuation regimes. The reverse constant changes at $p\theta T=1$ and the forward constant at an explicit root of $(p-2)(u-1)=p\log u$. Sparse symmetric ternary iid oracles attain the sharp limits. The upper proof refines the rare-tail sum argument to retain the individual shift amplitudes, and the lower reverse argument uses a conditional Gaussian information-density bound so that many closely spaced possible attenuated shifts are treated collectively. These are actual last-marginal laws for the linear Euler comparison, not path-space bounds or general nonlinear state-dependent statements.

## 1. Statement and relation to the companion results

Fix dimension $d\ge1$, time horizon $T>0$, drift parameter $\theta\ge0$, inverse temperature $\beta>0$ and oracle moment bound $M>0$. For step size $\lambda\downarrow0$ let $n\lambda\to T$, and start both chains from the same deterministic point:
$$
Y_{j+1}=(1-\theta\lambda)Y_j+\sqrt{2\lambda/\beta}G_{j+1},\qquad
\widehat Y_{j+1}=(1-\theta\lambda)\widehat Y_j-\lambda Z_{j+1}+\sqrt{2\lambda/\beta}G'_{j+1}.
$$
All Gaussian vectors are standard; the oracle vectors $Z_j$ are iid centered, independent of the Gaussians, with $\mathbb E|Z_j|^p\le M$. The single common oracle law may vary with $\lambda$ in the minimax problem, but not with $j$ within one run. We compare the distributions of $\widehat Y_n$ and $Y_n$, not a diffusion or stationary target.

Set
$$
w_j=(1-\theta\lambda)^{n-j},\qquad s_\lambda=\frac{2\lambda}{\beta}\sum_jw_j^2,\qquad
m=M(\lambda/\sqrt{s_\lambda})^p,\quad B=nm,\quad L=\log(1/B).
$$
After subtracting the common deterministic mean and rescaling by $\sqrt{s_\lambda}$, the Euler law is $G\sim N(0,I_d)$ and the SGLD law is $G+S$ with
$$
S=\sum_jX_j,\qquad X_j=w_j U_j,\qquad U_j=-\lambda Z_j/\sqrt{s_\lambda}.
$$
Here the $U_j$ are iid centered with $\mathbb E|U_j|^p\le m$. Conversely every such iid normalized law gives an admissible oracle. Let $\mathcal F_{\rm iid},\mathcal R_{\rm iid}$ be the suprema over these iid laws of the two divergences.

Write $h=\theta T\ge0$ and define
$$
k_h=\frac{1-e^{-2h}}{2h}\quad(h>0),\qquad k_0=1.
$$
For $p>2$, set
$$
H_F(p,h)=\sup_{u>1}u^{-p/2}\int_0^1(u e^{-2h t}-1)_+\,dt,\tag{1}
$$
and for $p\ge2$ set
$$
H_R(p,h)=\sup_{u>1}u^{-p/2}\int_0^1\mathbf1_{\{u e^{-2h t}>1\}}\,dt.\tag{2}
$$

**Theorem 1.** For $2<p<3$,
$$
\mathcal F_{\rm iid}\sim 2^{-p/2}H_F(p,h)\,B L^{1-p/2}.
\tag{3}
$$
For $2\le p<3$,
$$
\mathcal R_{\rm iid}\sim 2^{-p/2}H_R(p,h)\,B L^{-p/2}.
\tag{4}
$$
All suprema are actual last-iterate minimax quantities. Formula (2) is explicitly
$$
H_R(p,h)=
\begin{cases}
e^{-ph},&0\le ph\le1,\\[2mm]
1/(eph),&ph\ge1.
\end{cases}\tag{5}
$$
At the common endpoint the branches agree. For the forward formula let $u_p>1$ be the unique nontrivial root of
$$(p-2)(u_p-1)=p\log u_p.$$
Then the maximizing $u$ in (1) is
$$
u_*=
\begin{cases}
\dfrac{p}{(p-2)k_h},& 2h\le\log u_p,\\[2mm]
u_p,&2h\ge\log u_p,
\end{cases}\tag{6}
$$
where the formulas coincide at equality. When $h=0$, (1) gives $H_F(p,0)=(2/(p-2))((p-2)/p)^{p/2}$ and (2) gives one, recovering the flat-drift constants.

For completeness the previous companion independent-array theorem already yields the upper Gaussian-phase law at $p\ge3$ and the following matching iid lower by taking raw oracle $\pm M^{1/p}e$ along any fixed unit vector with equal probabilities:
$$
\mathcal F_{\rm iid}\sim\mathcal R_{\rm iid}\sim \frac{\beta^2 M^{4/p}}{16}\lambda^2,\qquad p\ge3.
\tag{7}
$$
Indeed after linear weighting those iid increments are exactly the matching aligned independent Rademacher inputs of that theorem. At $p=2$ the previous forward supremum is exact $\mathcal F_{\rm iid}=\tfrac12 m\sum_jw_j^2$: the upper bound is the total variance budget divided by two, and the lower follows by sending a common ternary shift amplitude to infinity, with a total input entropy tending to zero for each finite $n$. Thus (3)--(6) close the remaining fractional iid linear-drift case. No independence relaxation is claimed.

Our source is Lytras, [arXiv:2612.48437v1](https://arxiv.org/abs/2612.48437v1), Lemma 5.1 Eq. (3), Corollary 8.1 and §8 (fourth-moment Gaussian convolution and SGLD); adjacent Gaussian-structure work includes Das--Nagaraj--Raj, COLT 2023 [PMLR195](https://proceedings.mlr.press/v195/das23b.html), and classical linear SGLD covariance inflation in Nemeth--Fearnhead, [DOI 10.1080/01621459.2020.1847120](https://doi.org/10.1080/01621459.2020.1847120). The two earlier companion results establish the exact fractional-moment single-shift information constants and the independent-array third-moment phase transition, respectively. The present refinement has the iid nonzero-drift constraint and exact attenuation-dependent fractional constants; it does not claim novelty for the linear covariance calculation or generic SGLD last-iterate convergence.

## 2. Reduction to individual weighted shifts

Throughout this section $2\le p<3$. Put $A=m\sum_jw_j^p\asymp B\asymp\lambda^{p-1}$, and $V=m^{2/p}\sum_jw_j^2\asymp\lambda$. The weights are uniformly bounded above and away from zero since $\theta,T$ are fixed, and $\max_j mw_j^p=O(\lambda^p)$.

Choose $R=\sqrt{cL}$ with fixed $0<c<2/(p-1)-1$. The independent-array rare-tail lemma in Section 2 of the last-iterate companion applies to these budgets (using $\log(1/A)=L+O(1)$) and gives
$$
\mathbb E[|S|^p\mathbf1_{\{|S|>R\}}]\le(1+o(1))A. \tag{8}
$$
Set $q=\mathbb P(|S|>R)$ and use the central/tail density ratios $f_0,f_1$ relative to the Gaussian $\phi$. As in both companions, replace the full ratio $(1-q)f_0+q f_1$ by $g=1-q+q f_1$. The central chi-square bound is $O(A^2 R^{2-2p}+ e^{R^2} V^2)=O(B^{1+\eta})$ for some $\eta>0$. The forward and reverse entropy replacement arguments then give an error $o(BL^{-p/2})$ in both directions, uniformly over input laws. These facts use only independence and the budgets, not the common iid restriction.

For the sharper weighted upper bounds we need two refinements. Denote
$$F_L(v)=(|v|^2/2-L)_+.$$
We claim
$$
\mathbb E F_L(S)\le \sum_j\mathbb E F_L(X_j)+o(BL^{1-p/2}),\tag{9}
$$
and for each fixed $0<\gamma<1$,
$$
\mathbb P(|S|>\sqrt{(2-\gamma)L})
\le\sum_j\mathbb P(|X_j|>\sqrt{(2-2\gamma)L})+o(BL^{-p/2}).\tag{10}
$$

Here are detailed uniform estimates. With the prior rare-tail argument's truncation $b=R/(KL)$ for a sufficiently large fixed $K$, define $S_b$ as the sum of increments of norm exceeding $b$ and $S_c$ as the sum of those at most $b$. Let $E$ be the event of at least one large increment, $N_b$ their count, and $\delta=\sum_j\mathbb P(|X_j|>b)\le A b^{-p}=o(1)$. Independence, centering and the moment bounds give
$$
\mathbb E|S_b|^2\le A b^{2-p}+A^2b^{2-2p},\qquad
\mathbb E[|S_c|^2\mathbf1_E]\le \delta\big[V+(Ab^{1-p})^2\big].
\tag{11}
$$
For the second inequality, sum over the event that a specific increment is large; on that event the corresponding small component is zero and all other small components are independent of it. The variance plus squared mean of any omitted-index small sum is bounded by the bracket. Also
$$
\mathbb P(N_b\ge2)\le\delta^2/2,\qquad
\mathbb E[|S_b|^2\mathbf1_{\{N_b\ge2\}}]\le C\delta A b^{2-p}. \tag{12}
$$
For the moment, apply $|\sum B_j|^2\le N_b\sum |B_j|^2$ to the large components and condition on each nonzero $B_j$. The remaining count $N_{b,-j}$ is independent, and
$\mathbb E[(1+N_{b,-j})\mathbf1_{\{N_{b,-j}\ge1\}}]\le 2\delta$
by Markov and its mean bound. This proves (12). Finally, the small-only Bernstein estimate in the prior lemma gives $\mathbb E[|S_c|^p\mathbf1_{\{|S_c|>R\}}]=o(A)$, with any required fixed power margin by increasing $K$.

On $E$ use $|F_L(S_b+S_c)-F_L(S_b)|\le |S_b||S_c|+|S_c|^2/2$. Its expectation there is $o(BL^{1-p/2})$ by (11), Cauchy--Schwarz and $V=O(\lambda)$, since $b,b^{-1}$ have only powers of $L$ and every extra factor $\sqrt V$ or $A$ dominates such powers. Explicitly the leading product bound is $O(A b^{1-p}\sqrt V+A^2b^{2-2p})$, and $\mathbb E|S_c|^2\mathbf1_E=O(A b^{-p}(V+A^2 b^{2-2p}))$; each is little-oh of the required scale. If $N_b\ge2$ then $F_L(S_b)\le|S_b|^2/2$, negligible by (12). If $N_b=1$, $F_L(S_b)$ equals the corresponding $F_L(X_j)$, and these contributions are bounded by the sum on the right of (9). On $E^c$, $S=S_c$ and $F_L(S_c)\le |S_c|^p(2L)^{1-p/2}/2$ on its nonzero set $|S_c|>\sqrt{2L}>R$ (reduce $c$ if needed); the small-only bound completes (9).

For (10), on $E$ with $N_b=1$ either the sole large component exceeds $\sqrt{(2-2\gamma)L}$ or the small sum has norm at least $c_\gamma\sqrt L$ by the triangle inequality. The probability of the latter is bounded by $\mathbb E|S_c|^2\mathbf1_E/(c_\gamma^2 L)=o(BL^{-p/2})$ from (11). The multiple-large event probability is negligible by (12), and the small-only probability is $o(A)L^{-p/2}$ by its moment bound. This proves (10).

## 3. Forward upper constant

For $2<p<3$, convexity bounds the forward proxy entropy by averaging rare single-shift mixture divergences. The same estimate used in the companions gives
$$
D(g\phi\|\phi)
\le \mathbb E\!\left[\mathbf1_{\{|S|>R\}}(|S|^2/2-\log(1/q))_+\right]
+C\mathbb E[|S|\mathbf1_{\{|S|>R\}}]+Cq.
$$
Since $q\le(1+o(1))A/R^p$, we have $\log(1/q)\ge L$ for small $\lambda$; the last two terms are $o(BL^{1-p/2})$ by (8). By the central replacement and (9),
$$
D(G+S\|G)\le\sum_j\mathbb E F_L(w_j U_j)+o(BL^{1-p/2}).
$$
The common-law restriction now matters:
$$
\sum_j\mathbb EF_L(w_j U_j)
=\mathbb E\sum_j F_L(w_j U)
\le m\sup_{a>0}\frac{\sum_j(w_j^2 a^2/2-L)_+}{a^p},
$$
where $U$ is one draw of the common iid law. With $a^2=2Lu$ the upper bound equals
$$
2^{-p/2}B L^{1-p/2}
\sup_{u>1}\frac{1}{n}\sum_j\frac{(w_j^2 u-1)_+}{u^{p/2}}. \tag{13}
$$
The suprema on the right converge to (1). Indeed on compact $u$ intervals the Riemann sums converge uniformly, by continuity and uniform Lipschitz bounds in $u$ for these weighted functions, and the tails are uniformly at most $u^{1-p/2}\to0$ as $u\to\infty$. This proves the upper constant in (3).

## 4. Forward iid lower constant

Fix $u>1$ and use the common centered ternary law $U=\pm a e$ with probabilities $r/2$ each, and zero otherwise, where $a=\sqrt{2Lu}$, $r=m/a^p$, and $e$ is a unit vector. It satisfies the moment bound exactly. Set $J=\{j:w_j^2 u>1\}$ and $n_J=|J|$. For all fixed $u>1$, the limiting fraction $n_J/n$ is strictly positive, because the largest weights tend to one. For $\theta=0$ all weights equal one; for $\theta>0$ the boundary has zero Lebesgue measure and Riemann convergence applies.

Let $E_J$ be the event that exactly one oracle is nonzero and it occurs at an index in $J$. Its probability is $\alpha=n_J r(1-r)^{n-1}$, so $\log(1/\alpha)=L+O(\log L)$. Conditional on $E_J$, the final shift is uniformly distributed among the signed weighted amplitudes $\pm w_j a e$, $j\in J$. The Gaussian-channel chain identity yields
$$ D(\mathcal L(G+S\mid E_J)\|\phi)=\tfrac12\mathbb E[|S|^2\mid E_J]-I(S;G+S\mid E_J).$$
The conditional mutual information is $O(\log L)$, by Gaussian maximal entropy: the shift is confined to the line $e$, with second moment at most $a^2=O(L)$, so its information through unit Gaussian noise is at most $\tfrac12\log(1+a^2)$. The unconditional entropy chain identity with the binary event gives
$$
D(G+S\|\phi)\ge \alpha D(\mathcal L(G+S\mid E_J)\|\phi)-H_{\rm bin}(\alpha).
$$
Here $H_{\rm bin}(\alpha)=\alpha[\log(1/\alpha)+1+O(\alpha)]$. Since $nr=B/a^p\to0$, we obtain
$$
D(G+S\|\phi)\ge
r(1-r)^{n-1}\sum_{j\in J}(w_j^2 a^2/2-L)-O(\alpha\log L).
$$
Dividing by $2^{-p/2}B L^{1-p/2}$ and taking the limit gives the value of the function in (1) at $u$. Maximizing over $u>1$ proves (3).

## 5. Reverse upper constant

Fix $0<\gamma<1$. For rare single shifts of norm $a$ with $a^2\le(2-\gamma)L$, the reverse proxy estimate from the earlier companions is $O(q e^{-c_\gamma L})$. It follows directly by tilting in the inequality
$$
\mathbb E_\phi\log(1+x)\ge \frac{q}{1-q}\mathbb E_{N(a,1)}(1+x)^{-1},
\quad x=\frac{q}{1-q}e^{aZ-a^2/2},
$$
and the tilted log mean is at most $-\gamma L/2+O(1)$ while the variance is at most $2L$. For larger shifts the reverse divergence is at most $-\log(1-q)=q(1+o(1))$. Averaging the tail and using the central replacement gives
$$
D(G\|G+S)\le(1+o(1))\mathbb P(|S|>\sqrt{(2-\gamma)L})+o(BL^{-p/2}).
$$
Applying (10) and the iid constraint,
$$
\begin{aligned}
D(G\|G+S)
&\le (1+o(1))m\sup_{a>0}\frac{\sum_j\mathbf1_{\{w_j^2 a^2>(2-2\gamma)L\}}}{a^p}
+o(BL^{-p/2})\\
&=(1+o(1))B[(2-2\gamma)L]^{-p/2}
\sup_{u>1}u^{-p/2}\frac1n\#\{j:w_j^2u>1\}
+o(BL^{-p/2}).
\end{aligned}\tag{14}
$$
For $\theta>0$, the empirical distribution functions of $-\log w_j^2$ converge uniformly to the uniform law on $[0,2h]$: at finite grid they are equally spaced points with range converging to this interval, and direct counting gives the uniform convergence. Hence the count fractions in (14) converge uniformly in $u$, and the weighted suprema converge to (2). For $\theta=0$ the count fraction is exactly one for $u>1$, so the same assertion follows directly. Let $\gamma\downarrow0$ in (14) for the upper constant in (4).

## 6. Reverse iid lower constant: grouping many attenuated shifts

Use the same ternary iid law as in Section 4. Fix $u>1$ and $\gamma>0$ small enough that the limiting fraction of the high set
$$J_H=\{j:w_j^2 u>1+\gamma\}$$
is positive. Let $E_H$ be the event of exactly one nonzero oracle, at an index in $J_H$. Set $p_H=\mathbb P(E_H)=|J_H|r(1-r)^{n-1}$, $p_0=(1-r)^n$, and $Q=nr=B/a^p$. Then $p_H\asymp Q$, $\log(1/p_H)=L+O(\log L)$, $p_0=1-Q+O(Q^2)$, and $Q\to0$.

Let $P_H$ denote the conditional output law on $E_H$, with ratio $f_H$ relative to $\phi$; let $P_R$ denote the remainder conditional output and $f_R$ its ratio (if the remainder mass is zero its term is omitted). The full ratio is
$$p_0+p_H f_H+(1-p_0-p_H)f_R.$$
Using $\log(1+x+y)\le\log(1+x)+\log(1+y)$ for nonnegative $x,y$, the contribution of the remainder to the Gaussian expectation of the log, after factoring out $p_0$, is at most $(1-p_0-p_H)/p_0$. We show the high term is negligible relative to its own mass:
$$
\mathbb E_\phi\log(1+(p_H/p_0)f_H)=o(p_H). \tag{15}
$$
This requires treating the high shifts as **one mixture**, not as $|J_H|$ individually weighted events.

To prove (15), under the conditional high-event joint model write $Y=S+G$, with $S$ distributed among the high signed amplitudes. For its information density
$$i(S;Y)=\log\frac{\phi(Y-S)}{P_H(Y)},$$
we have $\mathbb E i=I(S;Y)\le\tfrac12\log(1+a^2)=O(\log L)$, again from the line-supported Gaussian channel. Also $\mathbb E e^{-i}=1$, by integrating the joint density, which implies $\mathbb E i_-\le1$ by exponential Markov and tail integration. Thus $\mathbb E i_+=O(\log L)$ and $i_+/L\to0$ in probability. The high-shift property gives $|S|^2/2>(1+\gamma)L$, and $S\cdot G=O_{\mathbb P}(\sqrt L)$. Consequently
$$
\begin{aligned}
\log\big[(p_H/p_0) f_H(Y)\big]
&=\log(p_H/p_0)+|S|^2/2+S\cdot G-i(S;Y)\\
&\ge\gamma L-O(\log L)-O_{\mathbb P}(\sqrt L)-i_+(S;Y)
\longrightarrow+\infty
\end{aligned}
$$
in probability under $P_H$. A change of measure gives
$$
\mathbb E_\phi\log(1+(p_H/p_0)f_H)
=\frac{p_H}{p_0}\mathbb E_{P_H}
\frac{\log(1+(p_H/p_0)f_H)}{(p_H/p_0) f_H}.
$$
The last ratio is between zero and one and tends to zero in probability, so its expectation tends to zero. This proves (15), without a packing or separation assumption on the possible attenuated amplitudes.

It now follows that
$$
D(G\|G+S)\ge-\log p_0-\frac{1-p_0-p_H}{p_0}-o(p_H)=p_H+O(Q^2)-o(p_H).
$$
Therefore the normalized lower constant at this $u,\gamma$ is
$$
u^{-p/2}\int_0^1\mathbf1_{\{u e^{-2h t}>1+\gamma\}}\,dt.
$$
Let $\gamma\downarrow0$ for each fixed $u>1$ using monotone convergence, and then take the supremum. This proves (4) with no hidden time-inhomogeneous oracle choice.

## 7. Exact evaluation of the attenuation functions

For $h>0$, the indicator integral in (2) is $\min(1,\log u/(2h))$. On $1<u<e^{2h}$ the function to maximize is $(\log u)u^{-p/2}/(2h)$, with unconstrained maximum at $\log u=2/p$. On $u\ge e^{2h}$ it is $u^{-p/2}$, decreasing. Comparing the two regimes gives (5), including their junction. For $h=0$, the integral is one for every $u>1$ and the supremum equals one.

For $h>0$, the positive-part integral in (1) is
$$
\int_0^1(u e^{-2ht}-1)_+\,dt=
\begin{cases}
(u-1-\log u)/(2h), &1<u\le e^{2h},\\
k_h u-1,&u\ge e^{2h}.
\end{cases}
$$
The two pieces and their first derivatives match at the junction. On the first interval the sign of the derivative after multiplication by the positive factor $2h u^{1+p/2}$ is
$$u-1-\frac p2(u-1-\log u)
=\frac12[p\log u-(p-2)(u-1)].$$
The bracket is zero at $u=1$, initially positive and then strictly decreases after its unique derivative maximum; it has a unique other root $u_p>1$ because the linear term dominates as $u\to\infty$. Thus the partial branch rises until $u_p$ and falls afterward. On the full branch the derivative changes sign once at $u=p/[(p-2)k_h]$. Matching derivatives at $e^{2h}$ shows that the global maximum lies on the branch whose unconstrained maximum is in its interval, proving (6). When $h=0$ the whole integral is $u-1$, so maximizing gives $u=p/(p-2)$ directly. This completes all formulas.

## 8. Scope

The constants above apply to fixed horizon, fixed dimension and scalar linear drift, with centered iid additive oracle noise. Both the common-law optimization and the possible dependence of that law on step size are essential. We do not infer a sharp KL rate for a nonlinear or discontinuous state-dependent oracle, a general anisotropic drift matrix, a stationary or infinite-horizon limit taken before the step-size limit, or comparison with the continuous Langevin diffusion. The third-moment boundary and independent-array theorem in the companion are antecedents; the distinct additional result is the exact iid fractional attenuation-dependent final-marginal constants and their two explicit regimes.
