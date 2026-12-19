# Finite and asymptotic bounds for directional reservoirs

**Proposed refinement with integer and rational certificates.** Consider the directional model of *Sharing floating probes across energy-dependent paths* and *A probe must follow one line across the whole energy axis*. The lead temperatures are 2 and 1, chemical potentials 0 and 2, and each lead has one mode. Scattering is unitary and may depend on energy without a reciprocity condition. Each floating Fermi probe has any finite number of modes and balances both particles and energy. We use $k_B=h=1$ and impose no efficiency constraint.

Let $m(p)$ be the minimum reservoir count for power at least $p$. The bounds are

| Power $p$ | Necessary | Sufficient |
|---:|---:|---:|
| 0.6900 | 94 | 104 |
| 0.6990 | 1,032 | 1,052 |
| 0.6999 | 13,420 | 13,562 |

Writing $P_*=\sqrt{4+\pi^2/3}-2$, we also obtain
$$
 1.014909\le\liminf_{p\uparrow P_*}(P_*-p)m(p)
 \le\limsup_{p\uparrow P_*}(P_*-p)m(p)\le1.024972.
$$
At power $0.6999$ the finite interval is 142 reservoirs wide. The asymptotic interval is about 43% narrower than $[1.00756,1.02523]$. The separate crossing argument in *A spacing loss from crossing straight lines* identifies an obstruction to attaining a continuum relaxation. The exact leading constant remains unknown.

## Inherited identities and notation

The proofs use the entropy identity, active-gap cut argument, path routing and finite-channel completion of the two companion papers. The physical roles of those inputs are as follows. Write $F(x)=(1+e^x)^{-1}$ for the occupation at $x=(E-\mu)/T$, $g=-F'$, $\phi=\sqrt g$, $c=\pi^2/6$, $I_*=P_*/2$, $\kappa=(2+P_*)/3$. Each lead return has a Fermi representative matching its integrated particle and energy moments. At achieved power $P$ these representatives have chemical potentials $-P/2$ and $2+P/2$. Put $A(P)=5-(P+P^2/4)/c$. The two representative temperatures satisfy
$$
 (T'_H)^2+(T'_C)^2=A(P),\qquad
 \Delta S=2c(T'_H+T'_C-3)\le 2c(\sqrt{2A(p)}-3)\sim\kappa(P_*-p).
$$
Here $\Delta S$ is the integrated sum of the directed binary relative entropies from inputs to destination targets, weighted by transmission probabilities. The targets are the probe inputs and the lead representatives.

The limiting external arguments are $a=E/2$, $b=E-2$, $u=2(E+I_*)/3$, $v=2(E-2-I_*)/3$. On the line of arguments at each energy, an interval between consecutive external arguments is active if the counts of lead inputs and representatives on its left differ. The row and column constraints force at least unit total crossing weight across each active cut. For the limiting endpoints the two active intervals are the gaps between $a,u$ and $b,v$ below energy 4, and between $b,u$ and $a,v$ above 4.

## A finite cost for varying prices between probes

The following estimate lets us use finely divided price regions in a finite-reservoir exclusion. It charges changes of price even if the region contains very few probes.

For a single directed edge let $z$ be its argument length and $d=\int\phi(x)\,dx$ its angular length. Its divergence is at least
$$
 \frac{d^2}{2+z/2}. \tag{1}
$$
Indeed in angular coordinates the divergence is the integral over the ordered half of the square of the ratio $\phi(x_1)/\phi(x_2)$ with the earlier point in the numerator, as in the single-edge calculation of the finite-count paper. Since $|(\log\phi)'|\le1/2$, symmetrization bounds this integral below by half the energy of the angular length measure for the kernel $e^{-|x-y|/2}$. On $[0,z]$ the measure $\sigma=\delta_0+\delta_z+dx/2$ has constant potential 2 for this kernel. The kernel is positive semidefinite because
$$
 e^{-|x-y|/2}=\int_{-\infty}^{\min(x,y)}e^{-(x-t)/2}e^{-(y-t)/2}\,dt .
$$
Cauchy–Schwarz against $\sigma$ gives (1), including either orientation of the edge.

Take disjoint active intervals at each energy. They may be trimmed subintervals of wider strips. Give each full strip a nonnegative piecewise constant price $q$ across the argument axis, extended by zero outside. Strips have disjoint interiors. Assume the combined line price obeys
$$
 \int q(E,sE+t)\,dE\le B\qquad(s>0,\ t\in\mathbb R).
$$
The same bound holds for the left limits in the argument coordinate, by translating lines downwards and taking a limit. For each full strip let $V_+(q)$ be the sum of positive jumps of the price, including entry from zero, $Z$ its argument width and $q_{\max}$ its maximum. Set
$$
 W=\int\sum_{\rm strips}\left[V_+(q)+q_{\max}Z/4\right]dE,
 \qquad
 J=\iint_{\rm retained}\sqrt{q(E,x)}\phi(x)\,dx\,dE.
$$
Then for $m$ reservoirs,
$$
 \boxed{\displaystyle\Delta S\ge \frac{J^2}{2(m B+W)}.} \tag{2}
$$

To verify this, split the retained interval in each strip at every interior probe location. Directed divergence is superadditive under ordered splitting. Thus (1) and the active cuts charge at least $d^2/(2+z/2)$ on every resulting gap. Write $q^*$ for the maximum price on the open gap. Its contribution to $J$ is at most $d\sqrt{q^*}$. Across one retained interval, the sum of the gap maxima is at most $V_+(q)$ plus the sum of the left prices at the interior probe locations. For the first gap, count positive jumps from the start of the full strip. For the others, start at the left price at the preceding probe and count positive jumps from that point through the gap. No jump is used twice, even if the first gap starts inside a price cell. Also $\sum q^* z\le q_{\max}Z$. Summing and integrating therefore bounds the total of $q^*(2+z/2)$ by $2(mB+W)$. Cauchy–Schwarz proves (2).

## The price witness and finite exclusions

The generator in `prices.py` uses the same inward strips as the previous affine-line certificate with $0.34998<I_*<0.35$. Its central energy grid has step $1/6$ between $-12$ and 11, augmented by both enclosures of every crossing and the listed tail breaks from $-26$ to 22. It omits slabs narrower than $10^{-4}$. Each strip is partitioned into 18 equal parts in the argument coordinate. The 5,544 prices in `fine.txt` are integers in units of $10^{-10}$. The verified values satisfy
$$
 B=1.00024,\qquad W<4.290562,\qquad J_*\ge1.351761,
$$
where $J_*$ is the untrimmed angular sum evaluated using the full precision of the rational checker. For $W$ use the maximum argument width on each slab. Trimming to actual active gaps as the representative states converge preserves $J$ in the limit. Inequality (2) and the unrounded $J_*$ bound give the claimed lower asymptotic constant.

For finite targets, test one below the desired necessary count. Set $s=\sqrt{2A(p)}$ and start with $d=3$ as a lower bound on $T'_H+T'_C$. With $r=\sqrt{2A(p)-d^2}$ both temperatures must belong to $[(d-r)/2,(s+r)/2]$. Enclose the chemical potentials by $[-0.349987791,-p/2]$ and $[2+p/2,2.349987791]$. At each energy the argument extremizers on a parameter box occur at its corners.

If the representative bounds the upper side of its limiting strip, retain points below all four corner lines. For a lower side retain points above all four. The other representative must stay strictly on its original side of the strip. The code checks this explicitly at both ends of every slab for every corner, sufficient by linearity. Thus the retained portions remain active. They are intervals, and no price variation charge needs to be added for the new endpoint. Intersections of lines partition each price cell into pieces for exact integration of the bounded angular interpolant. Denote the resulting lower bound in (2) by $D$. If $D>2c(s-3)$, the proposed count is impossible. Otherwise raise $d$ to at least $3+D/(2c)$ up to downward rounding and repeat. Smaller counts are excluded by monotonicity.

## Verifying every affine line

For a generic slope the integrated price is continuous and piecewise affine in the intercept. The maximum is attained on a line through a polygon vertex, as in the affine-line paper. Open polygons give lower semicontinuity at exceptional slopes. Slopes above 1,024 spend at most $70/1024$ energy length in $|x|\le35$, and every price is at most one.

The new checker `jump.cpp` aggregates vertical price jumps on their common supporting lines. A polygon of price $q$ adds $q$ to the jump at its lower side and $-q$ at its upper side, over the polygon's energy interval. The resulting 142 signed step functions are integrated separately. For a side $x=aE+b$ and a line of slope $s$ through vertex $(E_*,x_*)$, the jump contributes on exactly
$$
 (s-a)(E-E_*)>aE_*+b-x_*.
$$
On any open slope interval avoiding $a$, the cutoff $E_*+(aE_*+b-x_*)/(s-a)$ is monotone or constant. Enclose it from both ends. Use the wider energy range for the positive part of a jump and the narrower range for the magnitude of its negative part. Sum these upper bounds over the 142 sides. Start with intervals between successive side slopes and bisect whenever the sum exceeds the cap. The final replay covers 5,897 vertices and 1,067,572 terminal slope intervals.

Coordinates are integers at scale $48{,}600{,}000{,}000$ and slopes at scale $108\cdot2^{37}$. Quotients for cutoffs are evaluated in signed 128-bit arithmetic, clamped outside the energy domain and padded by one coordinate unit on each side. Vertex and cutoff products are below $10^{30}$ in magnitude. Even using the sum of all absolute prices over all energy widths leaves signed integrals below $10^{28}$. Slopes, coordinates and individual jump heights fit signed 64-bit integers. The replay includes undefined-behavior sanitization.

## Finite cost for a segmented path

We use the construction of the previous affine-line paper. Use power $P=p$ and equal representative temperatures $t=\sqrt{A(p)/2}$. The two paths connect the input arguments to their corresponding representative arguments by polygonal curves in slope and intercept. On each segment $j$ subdivide into $n_j$ equal steps and put a probe at each endpoint except the initial one. For $E>4$ erase the overlapping interval $[\max(a,v),\min(b,u)]$ of the two original chains, now using the actual representatives. Traverse the retained portions with the interior chain arguments sorted in the required direction, end at the appropriate representative probe and return each representative emission to its own lead. This is a measurable permutation. All unused probes reflect. Each traversed gap lies inside an original step of the supplying chain by continuity of the polygonal path. Gaps have disjoint interiors even if a path doubles back.

For an argument gap of width $z$ in either direction its divergence is at most
$$
 \left(\frac z2+\frac{z^2}{12}\right)\int_{\rm gap} g(x)\,dx . \tag{3}
$$
In the directed coordinate $0\le y\le z$ the divergence is $\int_0^z (z-y) g(x_0\pm y)\,dy$. Since $|(\log g)'|\le1$, the ratio of this density $g$ to $e^{-y}$ is nondecreasing. Thus its normalized mean $y$ is at least the one for $e^{-y}$ by the nonnegative covariance of increasing functions. The coefficient is bounded by $z/(1-e^{-z})-1\le z/2+z^2/12$. The last inequality is equivalent to $(1+x^2/3)\sinh x\ge x\cosh x$ for $x=z/2$, which follows term by term from the positive power series.

Let $w_j(E)$ be the segment's argument width, and $G_j(E)$ the integral of $g$ over its intersection with the retained portions of its own chain. Summing (3) with $z\le w_j/n_j$ bounds total routing loss by
$$
 \sum_j\left(\frac{B_j}{n_j}+\frac{C_j}{n_j^2}\right),\qquad
 B_j=\tfrac12\int w_jG_j\,dE,\qquad C_j=\tfrac1{12}\int w_j^2G_j\,dE.
$$
Whenever this is strictly below $2c(2t-3)$ the finite-channel completion of the first paper balances the probes exactly. The two terminal probes have the same slope and different intercepts. All other slopes are strictly ordered on opposite sides of that common slope, giving distinct noncollinear states as required.

The entries in `paths120.json` are in billionths and give 119 interior points per chain. For finite witnesses take every 30th, sixth or third interior point respectively, keeping both endpoints in each case. Start with one step per segment and add steps in order of largest marginal decrease in the displayed bound until it falls below the entropy budget. The chosen counts give the following directed bounds, all in units of $10^{-12}$.

| $p$ | Routing cost at most | Entropy at least |
|---:|---:|---:|
| 0.6900 | 8,894,726,681 | 8,957,290,961 |
| 0.6990 | 877,072,978 | 877,816,578 |
| 0.6999 | 68,019,926 | 68,020,381 |

For the asymptotic result keep all 120 segments on each path and use the limiting endpoints in $B_j$. Give each segment asymptotic fraction proportional to the square root of its certified upper bound. The $C_j$ terms are lower order. By the same dominated convergence and strict budget argument as in the previous paper, the upper coefficient is bounded by the square of the sum of those roots divided by $\kappa$. The two partial sums are below $0.440728$ and $0.519724$. The final bound uses the full rational upper estimates.

## Arithmetic for the paths

The checker splits energies in $[-64,64]$ at every relevant line crossing and also every two units for finite counts. The limiting endpoints use $0.349987789<I_*<0.349987791$. Actual finite representatives are enclosed on this range by two parallel lines per endpoint with intercept padding $10^{-10}$, after explicitly checking the slope error times 67. Use the widest segment and strip enclosures and erase only the guaranteed common overlap. Within a resulting cell all argument endpoints and width bounds are affine. On a retained portion $[a,b]$ the inner integral is $F(a)-F(b)$. Multiply the integral for $B_j$ on that energy cell by the maximum width divided by six to bound the corresponding $C_j$ contribution.

As in the previous paper the grid uses directed integer exponentials, exact integration of linear interpolants and integer square roots. Its spacing is $1/G$ with $G=8192$. For $\phi$ use uniform interpolation error $1/(32G^2)+10^{-14}$. For $F$ a sharper error on the tails is helpful. If $L$ is the interpolant, then
$$
 |F(x)-L(x)|\le \frac{\min(L(x),1-L(x))}{4G^2}+2\cdot10^{-14}.
$$
Indeed $|F''|\le\min(F,1-F)$ and both $\log F$ and $\log(1-F)$ have derivative magnitude at most one. Thus the usual interpolation estimate gives $|F-L|\le e^{1/G}\min(F,1-F)/(8G^2)+10^{-14}$ using the certified node errors. Move the error term in $\min(F,1-F)\le\min(L,1-L)+|F-L|$ to the left. The integrated minimum with a nonnegative width is at most the minimum of the two integrals.

On both tails $w_j\le|E|/2+4$ and $G_j\le e^{2-|E|/2}$. Integration adds at most $74e^{-30}$ and $457e^{-30}$ to $B_j,C_j$ respectively. An 80-term positive series lower bounds $e^{30}$.

The prices were found by alternating a numerical convex fit on sampled lines with searches for lines exceeding the cap. The path points were obtained by numerical minimization of the sum of segment square roots, using uniform slope steps and varying the intercepts. These searches are not needed to check the witnesses. Only the stated rational bounds and integer line checks enter the certificates.
