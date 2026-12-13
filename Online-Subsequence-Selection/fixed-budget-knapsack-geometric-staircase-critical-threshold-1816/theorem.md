# The exact exponential threshold for a geometric staircase in online knapsack

**Abstract.** For a family of continuous nondecreasing lower tails we compute the loss of fluid reoptimization relative to the optimal online rule up to one bounded error **at every horizon and every bounded positive capacity**. The answer is a logarithm of distance to the nearest critical load, truncated at the finite noise scale. This gives an exact exponential tail rate on full dyadic blocks, including the logarithmic growth of the critical exponential moment, and a complete strong $A_p$ classification for all real powers of the exponential gap. See [Peaks, critical moments and all strong power classes](consequences.md) for the precise statements and proofs of these consequences. The argument compares a bounded Gaussian control to two different stationary problems, one at coarse and one at fine scales.

## 1. Family and pointwise result

One iid positive size is revealed at each of $n$ periods. Acceptance is irrevocable, uses that size from an initial capacity $0<x\le B$ and earns one. Never exceed the available budget. Write $F$ for the CDF,
$$
 m(s)=\int_0^s t\,dF(t),\qquad Q(s)=\int_0^s t^2\,dF(t).
$$
Let $V(n,x)$ be the optimal expected online count and $D(n,x)$ the expected count from accepting a size exactly when feasible and at most $m^{-1}(y/k)$, with $y$ unspent and $k$ periods left including the current period. At zero capacity accept nothing; outside a fixed small-load range use any fixed Borel feasible continuation (this affects boundedly many periods). Put $G(n,x)=V(n,x)-D(n,x)$. This is a deterministic gap of expectations, not a sample-path deviation.

Fix $1<\rho\le2$ and $s_j=\rho^{-j}$ for $j\ge j_0$, with $s_{j_0}<\rho-1$. Let $\theta$ be a fixed smooth nondecreasing step, zero on $(-\infty,0]$ and one on $[1,\infty)$. Use the density
$$
 f(v)=A\frac{s_j}\rho\left[1+(\rho-1)\theta((v-s_j)/s_j^2)\right],
 \qquad s_j\le v<\rho s_j.
$$
Put $f(0)=0$ and $f(v)=A s_{j_0}(1-\theta(v-\rho s_{j_0}))$ for $v\ge\rho s_{j_0}$, with $A$ normalizing mass. This is continuous and nondecreasing near zero, with $f(v)\asymp v$ there. In particular it lies in [Arlotto–Xie's 2020 typical class, Definition 1](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=3): $F(\lambda v)\le\lambda F(v)$ near zero for $0<\lambda<1$, and $v^3 f(v)$ is nondecreasing there. The law for $\rho=9/8$ is [the exposure example, 1802 §6](https://github.com/blakestone-x/math/blob/14475c477e1693837f5fd6c0b1da17c32eea9559/Online-Subsequence-Selection/fixed-budget-knapsack-reoptimization-exponential-exposure-1802/theorem.md).

Write
$$
 c_\rho=\frac{\rho^2-1}{2(\rho^3-1)},\qquad
 d_\rho=\frac{\rho^3-1}{3(\rho^4-1)},\qquad
 \kappa_\rho=\frac{d_\rho}{4}\big(1+\rho-2\nu(\rho)\big)>0 .
$$
The matching root $\nu(\rho)$ is defined precisely in [the two-slope calculation, 1780 §4](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/theorem.md), called **Transition** below. Namely it is the unique $\nu\in(1,\rho)$ with $b(\nu)+b(\nu/\rho)=0$, where $b(v)$ is the peak location of
$\Phi_v(t)=\int_0^\infty w^{-v}e^{-(t+w)^2/2}dw$ for $0<v<1$ and the peak location on $[0,\infty)$ of $\Phi_v=-\Phi_{v-1}'$ for $1<v<2$; put $\Phi_1(t)=e^{-t^2/2}$ and $b(1)=0$. Positivity is the strict separation in Transition (12).

Define the critical set and distance
$$
 \mathcal T=\{\log(1/m(s_j)):j\ge j_0\},\qquad
 d(n,x)=\operatorname{dist}(\log(n/x),\mathcal T).
$$
Logs are natural; $\log^+ r=\max(0,\log r)$.

**Theorem 1.** Uniformly for all integers $n\ge1$ and all $0<x\le B$,
$$
 \boxed{\quad G(n,x)=
  2\kappa_\rho\log^+\!\left(\frac{1}{\max\{d(n,x),(n x^2)^{-1/6}\}}\right)+O(1).\quad}   \tag{1}
$$
Constants depend on the fixed law and fixed $B$. In particular the distances here are to **actual** critical loads. The exponent $1/6$ reflects the finite scale at the active threshold; taking the logarithm without truncation would give an infinite answer at an exactly aligned capacity.

## 2. The bounded-control input

We use the analytic Gaussian representation and common finite-control cap of [the bounded correction, 1800](https://github.com/blakestone-x/math/blob/6b54720a11bee9769b08d1033cf8beb5a80a73ad/Online-Subsequence-Selection/fixed-budget-knapsack-bounded-control-correction-1800/theorem.md), called **Control**. The passage to all $x\le B$ also follows from [1802 §2](https://github.com/blakestone-x/math/blob/14475c477e1693837f5fd6c0b1da17c32eea9559/Online-Subsequence-Selection/fixed-budget-knapsack-reoptimization-exponential-exposure-1802/theorem.md), but we recall the parameter changes to specify uniformity.

Take $x/n$ sufficiently small and put
$$
 s=m^{-1}(x/n),\quad q=m(s),\quad a=q/s,\quad
 \sigma_s^2=Q(s)/(s q),\quad T=\log(x/s).
$$
Then $q\asymp s^3$, $a\asymp s^2$, $\sigma_s^2\asymp1$, and $x/s\asymp(n x^2)^{1/3}$. We may suppose $x/s$ larger than a fixed constant. Indeed for small load with $x/s$ bounded the price $1/s$ bounds all achievable expected counts by $nF(s)\asymp x/s$, and the main term of (1) is bounded too. When $x/n$ is not small, $n$ itself is bounded and so is the right side.

Define
$$
 \phi_s(v)=1-\frac{s}{m^{-1}(q(1+v))}\quad (|v|\le1/4),
$$
extended linearly with slope one past each end. Put $g_s(v)=\int_0^v\phi_s(u)\,du$,
$U_t(z)=e^t g_s(e^{-t/2}z)$, and let $P_r^s$ average at $e^{-r/2}z+\sigma_s\sqrt{1-e^{-r}}Z$ for a standard normal $Z$. The stage functions are
$$
 A_t=P_t^s g_s+\int_0^t P_r^s U_{t-r}\,dr,\qquad
 r_t^s(z,w)=A_t'(z)w-U_t(z+w)+U_t(z).
$$
Choose any sufficiently large **fixed** control cap $K$. For $m_0$ steps of duration $\delta=T/m_0$, start at $z_0=0$. At step $i=0,\ldots,m_0-1$, remaining time $t_i=T-i\delta$, choose $|w_i|\le K$ before the independent standard normal $Z_{i+1}$, collect $\delta r_{t_i}^s(z_i,w_i)$ and set
$$
 z_{i+1}=e^{-\delta/2}z_i-2(1-e^{-\delta/2})w_i+
               \sigma_s\sqrt{1-e^{-\delta}}\,Z_{i+1}.
$$
Adapted policies may use all previous normals. Then
$$
                  G(n,x)=\lim_{m_0\to\infty}
     \sup\mathbb E\sum_{i=0}^{m_0-1}\delta r_{t_i}^s(z_i,w_i)+O(1).        \tag{2}
$$
Control §§3–4 give existence of the limit and a uniform cap from uniform positive upper and lower slope bounds for $\phi_s$ and compact positive variance bounds. Its discrete comparison uses $L=k a$ with $L\le x/s\le B/s$, so $a\lesssim_B L^{-2}$, and a current capacity $y\le x\le B$ instead of one. In the physical band $y/k$ is comparable to $q$ and $k F(m^{-1}(y/k))\asymp L$. The pre-stop loads in the rough bound used there are at most $B/i$ with $i$ periods left, still uniformly small before the prescribed stop. Thus the same signed comparisons apply, with the initial dual anchored at price $1/s$ and duration $T$, uniformly down to small $x$; this is precisely the specialization of 1802 §2, equation (5), with $F$ the ordinary CDF and unit rewards. This is the additive form, not the order comparison alone.

For all such finite controls and every step,
$$
                      \mathbb E(1+|z_i|^3)\le C_K .                         \tag{3}
$$
Indeed the sum of weighted controls is bounded by $2K$ absolutely and the sum of weighted Gaussian innovations is centered normal with variance at most $\sigma_s^2$. No independence between these two sums is needed.

## 3. Two scales of the running reward

Work first at the physical distance
$$
 D=\min_{j\ge j_0}|\log(s/s_j)|,\qquad
 l=\min\{T,2\log(1/D)\},
$$
where the second term is $+\infty$ at $D=0$. For small enough $s$, $0\le D\le(\log\rho)/2<1$. Since $v m'(v)/m(v)\asymp1$ near zero, $D\asymp d(n,x)$, with simultaneous zeros. Both minima use the same *set* of anchors, not necessarily the same nearest index.

Write $c_+=c_\rho$, $c_-=\rho c_\rho$, $\sigma^2=d_\rho/c_\rho$, and
$$
 g_0(z)=\tfrac12 c_{\operatorname{sgn}z}z^2,\qquad
 g_0^*(p)=p^2/(2c_{\operatorname{sgn}p})
$$
with both values zero at zero. For an anchor $s_j$ nearest to $s$ on the log scale,
$$
 m(s_j)=A c_\rho s_j^3+O(s_j^4),\qquad
 Q(s_j)=A d_\rho s_j^4+O(s_j^5).
$$
Indeed replace each transition by its upper plateau and sum the geometric series over indices $i>j$. The layer of width $s_i^2$ contributes errors $O(s_i^4)$ and $O(s_i^5)$ respectively. Also $s/s_j=1+O(D)$, so
$$
                |\sigma_s^2-\sigma^2|\lesssim D+s.                          \tag{4}
$$

The following coarse bound holds on the entire line:
$$
                 |\phi_s(v)-g_0'(v)|\lesssim v^2+D+s.                        \tag{5}
$$
To prove it, take $D$ and $|u|$ smaller than sufficiently small constants depending only on $\rho$. The normalized moment
$m(s(1+u))/q$ has derivative $s^2(1+u)f(s(1+u))/q$ in $u$. There is just one transition nearby. Outside $|u|\lesssim D+s$ this derivative is $1/c_{\operatorname{sgn}u}+O(|u|+D+s)$ by the two plateau heights and the formula for $m(s_j)$. Inside the omitted strip it is bounded. Integrate from zero and invert the piecewise linear term, using the uniform local slope bounds and preserving the sign of $u$. Replacing the relative threshold shift $u$ by $1-1/(1+u)$ adds $O(u^2)$. This proves (5) near zero. For $|v|$ or $D$ bounded away from zero the global Lipschitz estimates and vanishing at zero suffice.

When $l<T$, necessarily $D>e^{-T/2}=\sqrt{s/x}\ge\sqrt{s/B}$. In particular $s=o(D)$ uniformly as $s$ decreases. The density is then constant on $s(1+u)$ for $|u|\le c_1D$ with a fixed $c_1>0$. In fact this neighborhood stays a relative distance at least a fixed multiple of $D$ from all the geometric endpoints, whereas any nearby rising layer has relative width $O(s)$. With $\tilde c=q/(s^2 f(s))\asymp1$ we obtain
$$
                  |\phi_s(v)-\tilde c v|\lesssim v^2/D .                     \tag{6}
$$
Indeed local integration gives the normalized moment $1+(u+u^2/2)/\tilde c$ there. Invert on a small fixed multiple of $D$, then use global Lipschitz bounds outside it.

Use the weighted norm $\|f\|_*=\sup_z|f(z)|/(1+z^2)$. The operators $P_r^s$ and the analogous $P_r$ with variance parameter $\sigma^2$ are bounded in this norm uniformly in $r,s$. The derivatives obey
$$
 U_t'(z)=e^{t/2}\phi_s(e^{-t/2}z),\qquad
 A_t'=e^{-t/2}P_t^s\phi_s+\int_0^t e^{-r/2}P_r^s U_{t-r}'\,dr .             \tag{7}
$$

**Coarse times** $0\le t\le l$. Let $U_D,U_V$ denote the reoptimized and optimal stationary potentials of Transition (8)–(11) at $c_\pm,\sigma$ as above (the subscript on $U_D$ denotes reoptimization). They obey
$$
\begin{split}
 \lambda_D&=\tfrac12\sigma^2 U_D''-\tfrac z2 U_D'+g_0,\quad
             \lambda_D=\sigma^2(c_++c_-)/4,\\
 \lambda_V&=\tfrac12\sigma^2 U_V''+\tfrac z2 U_V'-g_0^*(U_V'),\quad
             \lambda_V=\sigma^2 c_+\nu(\rho)/2 .
\end{split}
$$
Their second derivatives are bounded and Lipschitz, and their first derivatives equal $g_0'+O(1)$. Thus $\lambda_D-\lambda_V=\kappa_\rho$. The first equation gives
$$
                 U_D'=\int_0^\infty e^{-r/2}P_r g_0'\,dr .
$$
Indeed differentiate $P_r U_D$ in duration using the Gaussian formula and integration by parts, obtaining $P_r(\lambda_D-g_0)$, integrate to a finite duration, and differentiate in space. The terminal derivative $e^{-r/2}P_r U_D'$ tends to zero by its linear growth bound.

By (5) and (7),
$$
 \|U_t'-g_0'\|_*+\|A_t'-U_D'\|_*
       \lesssim (1+t)e^{-t/2}+(D+s)e^{t/2}=:E_c(t).                           \tag{8}
$$
For the first term (5) costs $O(e^{-t/2}+(D+s)e^{t/2})$. For the second, convolve this estimate against $e^{-r/2}$ at $t-r$. The initial term and stationary tail beyond time $t$ cost $O(e^{-t/2})$, while replacing $P_r^s g_0'$ by $P_r g_0'$ costs $O(D+s)$ before the kernel weight by (4) and coupling with the same normal.

**Fine times** $l<t\le T$ if any. By (6) and Lipschitz continuity, for every $t\ge0$
$$
          \|U_t'-\tilde c z\|_*\lesssim\min\{1,e^{-t/2}/D\}.
$$
Since $l=2\log(1/D)$, (7) now gives
$$
 \|U_t'-\tilde c z\|_*+\|A_t'-\tilde c z\|_*
             \lesssim(1+t-l)e^{-(t-l)/2}=:E_f(t) \qquad(t>l).                \tag{9}
$$
Use (7) also for the pure linear slope, on which it returns that same slope exactly. In the convolution split at $r=t-l$: the exponential part on $r\le t-l$ gives the factor $t-l$, while the remaining part uses the bound one. In particular there is **no factor $l$** in (9).

For $|w|\le K$ the corresponding approximations to the stage rewards are
$$
 \tilde r_t(z,w)=
 \begin{cases}
 U_D'(z)w-g_0(z+w)+g_0(z),&t\le l,\\
 -\tilde c w^2/2,&t>l.
 \end{cases}
$$
Subtract and integrate the derivative errors over the segment from $z$ to $z+w$. Equations (8)–(9) bound the error by $C_K(1+z^2)E_c(t)$ or $C_K(1+z^2)E_f(t)$ respectively. Thus **uniformly over all finite controls** and $0<\delta\le1$, replacing the reward in (2) by $\tilde r$ changes each expected total by $O(1)$. Use (3) and geometric summation of the error envelopes: $(D+s)e^{l/2}\le1+\sqrt{B s}$, and the sums of step weight times $(1+r)e^{-r/2}$ on either regular time mesh starting at nonnegative $r$ are bounded. The state dynamics have not been changed.

## 4. The coarse control and proof of Theorem 1

Let $U=U_D-U_V$, so $U'$ is bounded. Write $\mathcal L=\sigma^2\partial_{zz}/2-z\partial_z/2$. The two stationary equations give, for $t\le l$,
$$
 \mathcal L U(z)+\sup_{|w|\le K}\{\tilde r_t(z,w)-wU'(z)\}=\kappa_\rho .     \tag{10}
$$
Indeed the unrestricted supremum is $g_0(z)+g_0^*(U_V'(z))-zU_V'(z)$ by translation. It is attained at $w=(g_0^*)'(U_V'(z))-z$, bounded independently of $z$ by the Lipschitz derivative of the conjugate and $U_V'-g_0'=O(1)$. Enlarge the fixed cap in (2) initially to cover this feedback.

On each coarse step, conditional on $z,w$, Taylor expansion gives
$$
 \mathbb E[U(z')-U(z)\mid z,w]
   =\delta(\mathcal L U(z)-w U'(z))
       +O_K\big(\delta(D+s)+\delta^{3/2}(1+|z|^3)\big).                    \tag{11}
$$
In fact the mean increment is $-\delta(z/2+w)+O_K(\delta^2(1+|z|))$; its second raw moment is $\delta\sigma_s^2+O_K(\delta^2(1+|z|^2))$. Use (4) and the Lipschitz second derivative to bound the third-moment remainder. Equation (10) therefore bounds the expected total coarse reward from above by
$$
                   \kappa_\rho\, l+O_K(1+T\sqrt\delta).
$$
Here the coarse segment is the **last** $\lfloor l/\delta\rfloor$ steps, differing in duration from $l$ by at most $\delta$. The terminal and entrance terms telescope and are bounded in expectation by (3) and the bounded derivative of $U$. The variance error costs $O((D+s)l)=O_B(1)$ by the definition of $l$. The same estimate from below holds using the feedback attaining (10), regardless of the prior state history under the cap.

Fine rewards are nonpositive and vanish under the zero control. Thus use zero on fine steps followed by the coarse feedback for a lower bound, and drop all fine rewards for an upper bound. Taking the mesh limit for each fixed $n,x$ in (2), using the uniform replacement estimate of §3, gives $G(n,x)=\kappa_\rho l+O(1)$. This does not exchange a long-time limit with mesh convergence. Now $l=2\log(1/\max\{D,\sqrt{s/x}\})$, $D\asymp d(n,x)$ and $\sqrt{s/x}\asymp(n x^2)^{-1/6}$. Logarithmic shifts by these bounded factors cost $O(1)$, proving (1).

## 5. Interpretation, sources and numerical certificates

For the horizontal or vertical sampling of the [companion](consequences.md), the sharp exponential parameter is $1/(2\kappa_\rho)$, the natural inverse slope in (1). For instance it lies between $1670.5044$ and $1670.5045$ for $\rho=9/8$, and between $54.4478$ and $54.4479$ for $\rho=2$. The constants in the asymptotic bounds need not be small. At $\rho=2$ and unit capacity on the subsequence $n=\lfloor1/m(s_j)\rfloor$ the distance is $O(1/n)$, so (1) gives coefficient $\kappa_2/3=7(3/2-\nu(2))/270$ on $\log n$, consistent with Transition (2). At $\rho=9/8$ the companion refines the two exposure inequalities in 1802 (4), which assert the order but no exact rate.

[Arlotto–Xie, §9 (41)](https://people.duke.edu/~aa249/ArlottoXie-DSKP-LogNheuristic-SSY2020.pdf#page=21) motivates comparing these expectations; it does not specify a sampling measure over horizons or capacities. This law is **not** typical under the different [Arlotto–Kuo–Xie, 2026, Definition 1](https://arxiv.org/pdf/2611.37827#page=9), which requires convergence of inverse elasticity. Indeed $F(s_j)\asymp s_j^2$ and $F(s_j+s_j^2)-F(s_j)=O(s_j^3)$ while $f(s_j+s_j^2)/f(s_j)=\rho>1$. Thus $F(t)/(t f(t))$, bounded above and below by positive constants, cannot converge. Their distributional comparison concerns random accepted counts. The companion is also distinct from sharp bounds stated in terms of a whole class's lower-oscillation norm, such as [Zhang, 2026](https://arxiv.org/abs/2608.10892): our exponent concerns this particular deterministic function of two initial parameters. Literature checked 13 December 2026 UTC. No external priority, peer review or formal verification is claimed.

**Reproduction.** Run **python3 -IB verify.py** with assertions enabled and compare to **replay.txt**. The script uses rational arithmetic only. It checks (i) the two example constants, (ii) geometric shell moment identities coefficient-by-coefficient for the unknown step moments, and (iii) finite integer-window counts including anchors near either boundary. Neither the all-parameter pointwise theorem nor the classification is inferred by extrapolating these finite checks.

For (i), normalize $\Phi_v$ at zero. Elementary half-Gaussian integration and $\Gamma(z+1)=z\Gamma(z)$ give the signed logarithmic derivative
$$
   \frac{\Phi_v'(0)}{\Phi_v(0)}
    =\frac{v-1}{\sqrt2}\frac{\Gamma(1-v/2)}{\Gamma((3-v)/2)}
      \qquad (0<v<2).
$$
For $v>1$ differentiate the integral defining $\Phi_{v-1}$ using its differential equation. The squared gamma ratio $R(y)=\Gamma(y)^2/\Gamma(y+1/2)^2$ obeys $R(y)=(1+1/(2y))^2R(y+1)$ and $yR(y)\to1$, the latter by Jensen at gamma shapes $y$ and $y+1/2$, giving $1/y\le R(y)\le(y+1/2)/y^2$. The checker constructs rational Laurent polynomials bracketing $R$ on $y\ge32$: clear denominators in their recurrence defects and check the signed coefficients after translation by 32. Dividing each inequality by the exact recurrence shows the ratio of the trial to $R$ is monotone under unit steps in the indicated direction, with limit one. Forty steps of the recurrence then bound the required initial values. The two normalized series solutions of $\phi''+t\phi'+v\phi=0$ give alternating derivative series with decreasing absolute terms for $0<|t|<1/2$, since successive nonzero term magnitudes within a parity have ratio $(m+v)t^2/[m(m+1)]$ for degree $m\ge1$. The checker compares squares with known signs. At the lower and upper rational trials for $\nu$ the two derivatives at the indicated $t,-t$ are respectively both negative and both positive. By the unique peaks and strict monotone matching in Transition §4, this certifies the root bracket and hence the displayed parameter intervals.
