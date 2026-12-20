---
title: "Unequal step exponents and integer allocation of sparse resonances"
date: "20 December 2026"
geometry: margin=0.80in
fontsize: 11pt
---

## 1. The finite allocation rule

Take the scalar or two-port approximation problem of [weighted.md](weighted.md) with $J$ listed jumps of local exponents $\nu_i>0$. The weight near a jump in its coordinate is comparable to $|x|^{\nu_i-1}$. Include the jump at infinity when the two tails have different targets and comparable algebraic weights as there. As in the [sparse result](regimes.md), when different targets are present and the jump at infinity is omitted under a rapid tail assumption, require $\int_{|x|>W/3}\omega\le\varepsilon^2$ for some $W\ge1$ with $\log W=o(k)$. Compactly supported weights satisfy this throughout. Exponentially decaying weights satisfy it for $k\gg\log L$. No extra tail assumption is needed when the two targets agree there.

Suppose $k\to\infty$ and $k=o(L)$, where $L=\log(1/\varepsilon)$. Define
$$
 T_i=L/\nu_i,\qquad U_i=T_i-\log L,\qquad
 \mathcal A=\sum_i 1/\nu_i,\qquad
 \theta_i=\frac1{\nu_i\mathcal A}.
$$
Choose a distinguished index $j$, put $\sigma_j=-1$, $\sigma_i=1$ otherwise, and enumerate integers $N_i\ge0$ with $\sum_i N_i=k-1$. The $N_i$ are private location counts. One further location is shared. For a real $g\ge0$ set
$$
       B_i=\frac{U_i+\sigma_i g}{2N_i+1},\qquad
       E=\min_{j,N,g\ge0}\max\{g,B_1,\ldots,B_J\},
$$
where the minimization notation uses the just specified indices and counts. With this value of $E$, compute
$$
                 H=\min_{j,N,\,0\le g\le E}
                        \sum_i\theta_i e^{B_i-E}.                 \tag{1}
$$
These are finite searches with a one-dimensional convex minimization in each case. The same counts and width need not minimize both objectives.

**Proposed theorem.** The least degree with at most $k$ distinct locations satisfies
$$
                 \boxed{\displaystyle d_k\sim\frac{kL}{4e}e^E H .}      \tag{2}
$$
The construction retains the delay order of [weighted.md](weighted.md). We always have
$$
   \min_i\theta_i\le H\le1,\qquad E\sim\frac{\mathcal A L}{2k}.
$$
For a single compact-window jump this gives
$$
               d_k\sim\frac{kL}{4e}
                      \exp\left(\frac{L/\nu-\log L}{2k}\right).   \tag{3}
$$
The $-\log L$ in this formula affects the leading answer when $k$ is comparable to or smaller than $\log L$.

The proof extends the [lower contraction](../2026-12-19-modulo/unified.md) and the [shared pole synthesis](../2026-12-19-modulo/critical-upper.md) for twelve equal exponents. We give the changes for unequal lengths, including a bound allowing deletion of a widest pole without a case distinction, and explain the construction on the full compactified line.

To check the elementary bounds, the definition of $E$ gives $H\le1$. If all $B_i<E$ at a candidate in (1), there is an immediate contradiction for $g<E$, and for $g=E$ we can decrease $g$ slightly and use continuity. This gives the lower bound on $H$. Summing the inequalities $(2N_i+1)E\ge U_i+\sigma_i g$ gives the asymptotic lower bound on $E$, since $|g|\le E$ and the counts sum to $k-1$. The matching upper bound follows by taking $g=0$ and counts $\theta_i k+O(1)$. For $J=1$ the optimum has $g=E=U_1/(2k)$ in both problems. All minima exist by continuity and the growth of the first objective with $g$.

## 2. A lower bound with a common logarithmic width

Choose a real fractional linear chart of positive determinant in which all listed jumps $p_i$ are finite. The identity suffices if infinity is omitted. Otherwise put the chart singularity in a nonjumping interval. Such a change preserves degree and location count by bijection of either half-plane and boundedness of the rational probability at the point mapped to infinity. Weight comparability is preserved in every local chart, including the one originally at infinity. The case of the omitted jump at infinity requires only local lower estimates.

Take a candidate with $d\le C kL e^E$, sufficient by subsequences. Use its upper pole list $\zeta_l$ with multiplicities $m_l$, extended from the determinant if needed. Take disjoint small fixed disks about the finite jumps and assign a pole to each disk containing it. Use
$$
 \Gamma=\max_l\min(1,\Im\zeta_l),\qquad
              g=\min(E,-\log\Gamma).
$$
Delete one maximizing pole and let $j$ be its assigned cut, arbitrary if unassigned. Denote the remaining assigned counts by $N_i$. They sum to at most $k-1$. The list is nonempty at small losses since a constant cannot approximate the two sides of a jump.

We first note that
$$
                       c e^{-E}/k\le\Gamma\le e^{-g}.              \tag{4}
$$
Indeed, at any jump and small **fixed** radius $q$ the log attenuation of the product of the pole factors at $p_i+iq$ is at least $c_1 L$. To see this, orient the probability $w$ as an increasing step. Put $B_l(z)=(z-\zeta_l)/(z-\bar\zeta_l)$. Both $w\prod B_l^{m_l}$ and $(1-w)\prod B_l^{m_l}$ are analytic contractive above the line. The Poisson measures there of the two bands at distances $q/2$ to $2q$ are fixed positive constants. The respective wrong probabilities have Poisson integrals $O(e^{-L} q^{-\nu_i})$ on those bands. Jensen applied to the log modulus on the appropriate band and the bound one elsewhere give the estimate by adding the two analytic functions. If $\Gamma<q/2$ each pole contributes at most $C_q\Gamma$ per copy at this point. Thus $d\Gamma\gtrsim L$, proving (4).

Set
$$
 u=T_i+\log q,\qquad h_i=E-\sigma_i g,\qquad
 D=20\log k,\qquad A=100(E+10\log L).
$$
For the poles remaining at $i$ put $u_l=T_i+\log|\zeta_l-p_i|$ and
$$
         V_i(u)=\sum_{l\ {\rm remaining\ at}\ i}(m_l+1) f(u-u_l).
$$
On $D\le u\le T_i-h_i-D$, off a set of length $o(1)$, we claim
$$
                V_i(u)\ge\max\{c u,\nu_i u-C_1 A\}.              \tag{5}
$$
All constants may depend on the fixed list of jumps and exponents.

Here are the estimates for (5). On the upper semicircle of radius $q$ at this cut, a pole outside the assigned disk has log attenuation $O(q\Gamma)$ by direct substitution in $B_l$. Summing with weights $m_l+1$ gives $O(kL e^{-D})$. For the deleted pole at its own cut the distance from the cut is at least $\Gamma\gtrsim e^{-g}/k$ by (4) and the definition of $g$. Since $q\le e^{-E-g-D}$ there, the additional charge is at most $C(d+k)q/\Gamma=O(k^2L e^{-D})=o(E)$. For $u\le T_i/2$ both estimates improve to exponentially small errors in $L$ because $E=o(L)$. At $iq$ relative to the cut the preceding Poisson argument gives total attenuation $\gtrsim u$ for $u\ge D$ by replacing $e^{-L}q^{-\nu_i}$ with $e^{-\nu_i u}$. The radial majorant $f$ now gives the first term in (5).

For the second term use the [semicircle argument](../2026-12-19-repeated-poles/semicircle.md), Sections 2–4, with the asymmetric band of [unified.md](../2026-12-19-modulo/unified.md). In detail, remove logarithmic radii whose endpoint errors exceed $1/8$, of total length $O(e^{-\nu_i D})$. With $v=e^{-A/32}$ the three parameters for radial pole exclusion, endpoint disk radius in scaled units and angular cutoff are $v,v^2,v^3$. The exceptional radial pole intervals cost $O(kv)=o(1)$. As $dv=o(1)$ the product bounds in the endpoint disks stay bounded and the omitted arcs change $w$ by $O(v)$. Thus somewhere on the retained arc $q|w'|\ge1/(2\pi)$.

In scaled coordinates $x=(z-p_i)/q$ use $e^{-A}<|x|<e^{D/2}$ on the boundary. This remains inside the local hypothesis. The ordinary integral of the rescaled wrong probability in the band is $O(\exp(-\nu_i u+|\nu_i-1|A))$ since $D/2\le A$. Hence its exceptional length at threshold $\exp(-\nu_i u+(|\nu_i-1|+1)A)$ is $O(e^{-A})$. Only use this when $\nu_i u>C_1 A$ with $C_1$ large. The Poisson density is $O(v^{-3})$ and both omitted tails have combined mass $O(e^{-A}+e^{-D/2})$. Thus the bad mass is $o(E/L)$. The monotone-interval derivative bound and Jensen inequality of the semicircle proof give
$$
       \log\left|q w'\prod_l B_l^{m_l+1}\right|\le-\nu_i u+O(A)
$$
on this arc, since $\log(d+1)+\log(1/v)=O(A)$. At the point of large derivative discard the omitted pole charges, apply the radial majorants and enlarge $C_1$. This proves (5).

## 3. Constant demand after contraction

Contract the discarded gaps on each log axis, including the end portions, as in [transition.md](../2026-12-19-polarization/transition.md). Applying the same map to the centers only increases the potential, and the target decreases. This loses $o(1)$ in total length. We now give the target contraction for arbitrary slopes. Write
$$
 U_0=D+L/E^2,\qquad B=E-3\log E,\qquad
 Q_i(u)=\min\{1,\max(c/L,cu/L,(\nu_i u-C_1 A)/L)\}.
$$
Take $c$ in (5) smaller than every $\nu_i$. Keep the interval from $U_0$ to the contracted right endpoint. On it $Q_i(u)\ge E^{-5}$ for large $L$, already by $cu/L\ge c/E^2$. Apply to all coordinates the increasing contraction with derivative
$$
          \Phi_i'(s)=1+\frac1B\log\max\{Q_i(s-B),E^{-5}\}.
$$
For a center at distance at least $B$ from $u$, the length $B$ adjacent to $u$ contracts by at least $-\log Q_i(u)$ since $s-B\le u$ there. By the positive exponential series for $f$ this increases the potential contribution by a factor at least $1/Q_i(u)$. Add $Le^B$ mass per site. Any closer site now supplies $L$ alone, and the total extra mass is $o(kLe^E)$. Thus the transformed interval has constant demand $L$.

Its length is
$$
                P_i=U_i-E+\sigma_i g-T_i/E+o(k).                 \tag{6}
$$
Indeed $D+U_0=o(k)$, and for $u>B$ the integral of the logarithm in $\Phi_i'$ is $-T_i+o(L)$ by dominated convergence in $z=(u-B)/T_i$. The limit integrand is $\log z$ and $\log(\nu_i/(cz))$ dominates its absolute value. Divide by $B$ and use $T_i/B=T_i/E+o(k)$. The contribution for $u\le B$ is
$$
                  (1-U_0/B)_+\log\max\{c/L,E^{-5}\}
                    =-\log L+o(k).
$$
When $E\le L^{3/4}$ both sides apart from the remainder are $O(\log L)=o(k)$. Otherwise the maximum is $c/L$ and $(U_0/B)\log L=o(1)$. This proves (6).

Periodize all transformed sites with period $P_i$. Their total mass $M_i$ before or after periodizing then satisfies
$$
 M_i\ge L P_i G(N_i/P_i)
          =(1+o(1))\frac{L N_i}{4}e^{P_i/(2N_i)},\qquad
           \sum_i M_i\le d+k+o(kLe^E)                            \tag{7}
$$
by the [weighted circle inequality](../2026-12-19-polarization/lattice.md) and its small density estimate. Necessarily $N_i>0$. If some locations are unused, raise the counts $N_i$ to sum to $k-1$ in (7). The inequality survives since $G$ decreases.

We have $N_i/k\to\theta_i$. Indeed with $x=\theta_i k/N_i$, (6) and (7) yield $(1+o(1))Ex\le E+\log x+O(1)$. Using $\log x\le x-1$ gives $x\le1+o(1)$, and summing the counts proves the claim. Now
$$
 \frac{P_i}{2N_i}
       =E-1+(B_i-E)\left(1+\frac1{2N_i}\right)+o(1).
$$
This follows directly from (6) and $T_i/(2N_i E)\to1$. In particular the positive parts of $B_i-E$ are bounded by (7). For $z\le0$ we have $e^{z(1+1/(2N_i))}\ge e^z-1/(2eN_i)$ by $|z|e^z\le1/e$. Thus (7) gives
$$
             \frac{4e d}{kL e^E}\ge\sum_i\theta_i e^{B_i-E}-o(1)
                            \ge H-o(1).
$$
This is the lower estimate.

## 4. Widths achieving the allocation

Take counts, distinguished index and $g$ attaining (1). Then $B_i\le E+O(1)$ because every $\theta_i>0$. The bound on each $B_i$ gives $N_i/k\ge\theta_i-o(1)$ by the definition of $B_i$, and summing gives $N_i/k\to\theta_i$ and $B_i\sim E$.

In the case of different tail values and an omitted infinity jump, first assume $k=O(\sqrt L)$. Increase $W$ if necessary so that the omitted tail intervals lie outside all fixed jump collars, and use
$$
                    g\ \leftarrow\ \min(g,E-3\log W).
$$
This is nonnegative for large $L$ since $E\gtrsim k$ and $\log W=o(k)$. The change in every $B_i$ is $o(1)$ and the sum in (1) changes by $o(1)$. The case $k/\sqrt L\to\infty$ with such an omitted jump is treated at the end. In all other cases keep $g$ and allow arbitrary $k\to\infty$ with $k=o(L)$.

Work in the same chart as in Section 2. With $\gamma=e^{-g}$ take the common lower pole at $p_j-i\gamma$. At cut $i$ put $x=z-p_i$ for chart energy $z$, $c_i=p_j-p_i$, and
$$
 y_i=\frac{x}{1-\alpha_i x},\qquad
 \alpha_i=\frac{c_i}{c_i^2+\gamma^2},\qquad
 W_i=\frac{c_i^2+\gamma^2}{\gamma}.
$$
This map preserves the upper half-plane and sends the shared pole to $-iW_i$. The coefficients $\alpha_i$ are uniformly bounded. For working error $\xi$ a sufficiently small fixed multiple of $\varepsilon$, write $\ell=\log(1/\xi)$, $a_i=e^{-\ell/\nu_i}$. The terminal log width is
$$
                  V_i=\log(W_i/a_i)=T_i+\sigma_i g+O(1).
$$

Fix $\eta>0$ and use at every location of this gate the multiplicity $m_i$ equal to $L e^{B_i+\eta}/(4e)$ rounded up to a multiple of $2r_i$ as in [weighted.md](weighted.md), where $r_i=\max(1,\lfloor(\nu_i+1)/2\rfloor)$. Suppress subscripts temporarily within one gate. Require
$$
        F(v)=\nu v+14\log(2+v)+B_0,\qquad 0\le v\le V
$$
as the potential floor with large fixed $B_0$. Take the first log width at $v_1=\log(m/K)$ with $K=r(B_0+\nu+20)$. For $0\le v\le v_1$ this supplies $2K e^v\ge F(v)$ or more.

Use exactly $N$ gaps to reach $V$, so the last location is the shared one. With $B$ denoting $B_i$, first propose lengths
$$
 s_l=2(B+\eta-1-\log(l/N+\chi)),\qquad 1\le l\le N,\qquad
 \chi=\sqrt{1/N+N/L+\log L/L}.
$$
The mean of the logarithms tends to $-1$ by integral comparison. Therefore
$$
 v_1+\sum_l s_l=(2N+1)B+\log L+2N\eta+o(N)>V
$$
using the definition of $B_i$. Shorten all gaps by a common ratio to put the last site exactly at $V$. This ratio tends to one and all gaps tend to infinity. At the end of gap $l$ the coordinate $v_{l+1}$ satisfies
$$
                    F(v_{l+1})/L\le l/N+\chi .
$$
Indeed $v_{l+1}\le v_1+2lB+O(N)$ by the sum of absolute logarithms. Then $\nu\,2NB=L+O(E+\log L)$ and $v_1=O(E+\log L)$, so the additive error after division by $L$ is $O(1/N+N/L+\log L/L)=o(\chi)$. Thus the two adjacent sites pay at least $4m e^{-s_l/2}\ge F(v_{l+1})$ throughout each gap. The sum $\sum_l m e^{-v_l}=(1+o(1))K$ by the geometric tail.

Apply the gate formulas of [weighted.md](weighted.md), Section 2, to this list in $y_i$ with upper integration end $W_i$. That part of the proof only needs $W_i/a_i\to\infty$, the potential floor and the reciprocal width sum bound, all just proved. Its compensation of degree $\lceil4\ell\rceil$ uses the last location. The probability at the endpoint may be complemented to orient it. It has error
$$
 h_i(y)\le C e^{-\nu_i u}(2+u)^{-12}+C\xi^2,\qquad
 u=\log(|y|/a_i),\quad a_i\le|y|\le W_i/2.                       \tag{8}
$$
The constants are uniform for all sufficiently large $L$ at fixed $\eta$ and can be held fixed when taking a diagonal sequence $\eta\downarrow0$.

## 5. Completing the gate and the delay estimate

Take an endpoint arc $|z-p_i|\le\rho_i$ at each jump with $\rho_j=\rho\gamma$ and $\rho_i=\rho$ otherwise. Choose $\rho$ sufficiently small by fixed separation so the doubled arcs remain disjoint. On the doubled arcs $y_i$ has the sign of $x$, with $|x|/2\le|y_i|\le2|x|$ and $|y_i|\le W_i/2$. Thus (8) and the bound one for $|x|<2a_i$ give integrated local error $O(\xi)$ against the weight. On complementary arcs use the constant targets, splitting at infinity in the case of an omitted jump.

Use the single circle coordinate
$$
       e^{i\theta}=\frac{z-p_j-i\gamma}{z-p_j+i\gamma}.
$$
Convolve this arc partition with the normalized kernel proportional to
$$
 \left|\frac{\sin(M\theta/2)}{M\sin(\theta/2)}\right|^{2p},
 \quad p=\lceil4\ell\rceil,\qquad M=\lceil10\pi/\Delta\rceil.
$$
Here $\Delta=c_0\gamma$ for small $c_0>0$ when there is no omitted jump. In the case with an omitted jump use $\Delta=c_0\gamma/W^2$. For all chart energies being tested, an angular neighborhood of that radius can meet only arcs whose attached functions are valid there. For endpoint arcs this means within their doubled arcs, and for constant arcs on the correct side of every jump. Indeed the buffer between $\rho_i/2$ and $\rho_i$, and that between $\rho_i$ and $2\rho_i$, each subtend angles at least a constant times $\gamma$ by the derivative $2\gamma/((z-p_j)^2+\gamma^2)$. At a possible omitted jump the original chart is unchanged and we only test $|z|\le W/3$. The angular buffer to infinity is at least a constant times $\gamma/W$.

The kernel has trigonometric degree at most $pM$. Its mass beyond angular distance $\Delta$ is $O(M\sqrt p\,10^{-2p})=O(\xi^2)$, because the absolute ratio there is at most $1/10$, while its $2p$ power stays bounded below on $|\theta|\le1/(M\sqrt p)$. The latter follows from $\sin t/t\ge1-t^2/6$ for small $t$. Blend all the local probabilities and constant values by the convolved indicators as in [weighted.md](weighted.md). This gives a single bounded rational probability costing $O(\xi)$, plus $O(\varepsilon^2)$ on any omitted tails. The blend adds just the shared location, already present, and $O(LM)=O(Le^E)$ degree, using the adjustment in Section 4 if needed. The extra degree is $o(kLe^E)$.

The resulting lower denominator uses at most $1+\sum_i N_i=k$ locations and total degree at most
$$
       \sum_i(N_i+1)m_i+O(LM+JL)
         =\frac{kL e^E}{4e}\left(e^\eta H+o(1)\right).
$$
Pass back to the original energy before factoring into a two-port. There is no extra pole from the coordinate change, since all functions are bounded at infinity.

For the delay bound, a local pole at $y_i=-i u$ becomes $z=p_i-i u/(1-i\alpha_i u)$ of width $u/(1+\alpha_i^2 u^2)$. Every such $u$ is at most $W_i\le C e^E$. The total degree is $\exp(o(L))$, and the sum of $1/u$ with multiplicity in the local list is $O(1/a_i)$ by the first site estimate, including the $O(\ell)$ extra copies at $W_i$. Thus in the chart the sum of reciprocal widths for this gate is $O(1/a_i)+\exp(o(L))$. The masks add at most $O(LM/\gamma)=\exp(o(L))$.

If an initial change of chart was needed, write its inverse as $x=A_0-B_1/(z-z_\infty)$ for constants $B_1>0$, $z_\infty$ the chart position of the original infinity. Then each reciprocal width is multiplied by $|z-z_\infty|^2/B_1$. For a gate of a finite original jump,
$$
      |z-z_\infty|^2\frac{1+\alpha_i^2 u^2}{u}
         \le C(1/u+u)
$$
by the displayed pole formula. For the gate at $p_i=z_\infty$ the left side equals $u$, removing the narrow-scale cost altogether. The mask terms stay $\exp(o(L))$ as well. Hence the delay after factorization is $O(\max_{i\ {\rm finite}}\varepsilon^{-1/\nu_i})$. Letting $\eta\downarrow0$ diagonally proves the upper estimate in (2) in the cases considered.

Finally suppose there is an omitted jump with $k/\sqrt L\to\infty$. Here $E=\mathcal A L/(2k)+o(1)$ by the elementary bounds of Section 1 with rounding errors $O(L/k^2+\log L/k)$. At any minimizing choice for (1) use weights $p_i=(2N_i+1)/(2k+J-2)$ tending to $\theta_i$. Then
$$
     \sum_i p_i(B_i-E)=\frac{\sum_i U_i+(J-2)g}{2k+J-2}-E=o(1).
$$
The exponentials are bounded, so Jensen gives $H\ge1-o(1)$. Now use the upper estimate of [regimes.md](regimes.md), Section 6, on this subsequence, increasing $W$ to at least $\ell^2$ as needed. This covers all remaining sequences by extraction.

## 6. Reproducing the finite minimization

Run [allocate.py](allocate.py) with standard Python 3 and assertions enabled. For fixed $j,N$ put $p_i=2N_i+1$. To compute the first objective at this allocation, a candidate upper bound $Y$ is feasible precisely when
$$
 \max(0,U_j-p_j Y)\le
       \min\big(\{Y\}\cup\{p_i Y-U_i:i\ne j\}\big).
$$
Thus its minimum over $g$ is the maximum of zero, $U_j/(p_j+1)$, and $U_i/p_i,(U_i+U_j)/(p_i+p_j)$ over $i\ne j$. The second objective at fixed $j,N$ is a strictly convex exponential sum in $g$, evaluated by differentiating and bisecting or choosing an endpoint. At minimizing allocations $B_i\le E-\log\theta_i$, giving count lower bounds from any preliminary upper bound on $E$. The code also discards permutations among labels with identical exponents and identical distinguished status.

The [saved run](allocate.txt) compares this search with full enumeration in 28 small problems, tests (3), and compares the equal-exponent allocation for twelve jumps to the asymptotic residue formula in [unified.md](../2026-12-19-modulo/unified.md). For three unequal exponents it prints the allocation attaining (1) at each of fourteen consecutive budgets. These computations use floating point to illustrate the finite formula. They give no threshold of validity for the relative error in (2).

This is an AI-assisted mathematical derivation for independent review.
