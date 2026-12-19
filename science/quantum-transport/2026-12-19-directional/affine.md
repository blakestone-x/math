# A probe must follow one line across the whole energy axis

**Proposed computer-assisted refinement of the directional probe budget.** For the fixed-bias problem in *Sharing floating probes across energy-dependent paths*, let $m(p)$ be the least number of independently balanced Fermi probes capable of delivering power at least $p$. Then

$$
1.00756\ \le\ \liminf_{p\uparrow P_*}(P_*-p)m(p)
\ \le\ \limsup_{p\uparrow P_*}(P_*-p)m(p)\ \le\ 1.02523 .
$$

This narrows the previous interval $[0.8068,1.0623]$ by about 93% in width. The new lower bound charges a *single affine line* for all the energies at which a probe helps. The upper bound uses different numbers of probes on different portions of two polygonal paths. Equality of the two limits is open.

The model has $(T_H,T_C)=(2,1)$, $(\mu_H,\mu_C)=(0,2)$ and $k_B=h=1$. Each external lead has one mode, each probe may have any finite number of modes and must supply zero particles and energy after integration over the full real line. Measurable unitary scattering may depend on energy and need not be reciprocal. Power is twice the particle current leaving the hot lead. There is no efficiency constraint. The estimates count reservoirs, without a bound on extra modes or on equilibration time. They are asymptotic and do not impose a specific count at a finite power gap.

## Inputs from the probe-budget argument

Write $F(x)=1/(1+e^x)$, $x=(E-\mu)/T$, $g=-F'$, $c=\pi^2/6$ and

$$
P_*=\sqrt{4+2c}-2,\qquad I_*=P_*/2,\qquad \kappa=(2+P_*)/3.
$$

We use the entropy identity, single-edge angular bound and finite-channel completion from the companion argument. Here are their roles. Each returned lead distribution has a Fermi representative matching its first two moments. For power $P\ge p$ the representatives have potentials $-P/2$ and $2+P/2$, and the sum of their squared temperatures is $A(P)=5-(P+P^2/4)/c$. The integrated cost of all transmissions, each weighted by binary relative entropy from its input to its target, equals

$$
\Delta S=2c(T'_H+T'_C-3)\le 2c(\sqrt{2A(p)}-3)\sim\kappa(P_*-p).
$$

The target is the input of the destination probe or the representative of the destination lead. In particular $P\le P_*$ and the representative temperatures tend to $3/2$. Choosing equal representative temperatures at $P=p$ attains the entropy budget on the right. A directed permutation scheme with these exact lead returns can be completed to exact probe balance whenever its routing cost is strictly below this budget and the distinct probe states are noncollinear in $(\mu/T,-1/T)$. The completion uses additional internal channels.

The four limiting external arguments are

$$
a=E/2,\qquad b=E-2,\qquad u=2(E+I_*)/3,\qquad v=2(E-2-I_*)/3 .
$$

Call a gap of arguments active if the numbers of lead inputs and representatives below it differ. Every cut in that gap carries at least one unit of transmission weight across the cut, counting both directions together. Indeed the probe-channel row and column contributions cancel when subtracting the two totals on the lower side. For $E<4$ the active intervals run between $a,u$ and between $b,v$. For $E>4$ they run between $a,v$ and between $b,u$. In both cases they have disjoint interiors. Their lengths in angular coordinates are obtained by integrating $\phi(x)=\sqrt{g(x)}=1/(2\cosh(x/2))$.

## A lower bound coupling all energies

Take finitely many interior-disjoint open polygons $R_j$ in the $(E,x)$ plane with bounded coordinates, each vertical slice an interval inside one active gap of the limiting problem. Let $q_j\ge0$ and assume the following bound holds for every $s>0$ and $t\in\mathbb R$,

$$
\sum_j q_j\,\big|\{E:(E,sE+t)\in R_j\}\big|\le B. \tag{1}
$$

The bars denote ordinary energy length. Define $A_j=\iint_{R_j}\phi(x)\,dx\,dE$. Then

$$
\liminf_{p\uparrow P_*}(P_*-p)m(p)\ge
\frac{(\sum_j \sqrt{q_j}A_j)^2}{2\kappa B}. \tag{2}
$$

To prove this, take any sequence approaching the ceiling. The four endpoint arguments converge uniformly on the bounded energy range of the polygons. Trim both ends of each slice by a common amount in $x$ exceeding the largest endpoint error and tending to zero, omitting empty intervals. The resulting slices still lie in active gaps of the actual device. Isolated energy endpoints can be ignored. Denote their angular widths by $d_j(E)$. Let $n_j(E)$ count probes strictly inside the trimmed slice, once per reservoir regardless of channel count.

Clip arguments to a common bounded interval containing the polygons. Clipping decreases each relative entropy. In angular coordinates $\theta=2\arcsin\sqrt{F(x)}$ the edge cost is at least $h(r)=r^2/(2+Cr)$ for angular distance $r$, where $C$ bounds $|\sinh(x/2)|$ on the clipping interval. This convex function vanishes at zero and is superadditive. Split an edge at slice boundaries and all probe positions inside. At least unit weight crosses each resulting subinterval inside a slice. Summing the charges and using Jensen on at most $n_j+1$ pieces per slice yields

$$
\Delta S\ge\sum_j\int \frac{d_j(E)^2}{2(n_j(E)+1)+C d_j(E)}\,dE .
$$

Only energies in the corresponding polygon projections are included. By Cauchy–Schwarz,

$$
\left(\sum_j\sqrt{q_j}\int d_j(E)\,dE\right)^2
\le \Delta S\left(2\sum_jq_j\int n_j(E)\,dE+O(1)\right)
\le \Delta S(2m B+O(1)).
$$

The constant is independent of the device. The last step uses (1) on the one line $x=(E-\mu_i)/T_i$ followed by each probe. The left side tends to the numerator in (2) by bounded convergence. This proves (2).

### Certifying all lines

The file `rays.py` constructs 1,020 trapezoids, allowing triangular ends. In each energy slab cut the two active intervals inward using $0.34998<I_*<0.35$, and subdivide each in six equal parts in $x$. For clarity, with $u_0\le u\le u_1$ and $v_0\le v\le v_1$ from these bounds, the strips used away from the narrow crossing uncertainties are as follows.

| Energy range | First interval | Second interval |
|---|---|---|
| Below $-4I_*$ | $[u_1,a]$ | $[b,v_0]$ |
| From $-4I_*$ to $2-2I_*$ | $[a,u_0]$ | $[b,v_0]$ |
| From $2-2I_*$ to 4 | $[a,u_0]$ | $[v_1,b]$ |
| From 4 to $6+2I_*$ | $[b,u_0]$ | $[v_1,a]$ |
| From $6+2I_*$ to $8+4I_*$ | $[u_1,b]$ | $[v_1,a]$ |
| Above $8+4I_*$ | $[u_1,b]$ | $[a,v_0]$ |

The checker splits at both enclosures of every crossing and skips slabs of width below $10^{-4}$. Prices in `prices.txt` follow the generator order in units of $10^{-10}$. The resulting bounds are $B=1.0002$ and $\sum_j\sqrt{q_j}A_j\ge1.346832$.

Here is why the finite calculation proves (1). For fixed slope distinct from all nonvertical side slopes, total weighted length is continuous and piecewise affine in the intercept. Each polygon contributes a chord whose endpoint edges can change only at vertex incidences. The maximum occurs on a line through a vertex. Since polygons are open, the length functional is lower semicontinuous in the line parameters by Fatou's lemma. Bounds for generic slopes thus apply to the exceptional slopes too. Slopes above 1,024 spend at most $70/1024$ energy length in $|x|\le35$. The prices are at most one and polygon interiors do not overlap.

For every vertex and each closed interval of slopes, `wedge.cpp` bounds the energy length that *any* line through that vertex in the interval could spend in each polygon. All polygon end energies are slab boundaries, so the two extreme lines keep the same order throughout each slab. For entry, the upper line must exceed the lower polygon side and the lower line must be below the upper side. Intersecting the slab with these two linear inequalities gives an upper bound. The weighted sum may overcount, which is safe. Start with slope intervals split at all side slopes. Bisect when the upper bound exceeds $B$, failing if there is no interior grid midpoint. Successful termination verifies the full continuum. In the replay 1,211 vertices used 1,113,697 terminal slope intervals.

## A shorter constructive path

For $P=p$ use the equal-temperature representatives, with common temperature $t=\sqrt{A(p)/2}$. In this paragraph $u,v$ denote the actual representative arguments. Interpolate from $a$ to $u$ and from $b$ to $v$ using polygonal paths of affine functions of $E$. The interior vertices in `paths.json` give slope and intercept in millionths. Subdivide each segment $j$ into $n_j$ equal affine steps, allocating one probe at each step endpoint except the initial endpoint. Each path's final probe is its representative. For all sufficiently small gaps the slopes along the hot path strictly increase to $1/t$ and those along the cold path strictly decrease to $1/t$. Thus states are distinct. The two end states have the same slope and different intercepts, and every other state has a different slope from those two, so the noncollinearity requirement holds.

At each energy form two intervals between the original and target arguments on each chain. For $E>4$ erase the common interval $[\max(a,v),\min(b,u)]$ from both. Call the retained pieces of chain $i$ the set $R_i(E)$. As in the companion construction the remaining pieces connect $a$ to $u$ and $b$ to $v$ for $E<4$, and $a$ to $v$ and $b$ to $u$ for $E>4$. One chain may supply both pieces. Traverse each piece in the required direction using the probes of its supplying chain whose arguments lie strictly in its interior, sorted in order of traversal. End at the indicated representative probe. Send the representative emissions to their own leads and reflect the unused probes. This is a permutation, with measurable comparisons of finitely many affine arguments. Ties at isolated energies can be ignored.

A polygonal path may double back at a given energy. Nevertheless, its continuous image covers the entire interval between the chain endpoints. Each consecutive gap in the ordered traversal is contained in some original grid step of the supplying chain. Indeed a step containing an interior point of the gap cannot have an endpoint strictly inside the gap, since every such grid point would have been used. Disjoint gap interiors can therefore be charged to steps without overlap.

Write $J_j(E)$ for the argument interval of the full segment $j$, and $w_j(E)$ for its length. A charged gap of width $z\le w_j/n_j$ has divergence at most $z^2\max g/2$ by integrating the derivative in the destination argument. Since $|(\log g)'|\le1$, this is bounded by

$$
\frac{w_j}{2n_j}e^{w_j/n_j}\int_{\rm gap} g(x)\,dx .
$$

For $m=\sum_j n_j\to\infty$ and $n_j/m\to\rho_j>0$, summing gives

$$
\limsup m\,\mathrm{route\ loss}\le\sum_j B_j/\rho_j,
\qquad B_j=\frac12\int_{\mathbb R} w_j(E)
\int_{J_j(E)\cap R_i(E)}g(x)\,dx\,dE , \tag{3}
$$

where $B_j$ uses limiting states. Dominated convergence holds because all slopes are between $1/2$ and 1, all intercept magnitudes at most 2, $w_j\le |E|/2+4$, and the inner integral is bounded by $e^{2-|E|/2}$ on both tails. For large $n_j$ the extra exponential factor is absorbed by that decay.

Given positive certified upper bounds $U_j\ge B_j$, choose $\rho_j=\sqrt{U_j}/\sum_k\sqrt{U_k}$, with integer rounding preserving the limiting fractions. Then the right side in (3) is at most $(\sum_j\sqrt{U_j})^2$. Taking $m=\lceil C/(P_*-p)\rceil$ with $C>(\sum_j\sqrt{U_j})^2/\kappa$ makes the route loss strictly smaller than $\Delta S$ for all sufficiently small gaps. The finite-channel completion then balances every probe. The two sums of square roots are at most 0.440757 and 0.519813. The checker uses unrounded bounds for the final comparison.

## Reproduction and arithmetic

Use Python 3.11 or later and a C++17 compiler with signed 128-bit integers. From this directory run

```bash
g++ -std=c++17 -O3 wedge.cpp -o wedge
python3 rays.py
python3 route.py
```

The lower and upper rates printed in millionths, rounded outwards, are 1,007,562 and 1,025,224. The geometry checks integer coordinates in units of $1/10{,}800{,}000{,}000$ and slopes in units of $1/(72\cdot 2^{37})$. Clipping rounds energy endpoints outwards, using signed division toward zero and a one-unit correction when needed. Inputs are range checked. Products of slopes and coordinates are below $10^{29}$, sums of weighted lengths below $10^{27}$, and intermediate clipped quotients are used only when the cut lies within an energy interval. These fit the indicated integer types. The C++ replay also ran with undefined-behavior sanitization.

The common Python library bounds $I_*$ via alternating Machin series. Linear interpolants on a grid of spacing $1/4096$ approximate $\phi$ and $F$. The absolute second derivatives are at most $1/4$, so the uniform interpolation error is at most $1/(32\cdot4096^2)$ plus $10^{-14}$ endpoint error. The latter is checked using a degree-nine positive Taylor sum for one exponential step, twice the first omitted term as a tail bound, and integer products with outward rounding. Negative arguments follow by symmetry. Exact integration of the interpolants and their first moments gives all the required primitives. Square roots use integer square root at scale $10^{20}$.

For (2), integrate the angular interpolant on each polygon and deduct the error times its ordinary area. For (3), `route.py` widens the strip and segment intervals using $0.349987789<I_*<0.349987791$, erases only the guaranteed overlap and bounds each width from above. Splitting at all line crossings makes each endpoint and the width bound affine on each energy cell. The midpoint of the two endpoint enclosures is also included among the lines to locate switches of the maximum absolute width. On each retained interval $[l,r]$ the inner integral is $F(l)-F(r)$. The checker adds both interpolation errors weighted by the width. Outside $[-64,64]$ both tails together add at most $74e^{-30}$ per segment, bounded above with an 80-term positive series for $e^{30}$.

The witness prices came from numerical optimization over lines sampled through polygon vertices, alternating between fitting weights and adding expensive lines. The path vertices came from minimizing the sum of segment square roots over two 20-segment paths using midpoint quadrature followed by rounding. Neither optimization is an assumption of the proof. The finite witnesses and all arithmetic needed to check them are included.

A major remaining uncertainty is whether distributions of admissible lines realizing the best global density can also create nearly uniform microscopic spacings in all their projections. The lower estimate relaxes the spacing requirement, while the upper construction pays for actual ordered spacings. A finer energy grid alone does not settle this issue.
