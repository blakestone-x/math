---
title: "Sharp finite resources at high voltage and the direct-link correction"
date: "19 December 2026"
geometry: margin=0.9in
fontsize: 11pt
---

The [Jeffreys frontier](../2026-12-19-jeffreys/frontier.md) at small heat requires diverging voltage. An asymptotic formula in the [voltage paper](../2026-12-19-jeffreys/voltage.md) gives the first loss from finite voltage without bounding network size. We prove two further results. The loss from finite probes and modes admits bounds uniform in arbitrarily large voltage. The benefit of adding a direct path to the unlimited network has an explicit exponentially small equivalent, including its logarithmic factor.

# 1. Statement

Use the reciprocal model with temperatures $H=T_H>C=T_C>0$, one mode per external lead, hot chemical potential zero, cold chemical potential $V>0$, $r=C/H$ and $\eta=1-r$. Fix heat $q>0$. Use either exactly this heat or a positive heat at most $q$. Write $P_V$ for the power supremum at this voltage over unrestricted finite probe systems, and $P_{V,N,M,S}$ for the supremum with at most $N$ probes, $M$ probe modes in total and $S$ freely chosen distinct probe temperatures. Each probe separately balances particle and energy currents. Count modes as in the [finite-resource law](../2026-12-19-resource-rates/resources.md), including all modes assigned to the probes. The external leads do not count against $M$. Write $P_V^0$ for the unrestricted supremum when direct lead-to-lead exchange is forbidden.

Use the [one-contact entropy cost](../2026-12-19-jeffreys/contact.md) $J$. Suppose the arguments below are interior to its domain and there is a positive root $p_\infty$ with
$$
 \begin{aligned}
 \frac{\eta q-p_\infty}{C}&=H J(q/H^2)+C J((p_\infty-q)/C^2),\\
 \alpha&=1+J'(q/H^2),\qquad \beta=1+J'((p_\infty-q)/C^2).
 \end{aligned}
$$
Assume
$$
 \beta>r\alpha. \tag{1}
$$
Then $\alpha>1$ and $0<\beta<1$. Condition (1) is exactly positive slope of the zero-charge power curve as heat varies. It holds for every sufficiently small fixed positive heat at each temperature pair. For $H=2,C=1$ it holds on the full [certified range](../2026-12-19-jeffreys/bypass.md) $0<q\le3/4$.

**Proposed joint law.** Put
$$
 L_{N,M,S}=\max\{(NS)^{-2},\min\{N^{-2},(NM)^{-1/2}\}\}.
$$
Uniformly for all sufficiently large $V$, as $N\to\infty$ and $2\le S\le N\le M$,
$$
 \boxed{\quad P_V-P_{V,N,M,S}\asymp L_{N,M,S}.\quad} \tag{2}
$$
Both constants are positive, independent of $V,N,M,S$. They may depend on $q,H,C$. At each such $V$ the same law applies to networks without the direct link if both suprema in (2) use that convention. Upper bounds on performance allow all reciprocal probabilities. With the direct link allowed, the matching construction permits distinct Fermi states and symmetric rational inner scattering of unrestricted order. No rational approximation is asserted under the exact zero-entry restriction for a forbidden direct link.

In particular, for the powers with the direct link allowed,
$$
 \boxed{\displaystyle
 p_\infty-P_{V,N,M,S}
 = K(q)V^{-2}+O_q(V^{-4})+\Theta_q(L_{N,M,S}),} \tag{3}
$$
where $K(q)>0$ is the explicit coefficient in the [voltage expansion](../2026-12-19-jeffreys/voltage.md) and the last term is positive. Thus in the small-heat regime where the frontier requires escaping voltage, a ceiling $\overline V\to\infty$ gives loss of order $\max\{\overline V^{-2},L_{N,M,S}\}$. For this last conclusion one needs the finite-voltage exclusion in the frontier theorem, or its certified extension, in addition to (1). On bounded voltage ranges the loss then stays bounded away from zero. Under a heat cap the same exclusion follows by strict increase of the frontier and the quantitative voltage bound at nearby heats.

**Proposed direct-link equivalent.** Define
$$
 k=\beta/r-1>0,\qquad h_*=\frac{\beta V}{H(\beta-r)} .
$$
At fixed $q$, as $V\to\infty$,
$$
 \boxed{\displaystyle
 P_V-P_V^0\sim
 \frac{CH}{\beta}\frac{k}{1+k} e^{1/k}
 \big[\log((\alpha-1)h_*)\big]^{1+1/k} e^{-h_*}.} \tag{4}
$$
Write $G_*(V)$ for the right side of (4). Combining (2) and (4), **beating the unlimited no-direct-link power at that same voltage** requires $L_{N,M,S}=O(G_*)$, and $L_{N,M,S}\le c_0 G_*$ suffices with a small enough fixed $c_0>0$. In particular, without a temperature-count restriction the least number of probes for this comparison is of order $G_*^{-1/4}$, and the least number of probe modes is of order $G_*^{-1/2}$. These are exponential costs, in contrast to the polynomial budgets sufficient for loss of order $V^{-2}$.

Only the high-voltage limit is intended. The temperature and heat dependence in this equivalent is not uniform as $q$ tends to zero. Its sign shows that a direct path eventually gives a strict improvement over the system without that path, even though the improvement is smaller than every inverse power of voltage.

# 2. Four prices at a prescribed voltage

Let $x_H=E/H=h$, $x_C=(E-V)/C=c$, $F(x)=(1+e^x)^{-1}$, $g=-F'$. Give the leads trial prices $t_l x_l+d_l$ for $l=H,C$ and write $w_l=(1+t_l)x_l+d_l$. The four parameters are $y=(t_H,d_H,t_C,d_C)$ near
$$
 y_\infty=(\alpha-1,0,\beta-1,0).
$$
Take a fixed small closed ball about this point so that $1+t_H>1$, $0<1+t_C<1$ and $1+t_C>r(1+t_H)$ uniformly. Define
$$
 D_l(E)=\max_z(w_l-z)(F(x_l)-F(z)),\qquad
 D_0(E)=(w_H-w_C)(F(h)-F(c)).
$$
The first is the reward of a contact after charging its entropy. The second is that of a direct swap, which incurs entropy only once. The [contact calculation](../2026-12-19-jeffreys/contact.md) gives a unique maximizing logit $Z_l$, strictly between $x_l$ and $w_l$ except where they agree. Define
$$
 A(y)=\int(D_H+D_C)\,dE,\qquad
 G_V(y)=\int [D_0-D_H-D_C]_+\,dE .
$$
$A$ is voltage independent by translation. If the direct link is forbidden set $G_V=0$. Otherwise the total pointwise optimized support integrates to $A+G_V$ by the two lead capacities. Every positive contribution to $G_V$ is confined to the interval
$$
 V/(H-C)<h<\frac{(1+t_C)V/C+d_H-d_C}{(1+t_C)/r-(1+t_H)}. \tag{5}
$$
Indeed the two factors of $D_0$ change sign at its endpoints and have opposite signs outside, for large $V$. The lower endpoint and the separation of endpoints are positive multiples of $V$ up to bounded corrections. Throughout (5) both logits exceed a positive multiple of $V$, and the optimizing contact logits do too. Thus $0\le G_V\le C_1 e^{-c_1 V}$ uniformly on the price ball. Its differentiability follows by dominated convergence since the ties are isolated zeros of a nonidentically zero real analytic difference. In particular the contact pair wins on every fixed compact interval in either lead's own centered coordinate for large voltage.

For desired power $p$ and heat $q$ write
$$
 \begin{aligned}
 W_V(y;p,q)&=t_H q/H+t_C(p-q)/C+(d_H-d_C)p/V,\\
 \sigma(p,q)&=(\eta q-p)/C,\\
 B_V(p)&=\sigma(p,q)-\max_y\{W_V(y;p,q)-A(y)-G_V(y)\}.
 \end{aligned} \tag{6}
$$
Use the indicated compact ball in this maximum. With $G_V$ deleted call the function $B_V^0(p)$. In a neighborhood of $p_\infty$ and for all large $V$, the maximizer without $G_V$ is interior and unique. Indeed $A$ has positive definite Hessian there by the [two-moment inversion](../2026-12-19-jeffreys/voltage.md). At $p=p_\infty$ and $1/V=0$ the unique optimum is $y_\infty$. Shrink the neighborhood of $p_\infty$ as needed. With $G_V$ included every maximizer remains interior and is within $O(e^{-c_1 V/2})$ of the price without $G_V$, by the uniform positive curvature of $A$. Only the price ball is needed.

The stationarity equations give the four exact moments for the maximizing actions. Use unit direct exchanges on the strict direct region and unit optimal contacts elsewhere, with ties irrelevant. Their outgoing particle currents are $p/V,-p/V$ and their heats about their own chemical potentials are $q,p-q$. This follows since the derivatives in $d_l$ and $t_l$ integrate the particle currents and the heat currents divided by $T_l$, respectively. These ideal actions are profiles before internal completion.

Both functions in (6) are strictly decreasing in $p$ with all secant slopes bounded above by a negative constant, because the slope at any fixed price is
$$
 -D_V(y)=-\left(\frac{1+t_C}{C}+\frac{d_H-d_C}{V}\right).
$$
They have unique nearby roots $p_0(V)$ without the direct link and $p_1(V)$ with it by convergence at $p_\infty$ and this slope bound. Moreover
$$
 0\le p_1(V)-p_0(V)=O(e^{-c_1V}).
$$
By the smooth inversion and evenness in the signed charge, as in the voltage expansion,
$$
 p_0(V)=p_\infty-K(q)V^{-2}+O_q(V^{-4}).
$$
Indeed with $\chi_l$ the second derivative of the single-contact support with respect to offset at $t_l=J'(u_l),d_l=0$, where $u_H=q/H^2,u_C=(p_\infty-q)/C^2$, one has
$$
 K(q)=\frac{C p_\infty^2}{2\beta}
 \left(\frac1{H\chi_H}+\frac1{C\chi_C}\right).
$$
The optimizing prices at either root satisfy
$$
 1+t_H=\alpha+O(V^{-2}),\quad
 1+t_C=\beta+O(V^{-2}),\quad d_l=O(V^{-1}), \tag{7}
$$
since without the direct link the heat prices are even and the offsets odd in the particle moments. The same estimates hold at the other root with either choice of support.

Fix a root $p_j$ and one of its optimizing prices. For any completed design in the corresponding class with power $p$ and heat $q'\le q$, the exact supporting identity is
$$
 D_V(y)(p_j-p)
 =\left(\frac{1+t_C}{C}-\frac{1+t_H}{H}\right)(q-q')
   + R+\mathcal E . \tag{8}
$$
Here $R$ is the entropy of the internal exchanges, and $\mathcal E$ is the integral of the external reward gaps to the maximizing actions, using the same prices. For example each unit of hot contact with logit $z$ pays $(w_H-z)(F(h)-F(z))$. To verify (8), subtract the actual lead reward minus entropy, $W_V(y;p,q')-\sigma(p,q')$, from the optimized support. This difference is $R+\mathcal E$, since the internal exchanges carry no lead reward. The coefficient of $q-q'$ is positive by (1) and our price ball. Thus both roots bound the respective power suprema even with the heat cap. The constructions in Section 5 prove equality with these roots as suprema, including for exact heat.

# 3. The exponentially small advantage of a direct path

Here we use the direct definition of $G_V$. We derive an equivalent for it for any prices satisfying (7). Initially write $a=1+t_H$, $b=1+t_C$ and use
$$
 k_V=b/r-1,\qquad
 h_0=\frac{bV}{H(b-r)},\qquad
 y_c=w_C-h=k_V(h-h_0)+d_C,\qquad
 L=\log((a-1)h_0).
$$
On (5), $h,c\asymp V$. Set $u=w_H-h=(a-1)h+d_H\asymp V$. The stationarity equation for $Z_H=h+\ell$ is
$$
 u=\ell+(1-F(h))(e^\ell-1)+F(h)(1-e^{-\ell}).
$$
It gives $\ell=\log u+O(\log V/V)$ uniformly, by first bounding $e^\ell=O(u)$ and substituting back. Consequently
$$
 D_H=e^{-h}\left(u-\log u-1+O(\log V/V)\right).
$$
At the cold contact the offset $w_C-c$ is negative of order $V$. The same equation or the negative-displacement expansion in [the resource proof](../2026-12-19-resource-rates/resources.md) gives
$$
 Z_C=w_C+1+O(e^{-c_2V}),\qquad
 D_C=e^{-w_C-1}(1+O(e^{-c_2V}))
$$
for some $c_2>0$. These estimates are uniform throughout (5).

Abbreviate $B=D_0-D_H-D_C$. Since $0<w_H-w_C=u-y_c$ on (5), the bound $F(h)-F(c)\le e^{-h}$ gives
$$
 e^h B\le \log u+1-y_c+O(\log V/V)
                  -(1+O(e^{-c_2 V}))e^{-1-y_c}. \tag{9}
$$
Change variable to $\xi=y_c+1+\log L$. For fixed $\xi$ one has $h=h_0+O(\log L)$, strictly inside (5) eventually since $r<b<1<a$ and $b>ra$. Here $c-h$ is a positive multiple of $V$ up to smaller errors, so the preceding upper estimate is an equality up to an exponentially small additional error from the direct Fermi difference. Thus
$$
 e^h [B]_+/L\longrightarrow (1-e^{-\xi})_+ .
$$
For domination, $\log u=L+O(1)$ uniformly on (5) and $e^{-1-y_c}=L e^{-\xi}$. The right side of (9) is negative for all $\xi$ below a fixed negative constant at large $V$, since the exponential dominates both $L$ and $|\xi|$. For larger $\xi$ the positive part divided by $L$ is bounded by a constant. Extend by zero outside (5). The factor $e^{-\xi/k_V}$ then gives an integrable majorant. With $dE=H\,d\xi/k_V$ dominated convergence gives
$$
 \begin{aligned}
 G_V&\sim \frac Hk e^{-h_*}e^{1/k} L^{1+1/k}
      \int_0^\infty e^{-\xi/k}(1-e^{-\xi})\,d\xi\\
 &=\frac{Hk}{1+k} e^{-h_*}e^{1/k} L^{1+1/k}.
 \end{aligned} \tag{10}
$$
Here $h_0-h_*=O(1/V)$, $d_C=O(1/V)$, $k_V-k=O(V^{-2})$ and $L=\log((\alpha-1)h_*)+o(1)$. These replacements preserve the equivalent.

Evaluate (6) at $p=p_0(V)$. The increase $B_V-B_V^0$ is bounded below by $G_V$ at a maximizing price for the full problem and above by $G_V$ at the maximizing price without the direct path. This follows by comparison at the two maximizing arguments of the objectives in (6). Both prices satisfy (7), so both bounds have the same equivalent (10). The secant slope of $B_V$ between the two roots tends to $-\beta/C$ by evaluating at their two optimizing prices. This proves (4) once the realization is established. The dominant direct contribution comes from energies with
$$
 h=h_0-(1+\log L)/k_V+O(1),
$$
which are far beyond the lead occupation crossing. The correction results from competition against the **sum** of the two available contact rewards.

## A more accurate expression with relative error of order $1/V$

The convergence in (4) can be very slow. Put
$$
 L_*=\log((\alpha-1)h_*),\qquad
 I_k(L)=\int_{\mathbb R}e^{-y/k}[L+1-y-e^{-1-y}]_+\,dy .
$$
Then
$$
 \boxed{\displaystyle P_V-P_V^0
 =\frac{CH}{\beta k}\,e^{-h_*} I_k(L_*)\left(1+O_q(V^{-1})\right).} \tag{11}
$$
The integral has bounded support for every fixed $L>0$ and an elementary primitive between the two zeros. To verify the error, (9) localizes the support in $-\log L-O(1)\le y_c\le L+O(1)$, since $\log u=L+O(1)$. The same holds for the comparison positive part defining $I_k(L_*)$. On that whole interval $h=h_0+O(L)$ stays strictly inside (5), $c-h$ is bounded below by a positive multiple of $V$, and $\log u=L_*+O(L/V)$. Thus $e^h B$ differs from $L_*+1-y_c-e^{-1-y_c}$ by $O(L/V)$ uniformly. The positive part is one-Lipschitz. The integral of the weight $e^{-y_c/k}$ over that interval is $O(L^{1/k})$, giving error $O(L^{1+1/k}/V)$ compared with the main integral of order $L^{1+1/k}$ by the same substitution as in (10). Replacing $1/k_V$ by $1/k$ in the weight costs relative $O(L/V^2)$, and $e^{-h_0+d_C/k_V}=e^{-h_*}(1+O(1/V))$. The two maximizing prices in the sandwich following (10) obey these same estimates. Their secant slope comparison costs relative $O(1/V^2)$ by (7). This proves (11).

An optional [numerical check](direct-tail.py) evaluates the direct support surplus at the **limiting prices** with $q=1/2$, $H=2$, $C=1$. It works in the shifted coordinate $\xi$ after scaling out the common exponential to avoid subtracting almost equal powers. At $V=10^6$ the ratio of this surplus to its leading estimate in (10) is still about $2.064$, whereas the refined integral for the surplus has relative error around $2\times10^{-5}$. Run with NumPy and SciPy for the [displayed diagnostics](direct-tail.txt). These values do not certify the two power suprema or the error constants.

# 4. Uniform lower bounds on the resource loss

Apply (8) to a sequence for which $p_j-p=\delta\to0$. The coefficients in (8) stay bounded above and away from zero. We first give the argument for $V\to\infty$. On a fixed compact interval in $E$ the hot contact profile converges smoothly to the nonaffine optimizer with heat price $\alpha-1$ and zero offset, written as a function $Z(E)$ of physical energy. It is nonaffine by the [one-contact theorem](../2026-12-19-jeffreys/contact.md) or the affine test in Section 1 of the resource proof. Direct exchange, when permitted, loses strictly there on any interval with nonzero limiting hot current. Strict curvature in probability gives an integrated bound of order $\delta$ on
$$
 \sum_i \int T_{Hi}\min(1,|z_i-Z_H|^2)
$$
on fixed compact intervals. The unused hot capacity also costs a positive amount per unit on subintervals of nonzero limiting current. Here $z_i=A_i+B_i E$ are the probe logits in **physical energy**. On an interval where $|Z''|>0$ and the current is nonzero, the argument of Section 9 of [the resource proof](../2026-12-19-resource-rates/resources.md) gives $\delta\gtrsim(NS)^{-2}$. Specifically remove a small multiple of $1/S$ around each available slope in the derivative range. Each remaining line fits inside logit error $\eta_0$ on length $O(S\eta_0)$, and $\eta_0=c_0/(NS)$ leaves a fixed positive length uncovered.

For the second obstruction take a compactly supported Lipschitz test $\chi(A,B)$ on $B>0$. The internal estimate there uses only the affine probe lines, their two balances, and the total internal entropy $R$. It is unchanged in physical energy, giving
$$
 \left|\sum_i\chi(A_i,B_i) I_i\right|
 \le tR+C_\chi NM/t^2
$$
for large $t$, where $I_i$ is the incoming particle amount from the two leads. If both $N\sqrt\delta\to0$ and $\sqrt{NM}\delta\to0$, this pairing tends to zero by (8) and $t=(NM/\delta)^{1/3}$. But as in Section 3 there, the first condition alone forces the hot part to tend to
$$
 \int [F(E/H)-F(Z(E))]\,\chi(Z(E)-E Z'(E),Z'(E))\,dE . \tag{12}
$$
Indeed on each compact energy interval only tangent lines can supply a nonvanishing fraction of contact weight as the fitting tolerance tends to zero faster than $1/N$. The hot tails tested by $\chi$ are uniformly exponentially small by compactness of its support. The signed measure in (12) is nonzero by the analytic tangent graph argument there. Two arcs on disjoint energy intervals cannot coincide on an open slope range, since the intercept derivative with respect to slope is $-E$.

The **cold** contribution against the same test tends to zero. We give the details because translating the cold Fermi level makes a common tail bound invalid. On the test support $|A_i|\le A_0$ and $B_i\ge b_0>0$. On $E\le V/2$ the cold logit $c$ and its price $w_C$ are negative of order $V+|E|$ in magnitude. If $z_i\le w_C+1$, both occupations are exponentially close to one, with an integrable tail giving $o(1)$ in total. Otherwise $z_i>w_C+1>c$ for large $V$, so the cold contact reward is negative with magnitude at least the absolute particle current per unit. Its contribution is bounded using $\mathcal E$. On $E\ge V/2$ one has $z_i\ge b_0 E-A_0$. Choose small fixed $d>0$. Where $c\ge dE$, both occupations are exponentially small. Else $w_C<z_i-1$ and $c<z_i$ for large $V$ by taking $d$ sufficiently small, and the same negative-reward estimate applies. The cold capacity is one throughout. This proves that (12) must vanish for all such tests, a contradiction.

For a bounded subsequence of sufficiently large voltages, extract convergent prices and bias. The limiting direct region, if permitted, has only isolated ties, the two contact profiles are nonaffine, and their tangent measures cannot cancel. Coincidence of the profiles would imply $D_0\ge0$ everywhere by the stationarity equations, contradicting (5). The same arguments of Sections 2–3 of the resource proof therefore apply without a translated tail. This covers all subsequences and proves the lower bounds of (2) relative to the corresponding roots.

# 5. Matching constructions independent of voltage

We now construct balanced systems approaching $p_j$ at the claimed rates. Use the corresponding optimal prices and actions from Section 2, keeping the direct bands exactly where they win. Work separately at each lead in physical centered energy $x=E-\mu_l$, with $\mu_H=0,\mu_C=V$. A contact probe there uses a line $A+B x$ in that lead's own coordinate. Take different labels at the two leads. All moment integrals below use physical energy.

## Uniformity of the contact approximations

The ideal profiles in their own coordinates satisfy the derivative, logarithmic intercept and exponential tail estimates of Section 4 of [the resource proof](../2026-12-19-resource-rates/resources.md), uniformly in large $V$. The slopes of $w_l$ in dimensionless coordinates stay strictly above one for the hot lead and strictly between zero and one for the cold lead. The tail expansions there therefore have uniform derivative bounds, including the second derivatives. The same holds for negative arguments by reversing the offsets and reflecting the logits.

Here is a verification that the number of curvature-sign intervals is uniformly bounded, which matters for mode reuse. On compact intervals, smooth convergence to the analytic limiting nonaffine profiles gives a uniform bound on the number of zeros of the second derivatives. Indeed around each zero of finite multiplicity, a higher derivative has strict sign throughout a neighborhood and Rolle's theorem applies. The hot tail has second derivative asymptotic to $-1/x_l^2$ in the dimensionless variable $x_l\to+\infty$ uniformly by the positive-displacement expansion. On the cold positive tail put $b=1+t_C$, $U=e^{-(1-b)x_C+d_C}$ and $W=e^{-b x_C-d_C}$. The contact equation gives
$$
 Z_C=w_C+1+\tau,\qquad
 (1+UW)\tau+Ue^{1+\tau}-We^{-1-\tau}+2UW=0 .
$$
Thus the second derivative with respect to $x_C$ is
$$
 -e(1-b)^2 U+e^{-1}b^2 W+O((U+W)^2)
$$
by an analytic expansion near $(0,0)$. If $\beta\ne1/2$ one term dominates uniformly. If $\beta=1/2$, any zero on a sufficiently remote tail requires the ratio $L_0=W/U$ to lie in $[e^2/2,2e^2]$. On this range the second derivative divided by $U$ is analytic in $(U,L_0,b)$ with derivative in $L_0$ bounded below by a positive constant. Since $\log L_0=(1-2b)x_C-2d_C$ and $d_C$ is small, one has $1-2b\gtrsim1/x_C$ there. Thus the positive contribution from differentiating $L_0$ dominates the $O(U)$ contribution from differentiating $U$. The ratio range is an interval with at most one zero. This proves the required uniformity after taking $V$ sufficiently large.

Let $n$ be the approximation parameter, replacing the letter $k$ in the resource proof. We use one of the following two preparations:

* For the one-mode construction use limiting constant logits at cell centers and $\rho=n^{-2}$.
* For the many-mode construction use $s_0$ common grid slopes in physical energy, with $s_0$ between a sufficiently large fixed threshold and $n$, and $(ns_0)^{-2}\le\rho\le n^{-2}$. Use the rounded slope and vertical edit of Section 9 of the resource proof.

Use the graded, truncated mesh of that proof separately at the two leads. On a contact cell use its line only where the direct operation does not win. Where needed include virtual lines across gaps in a list, with the same grouped shift. The number of cells is $O(n)$ even when $V$ is very large. Outside the mesh the contact is omitted. The direct intervals are retained in full wherever they lie, so no voltage factor multiplies their truncation error. All the operations use just finitely many bands for each fixed design by analyticity and (5).

For precision, the mesh has cutoff $10\log n/\kappa$ and local width $O(n^{-1} e^{\kappa|x|/50})$ with $\kappa$ a small fixed tail rate. With slope rounding the logit error in the mesh is at most $C_2\sqrt{\rho}\,e^{\kappa |x|/25}$, also valid for the constant approximation at its assigned $\rho$. This estimate uses bounded curvature, slope rounding by $O(1/s_0)$, and $n\rho\le\sqrt\rho$ for the vertical edits. Taking the ideal lead operations as targets, the two particle and two centered heat errors are $O(\sqrt\rho)$. The integrated contact reward gap is $O(\rho)$ by stationarity and the exponential majorant, including the omitted tails.

Restore the four lead moments at heat $q$ and desired power
$$
 p=p_j-D\rho
$$
using a sufficiently large **fixed** $D>0$. The required changes from the ideal lead moments are $O(D\rho)$ since $V$ is bounded below. Two separate bounded intervals in each lead's centered coordinate support two grouped intercept shifts for its contacts. The pointwise derivative columns for the particle and centered heat moments are $g(Z_l)(1,x)$, so the two interval columns are uniformly independent by selecting intervals with distinct means. These compact intervals are entirely outside the direct bands. Include their endpoints in the mesh. As in the resource proof the inverse function theorem gives shifts $O(\sqrt\rho+D\rho)$. Distinct intercepts on equal slopes can be enforced by arbitrarily small perturbations and re-solving these four equations, since an individual column is only $O(1/n)$. For comparisons of intercepts between the two leads at equal slopes, the shift from local to absolute energy is a fixed additive constant.

Consequently $\mathcal E\le C_3(\rho+D^2\rho^2)$ with $C_3$ independent of $D$ for large enough $n$ depending on $D$. The contact-only particle and absolute energy demands sum to zero by conservation of the restored moments. Write $j_{li}$ for incoming particle current density at probe $i$ from lead $l$. The internal entropy available for completion is exactly
$$
 R=-\sum_{li}\int z_i j_{li}\,dE=D_V(y)D\rho-\mathcal E. \tag{13}
$$
This is the same algebra as (8) before internal completion. Choose $D$ sufficiently large and then $n$ sufficiently large, giving $R\asymp\rho$ uniformly.

## One mode with two temperatures

Apply the rescaling in Sections 5 and 9 of the resource proof with absolute energy $E$. Give all contact probes the slope $\theta$ and one auxiliary probe slope $2\theta$. At $\theta=0$ the contacting intercepts are distinct after the perturbation just described. For each fixed $n,V$ make $\theta>0$ sufficiently small and restore the four exact lead moments with the grouped intercept shifts. This preserves strict reserve by continuity. In the coordinate $s=\theta E$ the internal demands become the particle moments and $\theta$ times the absolute energy moments. They have a finite limit at zero for fixed $n,V$, irrespective of the sizes of the original absolute energy moments. The signatures in $s$ span the plane.

As in Section 5 there, realize the rescaled demands by two independent moment columns per pair on disjoint intervals away from zero in $s$, with strictly positive bounded coefficients at fixed $n,V$ as $\theta\downarrow0$. In physical energy use transmissions equal to $\theta$ times the coefficients. Taking $\theta$ still smaller if needed ensures strict interior transmissions, each interval disjoint from all external operations, and exactly one mode per probe. This proves $O(n^{-2})$ loss with two freely chosen temperatures and $O(n)$ probe modes. The temperature and energy extent have no claimed uniform bound.

## Transport between distant lead regions

For the many-mode construction a uniform completion is less direct. Currents formed near the cold lead can have absolute energy moments of order $V$, and fixed-temperature auxiliary states adapted to opposite leads may cross only in exponentially small occupation tails. We use three groups of additional probes shared by the two lead regions and balance those probes on the larger energy scale $E/V$.

At each lead introduce the six groups of $n$ local auxiliary probes of Section 6 of the resource proof. Their lines are specified in $x=E-\mu_l$. The six slopes can be chosen the same at both leads. The two triples of intercepts are respectively high and low enough for the crossing construction, and each group has equally spaced small intercept offsets of spacing comparable to $1/n$. The typical contact demands at each lead, in its own centered coordinate, have the bound
$$
 b_i=\int (1,x)j_{li}\,dx,\qquad |b_i|\le C_4 n^{-1} e^{-49\kappa|x_i|/50},
$$
where $x_i$ is the center of its cell. They also satisfy $\sum |b_i|=O(1)$ at each lead.

Introduce three shared groups each of $n$ probes with logits
$$
 a_i+c_i E/V .
$$
Use three distinct fixed positive values of $c_i$, one per group, with noncollinear signature centers $(-a_i,-c_i)$ in this scaled coordinate and small equally spaced intercept offsets within each group, just as for the local auxiliaries. Choose the center intercepts so the first two are separated by a fixed positive gap both at $E=0$ and at $E=V$. In each lead's own coordinate the shared slopes $c_i/V$ are bounded away from all local auxiliary slopes for sufficiently large $V$, and the intercepts $a_i+c_i\mu_l/V$ stay bounded. Join each shared probe to all members of a local auxiliary triple in each region. These links have bounded crossings in the respective centered variables.

At each lead temporarily treat the shared probes as extra loads. In that lead's variable let $y_i$ be the negatives of the intercept and slope of any of its lines. Assign shared loads $d_i^l$ so that
$$
 \sum_{\rm shared}d_i^l=-\sum_{\rm contact} b_i,\qquad
 \sum_{\rm shared} y_i\cdot d_i^l=R/3-\sum_{\rm contact} y_i\cdot b_i . \tag{14}
$$
Each load can be $O(1/n)$. Indeed both right sides are bounded, the second by the exponential contact tails and line bounds. Distribute the desired vector total evenly, then move equal and opposite particle totals between the first two groups, spread uniformly within each. The separated mean intercepts give a bounded solution. This uses no inverse power of the small shared slopes.

Solve the two local problems separately using Sections 6 and 9 of [the resource proof](../2026-12-19-resource-rates/resources.md). We detail why the estimates there apply.

* Each local problem has zero total load and reserve $R/3$. Join each contacting probe to its appropriate local triple, all distinct auxiliary groups in that region to one another, and the shared probes to the local triple as above. For a shared-to-local edge the two endpoints have bounded logit values at the crossing and a slope difference bounded away from zero. The separation of crossings as a member of either group varies is at least a fixed multiple of $1/n$, since each group's offsets are equally spaced. These are separate partner lists from the original contact lists.
* Give the shared-to-local and local auxiliary edges positive entropy amounts comparable to $\rho/n^2$, and each original contact edge comparable to $\rho e^{-\kappa |x_i|/3}/n^2$, normalized to sum to $R/3$. The starting currents along the edge differences remain bounded by a constant times the corresponding amounts. Resolve every contact and shared residual against its triples by perpendicular corrections. The shared demands are $O(1/n)$ and their signatures are bounded. The noncollinear local triples give a uniform inverse bound for these corrections even when the shared slopes tend to zero. This leaves $O(1/n)$ loads on the local auxiliary groups with zero total and pairing. The six-group right inverse then gives $O(1/n^2)$ edge corrections as before.
* The contact slopes are rounded in the centered energy, so the crossing separation $c_4\rho$ in each contact list is unchanged. The additional lists have the larger separation just established. On each pair use two windows of widths a small fixed multiple of $\rho$ near its crossing. The ratios and occupation lower bounds of Section 6 there give $O(1/(n^2\rho^2))$ parallel channels per partner list, reusable at the separated energies. For shared partners the bounded crossing makes the lower bound on $g$ uniform without a weight. The number of lists at every node is bounded independently of $V,n$.

This balances the local probes. In the coordinate $s=E/V$ the remaining demands at the shared nodes are
$$
 b_i^*=-\sum_{l=H,C}\left((d_i^l)_1,\
                  \frac{\mu_l}{V}(d_i^l)_1+\frac{(d_i^l)_2}{V}\right).
$$
They are $O(1/n)$. They sum to zero by absolute energy and particle conservation of the two lead contact sets together. Their pairing with $(-a_i,-c_i)$ sums to $R/3$. Indeed the change of moment coordinate and the corresponding change of affine signature leave every pairing invariant. The two local pairings in (14) together have used $2R/3$ out of the original $R$.

Complete the three shared groups in $s$ by all intergroup edges. The bounded-load right inverse of Section 6 of the resource proof works for three groups as well. Each group resolves its zero-sum deviations against the other two independent directions, and a noncollinear triangle resolves the remaining three center totals. The same small-offset contraction applies. Give every edge a positive entropy share comparable to $\rho/n^2$, then correct perpendicularly. The resulting edge currents have size $O(1/n^2)$. The slopes in $s$ have fixed separation, so the two-window construction again uses $O(1/(n^2\rho^2))$ parallel channels per list. To realize the indicated moments in physical energy divide the resulting transmissions by $V$, since $dE=V\,ds$. For large $V$ these are still strictly interior and give exactly the indicated particle moments and absolute energy moments divided by $V$. Separate channels can be used for the two local problems and the shared-group completion.

Thus the whole construction uses $O(n)$ probes, $O(1/(n\rho^2))$ probe modes and at most $s_0+9$ distinct slopes. Choose the auxiliary offsets and the tiny contact perturbations to avoid equal signatures. The two sets of identical local auxiliary patterns are distinct in absolute energy for all sufficiently large $V$ by their slope lower bound. The shared slopes are smaller than all other slopes. The constants in the resource counts are independent of voltage.

## Rational realization and budget choice

The internal graph in either construction is connected with two independent interior moment controls per edge. Tree controls together with the four independent grouped intercept shifts give an invertible derivative for all probe balances except those of one chosen probe, together with the four lead moments. Conservation supplies the last two balances. As in Section 7 of the resource proof, the [rational gates](../2026-12-19-contacts/rational.md) approximate uniformly in integrated currents on a small compact control ball at each fixed size and voltage. Local inverse coordinates and Brouwer's theorem therefore restore all equations exactly. This retains the same voltage, heat, power and temperature count. Use this step only when a direct entry is permitted.

Choose $n=\lfloor c_5 N\rfloor$ for small fixed $c_5>0$. For $M\le N^3$ or bounded $S$ below the fixed threshold, the two-temperature construction suffices. For $M\ge N^3$ and large $S$ take $s_0=\min(n,S-9)$ and
$$
 \rho=\max\{(ns_0)^{-2},\sqrt{C_5/(nM)}\}.
$$
As before choose $C_5$ sufficiently large and then $c_5$ small to fit both budgets and keep $\rho\le n^{-2}$. This proves the upper bound on the loss in (2). Sending the budgets to infinity for each large fixed $V$ proves $P_V=p_1(V)$ and $P_V^0=p_0(V)$ as used in Sections 2 and 3.

The result allows energy scales and temperatures to grow. In particular the shared internal groups in the many-mode construction have temperatures proportional to $V$. Neither the degree of the rational implementation nor any of its delays is controlled. The constants in the finite resource rates need not stay bounded in a joint limit with $q\downarrow0$.
