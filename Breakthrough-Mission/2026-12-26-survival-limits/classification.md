# All scaling limits of critical Derrida–Retaux survival

**26 December 2026. Session 5. Proposed theorem and proof.**

## Observable and result

Fix an integer $m\ge2$, write $a=m-1$, and pool $m$ independent copies of $X_j$ to form $X_{j+1}=(\sum X_j^{(i)}-1)^+$. Let $X_0$ be any nonconstant nonnegative integer law with $a\mathbb E[X_0m^{X_0}]=\mathbb E[m^{X_0}]<\infty$. Put

$$
 f_j(k)=m^k\Pr(X_j=k),\quad p_j=f_j(0),\quad q_j=1-p_j,\quad
 g_j=\sum_k f_j(k),\quad h_j=g_j-1,\quad P_n=\prod_{j<n}g_j^a.
$$

We record survival in time windows, retaining even spikes whose width is negligible compared with the observation scale $N$. Our data and observable are
$$
 \pi_N=\frac1{Z_N}\sum_{k\ge1}(ak-1)f_0(k)\ell_k(1/N)\,\delta_{k/N},
 \qquad \sigma_N=a^2 N\sum_{j\ge1} q_j\delta_{j/N},
$$
where $\ell_k(u)=1-(1+k(1-e^{-u}))e^{-ku}$ and $Z_N$ normalizes to mass one. Use weak convergence on the compact space $[0,\infty]$ for the former, vague convergence on $(0,\infty)$ for the latter. Throughout, $N\to\infty$ along arbitrary subsequences.

**Theorem 1.** The following three convergences are equivalent, without any tail regularity hypothesis.

1. $\pi_N\to\pi$.
2. $P_{\lfloor Nt\rfloor}/P_N$ converges locally uniformly for $0<t<\infty$.
3. $\sigma_N\to\sigma$.

There is a universal homeomorphism $\Phi$ from **all** probabilities $\pi$ on $[0,\infty]$ onto the set of possible limits $\sigma$, given by the boundary problem below. The map is independent of $m$. For each fixed $m$, **one initial law attains the whole set** along subsequences. Thus observing survival over all positive time windows determines the limiting weighted distribution of initial sizes, even for oscillatory laws and even when mass escapes at either end. We do not recover the original unscaled law.

Write $L(x)=1-(1+x)e^{-x}$, $L(\infty)=1$ and
$$
 A(s)=\int\frac{L(sx)}{L(x)}\,\pi(dx),\qquad s>0.
$$
Ratios at zero and infinity are $s^2$ and $1$. The limiting quantities are
$$
 B(t)=\lim Z_N P_{\lfloor Nt\rfloor},\qquad
 H=(\log B)',\qquad \Phi(\pi)=\tfrac12H^2\,dt-dH .
 \tag{1}
$$
The first convergence is locally uniform and $aN h_{\lfloor Nt\rfloor}\to H$ in local $L^1$. The positive locally absolutely continuous function $B$ and the responses $D(t,s)$ obey
$$
 \min(1,t^2)\lesssim B(t)\lesssim\max(1,t^2),\quad
 0\le H\le C/t,\quad 0\le D\le s,\quad
 D_t=HD+(D^2-s^2)/2 ,
 \tag{2}
$$
$$
 J=D_s-sD_{ss},\qquad e^{-2st}A(s)\le J(t,s)/B(t)\le e^{st}A(s).
 \tag{3}
$$
Here $D$ is locally absolutely continuous in time, smooth and convex in $s$ with $0\le D_s\le1$. These conditions determine the solution uniquely.

**Theorem 2.** With $b=(\int L(x)^{-1}\pi(dx))^{-1}$, interpreted as zero for divergent integral, there is a nonnegative locally integrable function $g$ such that on the open half-line
$$
 \Phi(\pi)(dx)=\frac{b}{x L(x)}\,\pi(dx)+g(x)\,dx .
 \tag{4}
$$
The possible singular parts are **exactly** the positive singular measures $\omega$ on $(0,\infty)$ with $\int x\,\omega(dx)\le1$, including the zero measure. In particular $\sigma\{r\}\le1/r$ for every $r>0$, with equality precisely for $\pi=\delta_r$. In original variables this implies, for every law in Theorem 1,
$$
 \lim_{\epsilon\downarrow0}\limsup_{N\to\infty}
 a^2N\sum_{|j/N-r|<\epsilon}q_j\le 1/r .
$$
One universal law attains equality for every $r$ by the open-set lower bound on its appropriate subsequences. For the upper bound extract a convergent subsequence along shrinking windows and bound by each fixed closed window before shrinking. These statements control total survival in a burst. They do not specify a one-generation local limit.

## Uniform control before taking limits

Set $M_j(x)=\sum f_j(k)x^k$, $W_j=axM'_j-M_j$, $\Delta_j=-W_j-x(1-x)W'_j$. The recursion
$$
 M_{j+1}=p_j^m+(M_j^m-p_j^m)/(mx)
$$
propagates $W_j(1)=0$. Jensen under $f_j/g_j$ gives $g_j\le m^{1/a}$ and $M_j(x)\ge g_j x^{1/a}$ for $0<x<1$. We have
$$
 \Delta_j(e^{-u})=\sum_{k\ge1}(ak-1)f_j(k)\ell_k(u)\le p_j\le1 .
$$
The positive-index weights sum to $p_j$. For $m=2$ the exceptional constant law at 1 was excluded. Thus $Z_N=\Delta_0(e^{-1/N})>0$. Differentiation gives
$$
 \Delta_{j+1}=\frac{M_j^a}x\left(\Delta_j-\frac{1-x}{M_j}W_j^2\right).
$$
Since $(1-x^k)^2\le2\ell_k(-\log x)$ by the arithmetic-geometric mean inequality on $1,x,\ldots,x^{2k-1}$, Cauchy–Schwarz gives $W_j^2\le2p_j\Delta_j$. For $1/2<x<1$,
$$
 (2x-1)^jP_j\Delta_0(x)\le\Delta_j(x)\le x^{-j}P_j\Delta_0(x).
 \tag{5}
$$
This uses the defect method of [Chen et al., (29) and Lemma 7](https://arxiv.org/pdf/1705.04787#page=16). See also [Chen and Shi, Lemma 5.1](https://arxiv.org/pdf/2006.06140#page=20).

We claim $P_n Z_n\asymp1$ and $h_n=O(1/n)$. The upper bound follows immediately from (5). Since $\ell'_k(u)=k(k+1)(1-e^{-u})e^{-ku}$, $\ell_k(u)/u^2$ decreases. Hence $Z_l/Z_n\le(n/l)^2$ when $l\le n$. Put $l=\lfloor n/2\rfloor$, $n\ge4$. If $P_n/P_l\ge9$ then $P_n Z_n\ge(36/25)P_lZ_l$.

Otherwise $\sum_{i=l}^{n-1} h_i\le C$. The recursion gives $h_{j+1}\le h_j+C h_j^2$ and hence $h_{n-i}\ge h_n/(1+C i h_n)$ by taking reciprocals. Summing shows $n h_n\le C'$ in this case. As $a q_n\le h_n$, $p_n\to1$ along these indices and $\sum_{1\le k\le cn}(ak-1)f_n(k)\le acn(h_n+q_n)\le1/4$ for a small fixed $c>0$. At least half the weight is above $cn$, where $\ell_k(1/n)\ge L(c)>0$. Now (5) gives $P_nZ_n\ge L(c)/(2e)$. Iterating the two cases gives a positive lower bound, even a law-independent liminf for fixed $m$ since the first case amplifies. Thus the half-interval ratios are bounded everywhere and the same summation gives $h_n=O(1/n)$ throughout.

Finally $h_{j+1}-h_j\le C h_j^2-(a/m)q_j$ by the exact recursion, so $\sum_{j\ge n}q_j=O(1/n)$. This controls rare large jumps.

## Compactness and the initial signature

Let $j=\lfloor Nt\rfloor$, $x=e^{-s/N}$ and set
$$
 B_N=Z_N P_j,\quad H_N=aN h_j,\quad D_N=aN(e^{s/(aN)}M_j(x)-g_j).
$$
On compact positive time intervals $B_N$ is bounded above and below by the comparison just proved and is equicontinuous up to vanishing mesh errors. $H_N$ is bounded with bounded variation since its upward steps are $O(1/N)$. The centered transform is convex, vanishes with its derivative at $s=0$, and is bounded by $s+O_s(1/N)$ there on bounded frequency ranges. On compact positive frequency intervals its derivatives of all positive orders are bounded by the tilted first moment and exponential damping. Direct expansion of the centered recursion gives
$$
 D_N(t+1/N,s)-D_N(t,s)
 =N^{-1}(H_N D_N+(D_N^2-s^2)/2)+O(N^{-2}).
$$
Indeed $F_j(u)=e^{u/a}M_j(e^{-u})$ satisfies $F_{j+1}=F_j^m/m+p_j^m(e^{u/a}-e^{mu/a}/m)$. The bracket minus $a/m$ starts with $-u^2/(2a)$ and $q_j=O(1/N)$ here.

Extract locally uniform limits $B,D$, local $L^1$ limits $H$, weak limits $\pi$ and vague limits $\sigma$. Derivatives in positive $s$ converge locally uniformly as well, by finite differences and the higher derivative bounds. Integrating the increments for $\log B_N$ and $D_N$ gives (2) and $H=(\log B)'$. The global bounds on $B$ follow by comparing $Z_N/Z_j$ at each fixed $t$. Convexity and $0\le D\le s$ imply $0\le D_s\le1$. The expansion
$$
 h_{j+1}-h_j=\tfrac a2 h_j^2-aq_j+O(h_j^3+q_j^2)
$$
gives (1) in distributions. Indeed $N\sum_{j\asymp N}q_j^2=O(1/N)$ by the tail sum bound, and shifting jump locations one mesh step has vanishing effect by bounded variation.

Exactly,
$$
 \Delta_j(x)=e^{-s/(aN)}
 \big[(1+(1-x)/a)\partial_s D_N-N(1-x)\partial_s^2 D_N\big].
$$
Also $\Delta_0(e^{-s/N})/Z_N\to A(s)$. The ratios $\ell_k(s/N)/\ell_k(1/N)$ have the prescribed limits whenever $k/N$ converges in the compactification. At zero integrate the derivative above to get $\ell_k(u)\sim k(k+1)u^2/2$ when $(k+1)u\to0$. At infinity the error is bounded by $(1+ku)e^{-ku}$. The ratio approximation by the continuous kernel is therefore uniform in $k$. Passing to the limit in (5) proves (3).

## From the initial signature to the product

The key is to use the defect itself as boundary data. There is no need to estimate separate nonlinear errors by regular variation. Suppress time in the next differentiation. Since $D(0+)=0$ in frequency and $D_s$ is bounded,
$$
 \partial_s\frac{D(t,s)}{s^2B(t)}
 =-\frac1{s^3}\int_0^s\frac{J(t,v)}{B(t)}\,dv .
$$
By (3) and $A(v)\le\max(1,v^2)$, dominated convergence gives
$$
 K(s)=\lim_{t\downarrow0}\frac{D(t,s)/s^2-D(t,1)}{B(t)}
 =-\int_1^s w^{-3}\int_0^w A(v)\,dv\,dw .
 \tag{6}
$$

Here is the inverse argument, including the case where $B$ stays bounded at infinity. Write $E_s=D/(s^2B)$. Then $E_s'=s^2 B E_s^2/2-1/(2B)$ in time. Near zero,
$$
 0\le E_s(t)\le E_s(1)+\tfrac12\int_t^1\frac{du}{B(u)},\qquad
 \sqrt{B(t)}\int_t^1\frac{du}{B(u)}
 \le\int_t^1\frac{du}{\sqrt{B(u)}}\le C\log(1/t).
$$
The first inequality on the right uses monotonicity of $B$. Thus $B E_s^2$ is integrable. Choose $r(t)=c+\tfrac12\int_t^1du/B(u)$ with $E_1-r\to0$ at zero, possible by integrating the equation. Then $E_s-r\to K(s)$ and
$$
 \mathcal H=\frac B2\begin{pmatrix}r^2&r\\r&1\end{pmatrix},
 \qquad \mathcal J=\begin{pmatrix}0&-1\\1&0\end{pmatrix}
$$
define the canonical system $\mathcal J Y'=z\mathcal H Y$. Its trace is integrable at zero and has infinite integral at infinity. No interval has a common nonzero null vector because $r'=-1/(2B)$.

For $R\ge1$ impose $Y_2(R)=-r(R)Y_1(R)$ and let $m_R(z)=Y_2(0)/Y_1(0)$. At $z=-s^2$ solve the $E$ equation backwards from $E_{s,R}(R)=0$. Scalar comparison gives $0\le E_{s,R}\le E_s$. The same integrability gives a finite initial value of $E_{s,R}-r$, the ratio $Y_2/Y_1$ with $Y_1=\exp(-s^2\int_0^t B E_{s,R}/2)$. Consequently there are no negative poles. For $t\ge1$, (2) implies $D(t,s)\ge d_s=\sqrt{C^2+s^2}-C>0$. Any smaller value would decrease at a rate bounded away from zero by comparison with $y'=Cy+(y^2-s^2)/2$ and cross zero. The difference of the two $E$ solutions solves a linear equation with coefficient at least $D/2$. Hence
$$
 0\le K(s)-m_R(-s^2)\le e^{-d_s(R-1)/2}/(sB(R))\to0 .
$$

For clarity, finite-interval Lagrange integration rules out poles off the real line and gives $\operatorname{Im}m_R(z)=\operatorname{Im}z\int_0^R Y^*\mathcal H Y$ for $Y_1(0)=1$. Zero norm would force a constant common null vector. The $m_R$ are holomorphic on $|z+1|<1/2$ by analytic dependence of the fundamental matrix and absence of poles there. Their real values there are uniformly bounded by the last estimate applied also at $R=1$ and continuity of $m_1$ on the closed negative segment. Nonreal arguments give nonreal values. Omitting two real numbers outside this bound gives a normal family by Montel. The unique limit as $R\to\infty$ is fixed by the real segment, since a meromorphic limit finite there is holomorphic throughout by Hurwitz applied to an omitted value after inversion. On the upper half of the disk, convergence of initial data and the norm identity give a square integrable solution by passing first on each finite interval. Thus $K$ determines the limit-point Weyl function on an open set and hence everywhere in the upper half-plane.

Apply [Eckhardt, Kostenko and Teschl, §2.1, Theorem 2.2 and Lemma 2.6](https://arxiv.org/pdf/1412.0277#page=4) on de Branges uniqueness after trace normalization. For two such systems define $T_i(t)=\int_0^t\operatorname{tr}\mathcal H_i$. Both map onto the positive half-line. Equality of normalized Hamiltonians gives $\mathcal H_1=\phi'(\mathcal H_2\circ\phi)$ with $\phi=T_2^{-1}\circ T_1$, everywhere on the open interval by continuity. The bottom and off-diagonal entries give $B_1=\phi'(B_2\circ\phi)$ and $r_1=r_2\circ\phi$. Differentiating the latter gives $1/B_1=\phi'/(B_2\circ\phi)$. Hence $\phi'=1$, and $\phi(0)=0$ fixes the time. This proves uniqueness of $B$.

## Reverse recovery and realization

If only $\sigma$ is given, two possible $H$ have difference $U$ with $dU=(H_1+H_2)U\,dt/2$. The absolutely continuous representative has nondecreasing absolute value and tends to zero at infinity. Hence $H$ is unique almost everywhere. A normalized product also fixes $H$ by logarithmic differentiation. For fixed $H$ the difference of two $D$ solutions solves the linear equation with coefficient $H+(D_1+D_2)/2\ge d_s$ after time one. Boundedness forces equality. Recover
$$
 A(s)=\lim_{t\downarrow0}J(t,s)/J(t,1)
$$
by (3), since $A(1)=1$. Finally $A(0+)=\pi\{\infty\}$ and $A'(s)/s$ is the Laplace transform on $[0,\infty)$ of $x^2\pi(dx)/L(x)$ with multiplier 2 at zero. Exponential tilting makes this a finite-measure uniqueness problem. This proves injectivity and the convergence equivalences by subsequence compactness.

To obtain all inputs for one law choose a sequence of finitely supported probabilities $\mu_i$ on $(0,\infty)$ dense in every tail for the compactified weak topology. At stage $i$ assign raw weights
$$
 w_{\lfloor N_i x\rfloor}=\epsilon_i\mu_i\{x\}/L(x)
$$
at its support points. Choose $\epsilon_i>0$ so total new weight is at most $2^{-i}\min(1,\epsilon_1,\ldots,\epsilon_{i-1})$. Then take $N_i$ arbitrarily large, increasing, so indices are distinct above all preceding ones and at least 2, rounding errors are below $1/i$, and $\ell_{\lfloor N_i x\rfloor}(1/N_i)/L(x)$ is within $1/i$ of 1 throughout this finite block. Require also that the previous blocks contribute at most $\epsilon_i/i$ to the raw normalization, possible by pointwise decay. Future blocks contribute at most $2^{-i}\epsilon_i$. Thus the normalized measures approach the designated sequence in weak distance. Set $f_0(k)=c w_k/(ak-1)$ on these indices, $p_0=c\sum w_k$, all other positive sites zero, choosing $c>0$ to make $\sum m^{-k} f_0(k)=1$. Criticality holds exactly.

The joint limit set of $(\pi_N,\sigma_N)$ for this one law is compact by the window bounds and metrizability on locally bounded sets. It is the graph of the bijection just proved, so both projections onto the individual limit sets have continuous inverses. This finishes Theorem 1.

## The singular component

Take the right-continuous representative of $H$. For each $t>0$ there is a finite measure $\nu_t$ on $[0,\infty)$ of mass $H(t)$ and first moment at most one with
$$
 \widehat\nu_t(s)=H(t)+D(t,s)-s .
$$
Indeed along a further subsequence $H_N\to H$ almost everywhere and $Nq_{\lfloor Nt\rfloor}\to0$ almost everywhere by the tail sum estimate and local $L^1$ convergence to zero. At these times use the measures $aN\sum_{k\ge1} f_j(k)\delta_{k/N}$, of mass $H_N+aNq_j$ and first moment $g_j\to1$. The claimed transform follows by expansion. Tightness and right limits extend the assertion to every time, giving a weakly right-continuous kernel.

Write $\tau_v$ for translation to the right by $v$. Using (1) and (2) shows
$$
 d(e^{-st}\widehat\nu_t(s))
 =\tfrac12 e^{-st}\widehat\nu_t(s)^2dt-e^{-st}\sigma(dt).
$$
Integrating and inverting finite Laplace transforms gives for $0<u<T$
$$
 \tau_T\nu_T+\sigma|_{(u,T]}=
 \tau_u\nu_u+\tfrac12\int_u^T \tau_v(\nu_v*\nu_v)\,dv .
 \tag{7}
$$
Testing the point $u$ shows $\nu_u\{0\}=0$. Formula (7) records the time at which each existing mass reaches zero under unit drift, adding the corresponding times for newly formed masses.

For fixed $u,T$ the integral on the right is absolutely continuous. Indeed let $\Lambda$ denote the whole right side. Then $\tau_v\nu_v\le\Lambda$ for $u\le v\le T$ by (7) with upper endpoint $v$. Thus the birth contribution on a Borel set $E$ is bounded by
$$
 \tfrac12\int\Lambda(dr)\Lambda(dw)\int_u^T {\bf1}_E(r+w-v)\,dv
 \le \tfrac12\|\Lambda\|^2 |E|.
$$
As $u\downarrow0$ these integrals increase. On any compact subinterval of $(0,T)$ they are bounded by $\sigma$ by (7), so their limit still has a locally integrable density. It remains to identify the limiting initial term.

Define the probability
$$
 \lambda_t(dx)=x\nu_t(dx)+(1-\int x\,\nu_t(dx))\delta_\infty(dx).
$$
Then $J(t,s)=\int L(sx)\lambda_t(dx)\le1$. Write $b_0=B(0+)$, which exists by monotonicity. The boundary comparison gives $J(t,s)\to b_0 A(s)$ for fixed $s>0$. Every weak limit $\lambda$ as $t\downarrow0$ therefore agrees on $(0,\infty]$ with $b_0\pi/L$ if $b_0>0$, by Laplace uniqueness as above, and has no mass there if $b_0=0$. In the positive case $b_0 A(s)\le1$ already implies $\int d\pi/L\le1/b_0$ by monotone convergence, in particular excluding mass of $\pi$ at zero.

To fix the constant, use (3) at $s=\delta/t$. Directly from the transform,
$$
 1-J(t,\delta/t)=\int x(1+\delta x/t)e^{-\delta x/t}\nu_t(dx)
 \le C_1 t H(t)/\delta .
$$
For $\delta$ large this gives a positive lower bound on $B(t) A(\delta/t)$, so $b_0>0$ whenever $A(\infty)<\infty$. In that case $\int_0^1 H<\infty$. Since $dH\le H^2dt/2\le C H\,dt/(2t)$, $t^{-C/2}H(t)$ is nonincreasing and $tH(t)\to0$ since $\int_{t/2}^t H\ge 2^{-1-C/2}tH(t)$. Thus $J(t,\delta/t)\to1$ for **each** $\delta>0$. The upper side of (3) now gives $1\le e^\delta b_0 A(\infty)$. Send $\delta\downarrow0$ and use $b_0 A(s)\le1$ for the opposite bound. In all cases $b_0=b$ by monotone convergence.

Consequently $\tau_u\nu_u\to b\pi(dx)/(xL(x))$ vaguely away from both endpoints, since the test functions after translation and division by $x$ converge uniformly there with support in a common compact subset. This proves (4) by (7). The sharp atom bound and equality criterion follow by comparing $\pi\{r\}/L(r)$ with its total integral.

**Realization of singular measures.** Necessity follows from (4) since $b\int_{(0,\infty)}d\pi/L\le1$ when $b>0$, and there is no singular part when $b=0$. For sufficiency let $M=\int x\,\omega(dx)\le1$. Normalize the finite nonzero measure
$$
 x L(x)\omega(dx)+(1-M)\delta_\infty
$$
to a probability $\pi$. Its normalizing mass equals $b$ because dividing the unnormalized measure by $L$ gives mass one. Thus (4) yields singular part exactly $\omega$, whether atomic, singular continuous, or a mixture. No finiteness of $\omega$ near zero is required. In particular several bursts of respective masses $u_i$ at distinct times $r_i$ can occur together as the full singular part exactly when $\sum_i r_i u_i\le1$.

For an explicit fixed law attaining the burst bound at $r=1$, take raw weights $w_{K_i}=2^{-i^2}$ at $K_i=2^{i^3}$ for $i\ge1$ and normalize as in the block construction. At $N=K_i$ the current block contributes asymptotically $2^{-i^2}L(1)$ before normalization. The earlier contribution is $O((K_{i-1}/K_i)^2)$ by the derivative bound on $\ell$, and the later contribution is $O(2^{-(i+1)^2})$. Both are negligible. Thus $\pi_{K_i}\to\delta_1$, which gives the sharp coefficient with one unchanged law.

## Dilation and irregularity

Rescaling $N$ to $\lfloor cN\rfloor$ acts on $\sigma$ by $S_c\sigma(E)=c\sigma(cE)$. It acts on $\pi$ by weighting by $L(x/c)/L(x)$, normalizing and sending $x$ to $x/c$. This follows from the same uniform ratio argument used in passing from (5) to (3), and testing continuous compactly supported functions for the time rescaling. The homeomorphism intertwines these actions.

In particular the survival dynamics contain the full two-sided binary shift. For each sequence $\xi\in\{0,1\}^{\mathbb Z}$ put $x_j=4^j(1+\xi_j)$ and take $\pi_\xi$ proportional to $\sum_{j\in\mathbb Z}4^{-j} L(x_j)\delta_{x_j}$. Both tails are uniformly summable by the quadratic behavior at zero. This is a continuous injection by the disjoint locations and hence an embedding by compactness. Rescaling by 4 sends $\xi$ to $(\xi_{j+1})_j$. Applying $\Phi$ proves the same for survival. These limits are all absolutely continuous by (4), since $\int 1/L\,d\pi_\xi=\infty$. Even without bursts there are periodic patterns of every integer period in log base 4 time and aperiodic patterns. Here a period $p$ means $S_{4^p}\sigma=\sigma$, or equivalently periodicity of $t^2\,d\sigma/dt$ as a function of $\log_4 t$ up to null sets. All occur in the limit set of the single law above.

For checks at the endpoints, $\pi=\delta_\infty$ gives $B=1,D=s,\sigma=0$. For $\pi=\delta_0$, $B=3t^2/4$, $D=s^2t/(2+st)$ and $\sigma=4\,dt/t^2$. Substitution gives (2) and (3) in both cases. In particular for the universal law, the cluster set of $a^2N\sum_{N<j\le 2N}q_j$ contains 0 and 2. These examples concern limits on the open time axis.

## Scope and credit

The [binary prediction (50)](https://arxiv.org/pdf/2001.00853#page=12) concerns a pointwise limit under power tails. The [Zhang–Cui notes](https://github.com/DelicateNorman/pc-open-questions-20261216/tree/1660232fb00ecf60ff0440f4e38b41d6294800f8/resample) and [Bo Chen, §§3–4](https://github.com/bochencs/pc90217-derrida-retaux-resampling-crossover/blob/ab5a842698f7d7a1a56f9a8c1f87859109c5c98f/PROOF.md) already propose binary proofs using inverse strings. The [concurrent probability project](https://github.com/blakestone-x/math/blob/a7c9bdf929c89e8640f378ff9b4c14dda13d7df4/Probability/Derrida-Retaux-Critical-Profile-and-Free-Energy-20261226/converse.tex) treats the converse for regularly varying products. Here the input is an arbitrary compactified distribution and the output is an entire time measure.

[Menon and Pego, Theorems 2.2–2.8 and §§9–10](https://arxiv.org/pdf/nlin/0609026#page=11) give a close precedent for the topology, universal orbit and dilation dynamics in three solvable Smoluchowski models. Our inverse problem uses different dynamics with loss at zero. In particular (7) separates singular loss from the absolutely continuous contribution of mergers.

See the [source comparison and audit](README.md) for credit, scope and reproduction.

