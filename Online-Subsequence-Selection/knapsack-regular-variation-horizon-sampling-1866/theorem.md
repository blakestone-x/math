# Which sample sizes determine the mean deficit of offline smallest-first packing?

**Abstract.** The fluctuation scale in sample size is an exact sampling threshold, even with an arbitrary slowly varying factor. For a fixed regular-variation index, a set of sample sizes detects ordinary convergence for every such law if and only if its gaps have a strict power saving relative to the nominal threshold. Simultaneously over all positive indices, the sharp upper gap exponent is $1/2$, including equality. We prove necessity by prescribing compact smooth perturbations of the deficit on separated windows. The resulting size law has a positive smooth density and can be made arbitrarily close to a smooth reference law in relative CDF and elasticity.

## 1. Setup and results

For $n$ independent copies of one positive size $W$ and capacity one, let $P_n$ be the maximum number that fit, $P_{f,n}$ its fractional relaxation allowing proportional size and reward, and
$$
 H_n=\sup_{0\le b\le 1}\{n\mathbb E b(W): n\mathbb E[W b(W)]\le1\},
 \qquad \Delta_n=H_n-\mathbb E P_n ,
$$
with measurable selection probabilities $b$. Absence is allowed: then $W=+\infty$ and both terms for that observation are zero. The law is fixed as $n$ varies. Its CDF $F$ is positive at every positive argument and satisfies $F(tx)/F(t)\to x^d$ at zero for each $x>0$, where $d>0$. Write
$$
 \gamma=\frac1{d+1},\quad c=\frac{d+1}{d+2},\quad
 C_d=\frac12+\frac{c\gamma}2,\quad
 m(t)=\mathbb E[W1_{\{W\le t\}}],\quad y(v)=\inf\{t:m(t)\ge v\},
 \quad s_n=y(1/n)
$$
for large enough $n$. A set $E$ of positive integers, always infinite, **determines convergence** for a class of such laws if for each member a finite limit of $\Delta_n$ along $n\in E$ forces a finite ordinary limit. The full limit must then be the sampled limit.

Let $D_E(n)=\min_{k\in E}|n-k|$. A template $S(x)>0$ for large real $x$ is measurable with locally bounded logarithm and satisfies
$$
 S(tx)/S(x)\longrightarrow t^{-\gamma}\quad(x\to\infty)
$$
uniformly on compact positive $t$-intervals. This includes $S(x)=y(1/x)$ for every law in the setup. We use $\asymp$ to mean eventual comparability up to positive constants.

**Theorem 1 (specified scale).** For each template $S$, the following are equivalent.

1. $E$ determines convergence for every law with $s_n\asymp S(n)$.
2. $E$ determines convergence for the class of positive $C^\infty$ densities on $(0,\infty)$ with $s_n\sim S(n)$.
3. The mesh condition $D_E(n)=o(n\sqrt{S(n)})$ holds.

Whenever 3 fails, a smooth counterexample has $\Delta_n\to C_d$ along $E$ but fails to converge on the full sequence. In fact for **any** smooth positive reference density $f_0$ with CDF $F_0$ such that $tf_0(t)/F_0(t)\to d$ and $s_n^{(0)}\sim S(n)$, and any $\eta>0$, the counterexample can satisfy, for all sufficiently small $t>0$,
$$
       |F(t)/F_0(t)-1|\le\eta\sqrt t,\qquad |tF'(t)/F(t)-d|\le\eta . \tag{1}
$$
Such references exist for every template.

**Theorem 2 (arbitrary slowly varying factors).** Put
$$
 \beta(E)=\limsup_{n\to\infty}\frac{\log(1+D_E(n))}{\log n}.
$$
For each fixed $d>0$, $E$ determines convergence for **all** laws of index $d$ exactly when
$$
                     \beta(E)<1-\frac1{2(d+1)}.                       \tag{2}
$$
For all positive indices simultaneously the criterion is $\beta(E)\le1/2$. Again the negative directions hold for smooth positive densities. All these results apply unchanged to $H_n-\mathbb E P_{f,n}$, replacing $C_d$ by $C_d-1/2$.

For example $E=\{\lfloor j^p\rfloor:j\ge1\}$ for $p\ge1$ works precisely for $p<2(d+1)$ by differencing consecutive powers. Squares work for every $d>0$; cubes work exactly for $d>1/2$. Natural density one need not suffice: delete windows of radius $\lfloor N^{1-\gamma/2}\rfloor$ around $N=10^j$ for large $j$. The remaining set fails even for $S(x)=x^{-\gamma}$. At the same exponent, windows of that radius divided by $\log N$ are harmless for this specific template but need not be harmless over all slowly varying factors.

## 2. The exact probabilistic input and a recentering estimate

Use the [Gaussian price formula 1839, Theorem A](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/theorem.md), including its absolute error and $1/2$ mean rounding. Its assertion $s_{\lfloor tn\rfloor}/s_n\to t^{-\gamma}$ holds uniformly on compact positive $t$-intervals; $s_n\to0$, $ns_n\to\infty$. Set
$$
 x_n(z)=\frac{n m(1/z)-1}{\sqrt{s_n}},\qquad
 \mathcal C_n=\{z\ge1:1/2\le n m(1/z)\le2\},
 \qquad b_n^2=\frac{n\int_0^{1/n} y(v)\,dv-1/n}{s_n}\to c .
$$
For $Z$ standard normal write $\Psi_b(x)=\mathbb E(bZ-|x|)_+$. Let $\nu_n$ be the image of $\sqrt{s_n}\,dz$ restricted to $\mathcal C_n$ under $x_n$. The input is
$$
             \Delta_n=\tfrac12+\int \Psi_{b_n}\,d\nu_n+o(1).           \tag{3}
$$
By [1839, Theorem B](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/averages.md), any ordinary limit equals $C_d$.

Assume $D_E(n)=o(n\sqrt{s_n})$ and the sampled deficits are bounded. For fixed $R$, the masses $\nu_k([-R,R])$ for large $k\in E$ are bounded by (3) since the kernel has a uniform positive minimum there. In fact
$$
                  \sup_{n\ {\rm large},\,u\in\mathbb R}\nu_n([u,u+1])<\infty.    \tag{4}
$$
Pick $x_*$ in the unit interval with $1+x_*\sqrt{s_n}=a\in[1/2,2]$, otherwise it has no mass. Round $n/a$ to a nearest integer, then choose the nearest $k\in E$. Uniform compact ratio bounds and the mesh hypothesis give
$k=n/a+o(n\sqrt{s_n})$, $s_k\asymp s_n$, uniformly in $a$. For all those central prices with $x_n(z)$ in the interval,
$$
                x_k(z)=\frac{(k/n)(1+\sqrt{s_n} x_n(z))-1}{\sqrt{s_k}}    \tag{5}
$$
lies in one fixed compact set, so $z\in\mathcal C_k$ eventually. Comparison of the two mass factors gives (4).

Now take $k$ nearest in $E$ to $n$. In (5), $s_k/s_n\to1$ and both the affine map and its inverse converge uniformly to identity on each compact. Thus on a fixed compact test comparing (3) for $n,k$ costs $o(1)$: both central restrictions hold automatically on either support eventually; the two mass factors have ratio tending to one, the truncated continuous kernels converge uniformly, and (4) controls local mass. Truncate with continuous cutoffs and remove them by the uniform Gaussian decay and (4). Consequently $\Delta_n-\Delta_k\to0$. This proves 3 implies 1, without requiring a density. The implication 1 to 2 is immediate.

## 3. A localized inverse for the Gaussian width

Put $K=\Psi_{\sqrt c}$ and let $T$ denote convolution with the centered Gaussian of variance $c$. Then
$$
                 K''=\phi_{\sqrt c}-\delta_0,\qquad \int K=c/2,       \tag{6}
$$
where $\phi_b$ denotes the standard deviation $b$ Gaussian density. The derivative is the signed Gaussian tail with jump $-1$ at zero, and the integral follows by integrating the positive-part definition first in space.

For every real $\varphi\in C_c^\infty(\mathbb R)$ there is a bounded smooth $q\in L^1(\mathbb R)$ vanishing at infinity such that
$$
             K*q=\varphi,\qquad q=-\sum_{\ell=0}^\infty T^\ell\varphi''.       \tag{7}
$$
Indeed for $\ell\ge1$ the supremum norms of the summands are $O(\ell^{-3/2})$ by placing two derivatives on the Gaussian. Higher derivatives only improve this bound. The series telescopes after convolution with $K$ by (6), leaving $\varphi-T^{L+1}\varphi$ through $\ell=L$, which converges uniformly to $\varphi$.

For integrability, put $G_r=\phi_{\sqrt{rc}}$ for $r>0$. The difference between $G_\ell''$ and $\int_\ell^{\ell+1}G_r''\,dr$ has $L^1$ norm $O(\ell^{-2})$ since $\partial_rG_r''=(c/2)G_r^{(4)}$. The integral from 1 through $L+1$ is $(2/c)(G_{L+1}-G_1)$, uniformly bounded in $L^1$. This gives uniformly bounded $L^1$ norms of the partial sums in (7), so Fatou gives the assertion. This argument does **not** require the heat remainders to converge to zero in $L^1$.

Choose smooth compactly supported $q_j$ with
$$
 \operatorname{supp}q_j\subset[-2j,2j],\quad
 \int q_j=0,\quad \sup_j\|q_j\|_1<\infty,\quad
                      \|q_j-q\|_\infty\to0.                           \tag{8}
$$
To do so, cut off $q$ smoothly outside $[-2j,2j]$, retaining it on $[-j,j]$, then subtract its resulting integral times $j^{-1}\psi(x/j)$ where $\psi$ is a smooth density supported in $[-1,1]$. The zero integral will localize the price primitive, not the prescribed deficit.

## 4. Smooth realization at arbitrary slow scales

We give a realization lemma in the reciprocal weighted-quantile coordinate. In particular it does not require a power-law expansion with a remainder of specified order.

**Reference construction.** A positive smooth strictly decreasing price $g_0(v)$ tending to infinity as $v\downarrow0$, with $-v g_0'(v)/g_0(v)\to\gamma$, can be chosen so
$$
                         1/g_0(v)\sim S(1/v).
$$
Indeed, let $L(u)=\log S(e^u)+\gamma u$. Its increments on any bounded shift range tend to zero uniformly. Convolving with a fixed smooth probability density of compact support gives $L_*(u)=L(u)+o(1)$, $L_*'(u)=o(1)$, the latter by subtracting the constant $L(u)$ against the derivative of the kernel. In particular $L(u)=o(u)$, also showing $S(x)=x^{-\gamma+o(1)}$. Use $g_0(v)=v^{-\gamma}\exp(-L_*(\log(1/v)))$ for small $v$.

For such a price define $y_0=1/g_0$ and $F_0(y_0(v))=\int_0^v g_0(w)\,dw$. The integral is finite and
$$
                   F_0(y_0(v))\sim vg_0(v)/(1-\gamma)                 \tag{9}
$$
by the logarithmic slope and differentiation of $vg_0(v)$, which vanishes at zero. This is a positive smooth density near zero since $y_0'>0$ there. It satisfies $m_0(y_0(v))=v$ by substitution, and
$y_0(v)F_0'(y_0(v))/F_0(y_0(v))\to(1-\gamma)/\gamma=d$.
Thus $F_0$ has index $d$, for instance by integrating the logarithmic derivative. A smooth cutoff of the density above a sufficiently small interval and a smooth positive tail overlapping the cutoff, zero near zero, give a probability density on the whole positive half-line. Conversely, for any reference as in (1), its $g_0=1/y_0$ satisfies the same estimates: $m_0(t)\sim(1-\gamma)t F_0(t)$ by the CDF moment formula of 1839 A, whence
$$
             -\frac{v g_0'(v)}{g_0(v)}
              =\frac{m_0(t)}{t^2 f_0(t)}\to\gamma,\qquad t=y_0(v).
$$
The integer asymptotic for $s_n^{(0)}$ extends to real arguments by monotonicity and the compact ratio limits.

**Realization lemma.** Fix a reference as above and a real profile $\varphi\in C_c^\infty(\mathbb R)$. Let $n_j$ be integers with $n_{j+1}\ge 20 n_j$ and put $v_j=1/n_j$, $s_j^*=1/g_0(v_j)$. Given any $|a_j|\le 1$ and $\eta>0$, there exists $\delta>0$ and a single smooth positive density satisfying (1) and $s_n\sim S(n)$ with
$$
    \Delta_n=C_d+\delta\sum_j a_j\varphi\left(
                 \frac{n_j/n-1}{\sqrt{s_j^*}}\right)+o(1).            \tag{10}
$$
Here and below one may discard finitely many initial centers so that $\operatorname{supp}\varphi\subset(-1/(4\sqrt{s_j^*}),1/(4\sqrt{s_j^*}))$ on the retained list; the sum in (10) is over that list. In particular the profiles in the sum are disjoint. The error tends to zero over all integer $n$, not only at the centers.

To prove this, let $w_0=-g_0'$ and define, near zero,
$$
 \begin{aligned}
 X_j(v)&=\frac{v/v_j-1}{\sqrt{s_j^*}},\\
 w(v)&= w_0(v)+\delta\sum_j\frac{a_j}{v_j s_j^*}q_j(X_j(v)),\\
 g(v)&= g_0(v)+\delta\sum_j\frac{a_j}{\sqrt{s_j^*}}
                                      \int_{X_j(v)}^\infty q_j(x)\,dx .
 \end{aligned}                                                       \tag{11}
$$
Then $-g'=w$. By (8) both perturbations vanish outside the intervals $|X_j(v)|\le2j$. Since $j\sqrt{s_j^*}\to0$, after discarding a further finite prefix these lie in $[3v_j/4,5v_j/4]$ and are pairwise disjoint. All sums are locally finite away from zero. Uniformly there, $g_0(v)\sim 1/s_j^*$ and $w_0(v)\sim\gamma/(v_j s_j^*)$. Thus for an absolute-in-$j$ constant depending on the fixed data,
$$
     |w/w_0-1|\le C\delta,\qquad
     |g/g_0-1|\le C\delta\sqrt{y_0(v)} .                              \tag{12}
$$
For all sufficiently small $\delta>0$, $g$ is positive and strictly decreasing with nonvanishing derivative. Set $y=1/g$, $F(y(v))=\int_0^v g(u)\,du$, completing the density away from zero as before. Then $m(y(v))=v$, $s_n=y(1/n)\sim S(n)$ and
$$
 \left|\frac{F(y(v))}{F_0(y_0(v))}-1\right|
      \le C\delta\sqrt{y_0(v)}
$$
by integration and monotonicity of $y_0$. Since the logarithmic derivative of $F_0$ with respect to $\log t$ is bounded near zero, (12) gives this same relative estimate with $F_0(y(v))$ in the denominator, up to a constant. In particular $F$ has the same regular-variation index. Its elasticity at $t=y(v)$ equals $g(v)^2/(w(v)F(y(v)))$ by differentiation. Comparing with the reference expression gives $d+O(\delta)+o(1)$ with constants uniform for small $\delta$. This proves (1) upon reducing $\delta$.

For the new density the measure in (3) has the ordinary density, with $v_n'=1/n$,
$$
       v_n' s_n\, w\left(v_n'(1+x\sqrt{s_n})\right)
                1_{\{1/2\le 1+x\sqrt{s_n}\le2\}}.                    \tag{13}
$$
Indeed $z=g(v)$, $v=m(1/z)$, and the central ranks are in the smooth interval for all large $n$. This density is uniformly bounded by (12), compact ratio limits for the reference, and $s_n\sim y_0(v_n')$. The part from $w_0$ tends pointwise to $\gamma$, so contributes $c\gamma/2+o(1)$ in (3) by the uniform Gaussian bound.

At most one $j$ can contribute a perturbation to (13), since $v\in[v_n'/2,2v_n']$ there and the support intervals lie in $[3v_j/4,5v_j/4]$. It suffices to consider any $j$ with $1/3\le n_j/n\le 3$, also unique, since outside this range neither (11) on the central set nor (10) can have a term. On such a subsequence $j\to\infty$. Put $h=(n_j/n-1)/\sqrt{s_j^*}$. Apart from $\delta a_j$ the perturbation in (13) on the central set is
$$
  \frac{n_j}{n}\frac{s_n}{s_j^*}\,
    q_j\left(h+\frac{n_j}{n}\sqrt{\frac{s_n}{s_j^*}}\,x\right).        \tag{14}
$$
If $|h|\to\infty$, both prefactors stay bounded and the integrand tends to zero at every fixed $x$ by (8) and decay of $q$. If $h\to h_0$ finite, both prefactors tend to one and the expression tends to $q(h_0+x)$. Integrating against $\Psi_{b_n}$ gives $\varphi(h_0)$ by (7), dominated convergence and evenness of $K$. In either case the integral differs from $\varphi(h)$ by $o(1)$. Every subsequence admits one of these further subsequences or has no candidate $j$, proving (10).

## 5. Necessity and the quantifier over templates

Suppose the mesh condition fails. For some $\rho>0$ pick arbitrarily large $n_j$, separated as in §4, with $D_E(n_j)\ge\rho n_j\sqrt{S(n_j)}$. Choose a smooth bump with $\varphi(0)=1$ supported in $(-\rho/4,\rho/4)$ and take $a_j=1$. If its $j$-th profile is nonzero in (10), then
$$
    |n-n_j|= n\sqrt{s_j^*}\,|h|<\rho n_j\sqrt{S(n_j)}
$$
for large $j$ since $n/n_j\to1$ there. Thus no large sampled size sees a profile, while the centers have limit $C_d+\delta$. This proves the remaining direction and sharpness statement of Theorem 1.

For Theorem 2 let $a=1-\gamma/2$. If $\beta(E)<a$, every template satisfies the mesh condition since $S(n)=n^{-\gamma+o(1)}$. In particular the template given by the law itself works. Conversely if $\beta(E)\ge a$, there are $n_j\to\infty$ with
$$
      D_E(n_j)\ge n_j^{a-1/j},\qquad u_j=\log n_j,\quad u_{j+1}\ge2u_j .
$$
Indeed use the limsup with $1/(2j)$ in place of $1/j$ and then take $n_j$ sufficiently large. Define $L(u_j)=-2u_j/j$, interpolating linearly in $u$ between successive points. On each such interval its slopes are bounded in absolute value by $6/j$. Thus $S(x)=x^{-\gamma}\exp(L(\log x))$ is a template but $n_j\sqrt{S(n_j)}=n_j^{a-1/j}$. Theorem 1 furnishes one smooth counterexample. This includes the boundary $\beta(E)=a$; the slow factor cannot be discarded in that case. Intersecting the strict conditions (2) over $d>0$, whose right sides decrease to $1/2$ as $d\downarrow0$, proves the simultaneous assertion.

## 6. Prime sample sizes, scope and reproduction

For the set of primes $\mathcal P=\{p_1,p_2,\ldots\}$ in increasing order, universal determination over all $d>0$ is **equivalent to**
$$
       p_{i+1}-p_i = O_\epsilon(p_i^{1/2+\epsilon})
                  \quad\text{for every }\epsilon>0.                    \tag{15}
$$
Indeed such bounds imply $\beta(\mathcal P)\le1/2$ by comparison with the left endpoint. Conversely, evaluate the nearest-prime distance at an integer nearest the midpoint of each gap. If $\beta(\mathcal P)\le1/2$, the gap length is $o(1)$ times the midpoint, so the midpoint is asymptotic to $p_i$. Applying the exponent bound there proves (15). This **does not establish** (15). For a conservative unconditional example, [Baker–Harman–Pintz, Theorem 1](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf#page=1) gives a prime in $[x-x^{0.525},x]$ for large $x$. Hence $\beta(\mathcal P)\le 0.525$ and prime sampling suffices for every fixed $d>1/19$. This is a sufficient range, not asserted best possible; compare [Li's preprint](https://arxiv.org/abs/2308.04458v8) on exponent $0.52$. Neither source is used in Theorems 1 or 2.

The comparison is offline, not an online-policy theorem. The proof uses the two linked 1839 inputs only. The recentering argument is related to the ordinary-limit criterion for local CDF increments developed in the same research series. For exact power scales a companion analysis also treats sampling; the additional issues here are arbitrary scale templates, controlled perturbations of any smooth reference, and the quantifier over slowly varying factors, including the boundary exponent. No statement about sampling for boundedness alone is needed here.

For historical context see [Arlotto–Xie, §9 after (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) and [Boshuizen–Kertz](https://doi.org/10.1239/aap/1029954272) on smallest-fit selection. For moving scales in Tauberian arguments compare [Bingham–Ostaszewski](https://academic.oup.com/tlms/article/1/1/29/2937250). Literature check 2026-12-13 UTC included smallest-fit selection, regular variation, sample subsequences and moving-scale summability; some older articles were accessible only in summary. No priority, external-review or formal-verification claim.

Run **python3 -IB verify.py** with assertions enabled and compare [replay.txt](replay.txt). The finite diagnostics support the algebra, not the limiting argument.
