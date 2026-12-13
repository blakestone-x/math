# Sharp amplification between sampled and full offline packing deficits

**Abstract.** For a regularly varying lower tail, sample sizes have a natural local metric. We show that the largest omitted radius $R$ in this metric gives the exact worst-case amplification from a bounded sampled limsup to the full limsup. The factor is a ratio of Gaussian **positive-part** values, not a ratio of Gaussian densities. It is attained for every attainable finite sampled limsup, including the smallest one, by a single fixed smooth positive density. At positive finite radius equality requires a symmetric limiting gap and concentration at its center. A change of rank variable gives an exact convolution model for all bounded profiles and a variational description of the entire finite limsup region.

## 1. Sampling, normalization and results

For $n$ iid positive sizes $W$ of fixed law $F$, capacity one and unit rewards, write $P_n$ for the maximum number that fit after the sample is known, and $P_{f,n}$ for the fractional relaxation with proportional sizes and rewards. Put
$$
 H_n=\sup_{0\le b\le1}\{n\mathbb E b(W): n\mathbb E[W b(W)]\le1\},
 \qquad D_n=H_n-\mathbb E P_{f,n},\quad
 \Delta_n=H_n-\mathbb E P_n .
$$
Selection probabilities $b$ are measurable, and an absent offer $W=\infty$, if allowed, contributes zero. Assume $F(t)>0$ for every $t>0$ and $F(tx)/F(t)\to x^d$ at zero for each $x>0$, $d>0$. Use
$$
 \gamma=\frac1{d+1},\quad c=\frac{d+1}{d+2},\quad C=\frac{c\gamma}{2},
 \quad m(t)=\mathbb E[W1_{\{W\le t\}}],\quad
 y(v)=\inf\{t:m(t)\ge v\},\quad s_n=y(1/n).
$$
The small-rank quantities are needed only on a late tail. Fix a scale template $S$, positive and measurable on a late real half-line, with locally bounded logarithm, such that $S(tx)/S(x)\to t^{-\gamma}$ as $x\to\infty$ uniformly on compact positive $t$-intervals. Throughout the sharp-factor statements use the class of laws with **$s_n\sim S(n)$**, not just comparable scales.

Let $E$ be an infinite set of positive integers. Define
$$
 R=\limsup_{n\to\infty}\frac{\operatorname{dist}(n,E)}{n\sqrt{S(n)}},
 \qquad
 L=\limsup_{n\in E,\,n\to\infty}D_n,\qquad U=\limsup_{n\to\infty}D_n .
$$
For standard normal $Z$, write
$$
 \Psi_b(x)=\mathbb E(bZ-|x|)_+,\qquad K=\Psi_{\sqrt c},\qquad
 A(R)=K(0)/K(R)\quad(0\le R<\infty).
$$

**Theorem 1 (sharp amplification).** If $R<\infty$ and $L<\infty$, then
$$
              \max(C,L)\le U\le A(R)L .                              \tag{1}
$$
For **every** finite $L$ occurring in this class, the upper endpoint is attained with the same sampled limsup by a law with a strictly positive $C^\infty$ density on $(0,\infty)$. Every $L\ge C$ occurs. At $R=0$ the two limsups agree. For $0<R<\infty$ the upper endpoint has the rigidity in §4. In particular
$$
              A(R)\sim (R^2/c)\exp(R^2/(2c))\qquad(R\to\infty).
$$
If $R=\infty$, a fixed such smooth density can have $D_n\to C$ on $E$ but $U=\infty$. Thus boundedness on $E$ forces boundedness everywhere for every law in the class **exactly when $R<\infty$**.

The [Gaussian price theorem 1839 A](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/theorem.md) gives $\Delta_n=D_n+1/2+o(1)$, including in the unbounded case. For the integral deficits add $1/2$ to **both** coordinates of the regions here; in particular the upper bound becomes $1/2+A(R)(\limsup_E\Delta_n-1/2)$. The [horizon mean 1839 B](https://github.com/blakestone-x/math/blob/adc15d9c6373736a3d3c30c2563e075a70d5b0a0/Online-Subsequence-Selection/knapsack-offline-regular-variation-1839/averages.md) gives mean $C$ for the fractional deficits.

**Theorem 2 (finite region).** Suppose $R<\infty$. There are a number $\ell$ and a nonincreasing continuous convex function $H$ on $[\ell,\infty)$, characterized by the positive-measure minimizations in §5, for which the exact finite region is
$$
 L\ge\ell,\qquad \max\{L,H(L)\}\le U\le A(R)L .                        \tag{2}
$$
Every pair is attained by a single smooth positive density. Here $C/A(R)\le\ell\le C$, with the first inequality strict for $R>0$. Also $H(L)=C$ for $L\ge C$; if $\ell<C$, then $H$ is strictly decreasing on $[\ell,C]$. The lower frontier can depend on the arrangement of samples, not only the largest gap. The variational description does not require solving an inverse problem for probability laws.

## 2. A common coordinate for all laws at this scale

Choose a smooth $S_0\sim S$ with $xS_0'(x)/S_0(x)\to-\gamma$. For completeness, smooth $u\mapsto\log S(e^u)+\gamma u$ by convolution with a smooth compactly supported probability density. The change is $o(1)$ by uniform convergence of bounded-shift differences, and the derivative is $o(1)$ by subtracting the center value against the differentiated kernel. Subtract $\gamma u$ and exponentiate. In particular $S(x)=x^{-\gamma+o(1)}$. This is also the reference smoothing used in [1866 §4](https://github.com/blakestone-x/math/blob/49676dd3b9345c9c040669a98033b7fbd77e63cf/Online-Subsequence-Selection/knapsack-regular-variation-horizon-sampling-1866/theorem.md).

On an eventual half-line define the increasing coordinate and its inverse-rank function by
$$
        T(x)=\frac{2}{\gamma\sqrt{S_0(x)}},\qquad
        t_n=T(n),\quad \mathcal E=\{t_n:n\in E\},\qquad
        v(T(x))=1/x .
$$
Ignore finitely many initial indices. Then $T'(x)\sim1/(x\sqrt{S(x)})$ and $t_{n+1}-t_n\to0$. In particular
$$
 R=\limsup_{t\to\infty}\operatorname{dist}(t,\mathcal E)
   =\tfrac12\limsup_i(e_{i+1}-e_i),                                \tag{3}
$$
where $e_i$ enumerate $\mathcal E$ increasingly. Indeed a bounded normalized integer displacement has signed $T$-displacement equal to it up to $o(1)$ by integration. Conversely bounded $T$-displacement forces the ratio of indices to tend to one by monotonicity and the nonzero variation index of $T$, and then the same comparison applies. Thus bounded-radius tests in either metric agree in the limit, even when the limsup is infinite. The nearest-sample function is 1-Lipschitz and the mesh of all $t_n$ vanishes. The midpoint of each gap gives the last equality.

Write $G(t)=1/y(v(t))$ for large $t$. It is nondecreasing right continuous; the inverse $y$ is left continuous. We have $G(t)\sim\gamma^2t^2/4$ by the scale condition, extended from integers by monotonicity. Define a positive locally finite measure on a late half-line, extended by zero elsewhere, by
$$
                   d\mu(t)=\frac{2}{\gamma t}\,dG(t).
$$
Then
$$
                 \mu([0,t])\sim\gamma t .                             \tag{4}
$$
Indeed integrate by parts, using $G(t)/t+\int^t G(u)u^{-2}\,du\sim\gamma^2 t/2$. Conversely (4) implies $G(t)\sim\gamma^2 t^2/4$ if $G$ is recovered by integrating $(\gamma t/2)d\mu(t)$ with any fixed positive initial constant.

For a given law this choice of measure is exact, also at jumps. For large $t$ the set of prices $z\ge1$ with $m(1/z)\ge v(t)$ is $[1,G(t)]$ by the generalized inverse property. Thus $dG$ is precisely the price measure $dz$ in the new coordinate $T(1/m(1/z))$ on the tail. Put
$$
 b_n^2=\frac{n\int_0^{1/n} y(w)\,dw-1/n}{s_n}\longrightarrow c,\qquad
 I_n=[T(n/2),T(2n)] .
$$
Theorem A, in its central-price form, gives
$$
 D_n=\int_{I_n}\frac{\gamma t\sqrt{s_n}}{2}\,
       \Psi_{b_n}\left(\frac{n v(t)-1}{\sqrt{s_n}}\right)d\mu(t)+o(1). \tag{5}
$$
No smoothness of the law or convergence rate is required. On $I_n$ the prefactor is bounded above and below by positive constants. The absolute derivative of the argument at $t=T(x)$ is
$$
             \frac{n}{x^2 T'(x)\sqrt{s_n}}
               \sim \frac nx\sqrt{\frac{S(x)}{s_n}},
$$
uniformly for $x\in[n/2,2n]$, also between positive constants. The argument vanishes at $t_n$ and its derivative is $-1+o(1)$ on each fixed window around $t_n$. Thus the kernel in (5), taken zero outside $I_n$, tends uniformly on such windows to $K(t-t_n)$ and is bounded globally by $C_1 e^{-c_1(t-t_n)^2}$ for fixed $C_1,c_1>0$. Both endpoints of $I_n$ recede from $t_n$.

Call a positive measure **translation bounded** if $\sup_x\mu([x,x+1])<\infty$. If $R,L$ are finite, $\mu$ has this property: every late unit interval lies within a fixed distance of some $t_n\in\mathcal E$ by (3), and the kernel in (5) has a uniform positive lower bound there. Conversely for any translation-bounded $\mu$ from such a law,
$$
                 D_n=P_\mu(t_n)+o(1),\qquad
 P_\mu(x)=\int K(x-t)\,d\mu(t).                                      \tag{6}
$$
Indeed use uniform convergence on each window, then sum the Gaussian tails over unit intervals. The resulting $P_\mu$ is bounded and uniformly Lipschitz, since the derivative of $K$ away from zero is the signed Gaussian tail, with bounded one-sided values at zero. Hence $U$ equals $\limsup_{x\to\infty}P_\mu(x)$ and $L$ its sampled counterpart.

## 3. Converse: realizing measures by smooth laws

Let $\mathcal M$ be all positive translation-bounded measures on $[0,\infty)$ satisfying (4). Any $\mu\in\mathcal M$ produces both limsups of (6) from a smooth positive density of the required scale. First replace the mass on each interval $[\sqrt j,\sqrt{j+1})$, for large integer $j$, by that mass times a smooth probability density supported strictly inside the interval, and add $e^{-t}dt$. The new measure $\widetilde\mu$ has a smooth positive density on the tail. The perturbation preserves (4) and translation boundedness: the cumulative mass difference is bounded, and the moved mass travels at most one unit. On windows far out the movement tends uniformly to zero, so by Lipschitz continuity and Gaussian tail summation
$$
                          P_{\widetilde\mu}(x)-P_\mu(x)\to0 .
$$

For **any** measure with smooth positive tail density and (4), even without translation boundedness, define $G$ by the inverse integration following (4). The map $v\mapsto y(v)=1/G(T(1/v))$ then has strictly positive derivative for small $v$, and $y(v)\sim S(1/v)$. Set
$$
                F(y(v))=\int_0^v \frac{dw}{y(w)} .
$$
The integral is finite and asymptotic to $v/[(1-\gamma)y(v)]$. For example squeeze $1/y(w)$ by $(1\pm\epsilon)/S_0(1/w)$ and integrate the smooth equivalent, using the logarithmic derivative to differentiate $v/S_0(1/v)$, which tends to zero. The inverse $v$ as a function of size has index $1/\gamma$ by squeezing with $y(\alpha v)/y(v)\to\alpha^\gamma$. Hence $F$ has index $1/\gamma-1=d$; differentiation and substitution give precisely $m(y(v))=v$. This defines a smooth positive density near zero. Retain it on a sufficiently small interval, taper it smoothly farther up, and add a smooth integrable positive tail overlapping the taper but zero near zero, with the missing total mass. The resulting probability law has the prescribed tail, which proves the assertion.

In particular $(L,U)$ for $R<\infty$ and finite $L$ can be studied exactly by (6) on $\mathcal M$. The constant measure $\gamma\,dt$ on the half-line gives $L=U=C$, since $\int_{\mathbb R} K=c/2$ by integrating the positive part first. Every $\mu\in\mathcal M$ has $U\ge C$, either by the realization and Theorem B, or by integrating (6) over $[0,T]$ and using the bounded unit masses to control the two ends.

## 4. The sharp positive-kernel inequality and rigidity

Write
$$
 K(x)=e^{-x^2/(2c)}J(|x|),\qquad
 J(v)=\frac1{\sqrt{2\pi c}}\int_0^\infty u e^{-uv/c-u^2/(2c)}\,du .
$$
The function $J$ is strictly decreasing and strictly log-convex by the integral and strict Hölder. If $a,b\ge0$, $a+b>0$, let $Y$ take values $-a,b$ with probabilities $b/(a+b),a/(a+b)$. Set $r=(a+b)/2$. Then $\mathbb E Y=0$, $\mathbb E Y^2=ab\le r^2$ and $\mathbb E|Y|=2ab/(a+b)\le r$. By the arithmetic-geometric mean inequality and convexity,
$$
 \begin{aligned}
 \frac{\mathbb E K(x+Y)}{K(x)}
 &\ge e^{-ab/(2c)}
        \frac{J(|x|+\mathbb E|Y|)}{J(|x|)}\\
 &\ge e^{-r^2/(2c)}\frac{J(r)}{J(0)}
  =\frac{K(r)}{K(0)} .                                                \tag{7}
 \end{aligned}
$$
Indeed $\mathbb E|x+Y|\le|x|+\mathbb E|Y|$, and fixed positive increments of $\log J$ strictly increase with their base point. Equality for $r>0$ is possible only for $a=b$ and $x=0$, and does hold there.

Apply (7) at a point between consecutive samples at distances $a,b$ by integrating against $\mu$. Then $P_\mu$ there is at most $A(r)$ times the larger of the two sample values. This proves (1) by (3), also at $R=0$. The stated large-radius asymptotic follows by $u=cw/R$ and dominated convergence in $J(R)$.

**Rigidity.** Suppose $0<R<\infty$ and $U=A(R)L$. Necessarily $L>0$ since $U\ge C>0$. For any sequence $x_j\to\infty$ with $P_\mu(x_j)\to U$, the left and right sample distances tend to $R$, both bracketing values tend to $L$, and the measures recentered at $x_j$ converge vaguely on $\mathbb R$ to
$$
                           (U/K(0))\delta_0 .                          \tag{8}
$$
To see this, take a subsequence with convergent distances and a vague limit of the translates (bounded masses on every compact give subsequential compactness by diagonal extraction). Gaussian summability passes the center and both neighboring integrals to that limit. Its center integral is $U>0$. If the limiting half-gap is less than $R$ the bound is strict; at half-gap zero use continuity. Otherwise equality in (7) on its support forces equal distances and support at zero only. The center and neighboring values now follow, and every subsequence has the asserted limits. For a law in the theorem one may use its own measure from §2, taking $x_j=t_{n_j}$ along any full-limsup subsequence. These are asymptotic statements, not exact finite-sample equalities.

## 5. The lower frontier for arbitrary sample sets

For $R<\infty$ write $L(\mu),U(\mu)$ for the two limsups in (6) and put
$$
 \ell=\inf_{\mu\in\mathcal M} L(\mu),\qquad
 H(q)=\inf_{\mu\in\mathcal M:\ L(\mu)\le q} U(\mu)
$$
with empty infimum $+\infty$. We prove attainment of these minimizations, including at the boundary. The following pasting fact will be useful.

Suppose $\mu_j\in\mathcal M$ have $\limsup_j L(\mu_j)\le q$ and $\limsup_j U(\mu_j)\le p<\infty$. There is a single $\mu\in\mathcal M$ with $L(\mu)\le q$, $U(\mu)\le p$. To prove it, discard a finite prefix and trim each measure on an initial interval so all have a **common** bound on unit masses. This is possible since eventually $P_{\mu_j}(x)\le p+1$ for each $j$ after a $j$-dependent start, and $K$ has positive minimum on $[-1,1]$. Trimming finite mass does not change either limsup. Choose $B_j$ increasing with $B_{j+1}\ge4B_j$, starting at $j=2$. For $i=j-1,j$ and $t\ge B_j$ require
$$
 |M_i(t)-\gamma t|\le t/j,\quad P_{\mu_i}(t)\le p+\epsilon_j,\quad
 P_{\mu_i}(t)\le q+\epsilon_j\text{ if }t\in\mathcal E,
 \qquad M_i(t)=\mu_i([0,t]),
$$
where $\epsilon_j\to0$ may be chosen slightly larger than the excesses of the two limsups over their bounds.

Move linearly from weight one on index $j-1$ to weight one on $j$ during $[B_j,2B_j]$, holding weights constant elsewhere and starting on index one. For the resulting continuous weights $\chi_i$, set $\mu=\sum_i\chi_i\mu_i$. A late unit interval meets at most two indices. Integration by parts gives
$$
 \mu([0,T])-\gamma T
 =\sum_i\chi_i(T)(M_i(T)-\gamma T)
     -\int_0^T\sum_i\chi_i'(u)(M_i(u)-\gamma u)\,du .
$$
The endpoint term is $o(T)$ and each transition in the integral costs $O(B_j/j)$, also in a partial transition. Their sum is $o(T)$ by geometric growth. Thus (4) holds. Moreover
$$
                  P_\mu(t)=\sum_i\chi_i(t)P_{\mu_i}(t)+o(1)
$$
by first restricting to a fixed window around $t$ (at most two indices and variation of weights tending to zero), then summing the uniform Gaussian tails. This proves the pasting fact.

Apply it first to $L(\mu_j)\to\ell$, using (1) to bound $U(\mu_j)$, and next to minimizing sequences for $H(q)$, which are feasible for $q\ge\ell$. Thus both infima there are minima. The same argument gives lower semicontinuity of $H$ by taking a sequence of feasible upper bounds tending to $q$. Convex combinations of measures show that $H$ is convex, and it is nonincreasing by inclusion. Since it is finite on $[\ell,\infty)$ it is continuous in the interior, and at $\ell$ by lower semicontinuity and monotonicity. The lower bound $C$ and constant example give $H(q)=C$ for $q\ge C$.

If $q<C$, one cannot have $H(q)=C$. Indeed a minimizing profile would be at most $C+o(1)$ everywhere on the tail and at most $q+o(1)$ on samples. By its uniform Lipschitz bound, on a fixed positive-radius neighborhood of every late sample it is at most $(C+q)/2$. This union has positive lower density by (3): every interval of a sufficiently large fixed length contains a sample with room on both sides. But
$$
 \int_0^T P_\mu(u)\,du=\tfrac c2\mu([0,T])+O(1)=CT+o(T)
$$
by the unit-mass bound and the summable Gaussian tails at both endpoints. This contradiction proves the claim. Convexity gives strict decrease up to $C$ if $\ell<C$. Also (1) yields $\ell\ge C/A(R)$; for $R>0$ equality would imply $\ell<C$ but $H(\ell)\le C$.

## 6. Attaining all pairs and unbounded amplification

For $R<\infty$ take $L,U$ satisfying (2). Begin with a minimizing $\mu$ for $H(L)$. Choose centers $x_j\to\infty$ with $x_{j+1}\ge4x_j$, alternating between late sample points and midpoints of gaps whose half-length tends to $R$. Use heights $p_j=L$ at the former and $p_j=U$ at the latter. For $R=0$, $U=L$ and one may use only sample points. Delete the measure within distance $j$ of $x_j$, inserting instead the mass $p_j/K(0)$ at $x_j$, ignoring a finite prefix to make the windows disjoint. The resulting measure belongs to $\mathcal M$: the total variation of the changes through window $j$ is $O(j^2)=o(x_j)$, and unit masses remain uniformly bounded.

At bounded offsets $u$ from $x_j$ the new convolution equals $p_j K(u)/K(0)+o(1)$ uniformly on each fixed compact set, since the rest of the measure is far away. At points tending to infinite distance from the set of centers it is at most the old profile plus $o(1)$ by positivity of the deletions and Gaussian summability for the added masses. These two tests suffice by passing to further subsequences. Near a gap midpoint every sample has absolute offset at least $R-o(1)$, so the new sampled limsup is at most $\max(L,U/A(R))=L$. The full limsup is at most $U$. Both values are attained along the designated sequences of centers. Section 3 turns this measure into one fixed smooth positive density, without changing either limsup. This proves (2) and the sharpness in Theorem 1, including existence of all $L\ge C$.

For $R=\infty$, choose $x_j=t_{n_j}$ as lacunary as above with $\operatorname{dist}(x_j,\mathcal E)\ge j^2$, possible by (3). To $\gamma\,dt$ on $[0,\infty)$ add a smooth nonnegative mass $j$ within one unit of each $x_j$. Again (4) holds, giving a smooth law by §3. This measure is **not** translation bounded, so use (5) directly. The constant background contributes $C+o(1)$ by its compact-window convergence and Gaussian tails. At samples each extra contribution is at most $C_1j\exp(-c_1(j^2-1)^2)$, summable, and every fixed one tends to zero. At $n_j$ the $j$th mass instead contributes at least a fixed positive constant times $j$ by compact-window convergence. This proves the assertion.

## 7. Consequences and scope

The boundedness criterion is unchanged if the class is enlarged to $s_n\asymp S(n)$: apply the finite-radius argument using the law's own template $y(1/x)$, which has comparable radius, and the counterexample uses $s_n\sim S(n)$. The *value* of the sharp constant for an individual normalization does depend on the ratio of scales.

For the quantifier over all laws of a fixed index $d$, boundedness detection and convergence detection have the same universal gap-exponent criterion, although their criteria for a specified scale differ. Namely let $\beta=\limsup\log(1+\operatorname{dist}(n,E))/\log n$. If $\beta<1-\gamma/2$ then every template has radius zero. Otherwise choose arbitrarily large $n_j$ with $\operatorname{dist}(n_j,E)\ge n_j^{1-\gamma/2-1/j}$ and $u_{j+1}\ge2u_j$, $u_j=\log n_j$. Linearly interpolate $V(u_j)=-4u_j/j$ in the log variable; the successive slopes are $O(1/j)$. Then $S(x)=x^{-\gamma}\exp V(\log x)$ has infinite radius by testing $n_j$. Thus boundedness detection fails. The corresponding convergence criterion is [1866, Theorem 2](https://github.com/blakestone-x/math/blob/49676dd3b9345c9c040669a98033b7fbd77e63cf/Online-Subsequence-Selection/knapsack-regular-variation-horizon-sampling-1866/theorem.md). For all $d>0$ simultaneously one obtains $\beta\le1/2$, including equality.

The lower frontier really depends on the samples. For instance delete from the positive integers the indices in disjoint intervals $|t_n-4^j|<R$ for a fixed $R>0$ and all sufficiently large $j$. By the vanishing mesh these gaps have asymptotic radius $R$ and the omitted intervals have zero density on the $t$-axis. A bounded Lipschitz profile with sampled limsup below $C$ would then have mean strictly below $C$ there, impossible. Hence $\ell=C$. For contrast, realize an asymptotically periodic mesh of spacing $p=2R$ by taking nearest available $t_n$ to each late $ip$. Put mass $\gamma p$ at $(i+1/2)p$ for every large $i$. Its sampled limsup is $\gamma p\sum_{i\in\mathbb Z}K((i+1/2)p)<C$: on a period the periodized kernel is strictly convex between the lattice points because $K''$ is the positive variance-$c$ Gaussian density off zero. Its midpoint is the minimum by symmetry and strictly below the period mean. The vanishing grid error does not affect the limit. Thus here $\ell<C$.

These results concern the **offline** problem only. For context compare [Arlotto–Xie, §9 after (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) and [Bingham–Ostaszewski](https://academic.oup.com/tlms/article/1/1/29/2937250) on moving-scale regular variation. Literature searches on 2026-12-13 included smallest-first packing, regular variation, sampled convolution and positive-kernel bounds; no historical priority, external review or formal verification is claimed. The finite diagnostics in **verify.py** test algebra and representative cases, not the limiting quantifiers. Run **python3 -IB verify.py** and compare **replay.txt**.
