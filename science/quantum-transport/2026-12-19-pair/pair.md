# Which two temperatures approach the reciprocal power ceiling fastest?

Use the [matched reciprocal model](../2026-12-19-thermal/thermal.md) at lead temperatures 2 and 1, one mode per lead and hot heat $Q_*$ or its positive cap. Let $\Delta=P_\infty-P$ be the shortfall from the [unrestricted power ceiling](../2026-12-19-support/matched_saddle.md). Budget $N$ separately balanced Fermi probes with one mode each and $E$ internal links, counting an unordered pair once if it transmits on a set of positive measure. Use positive bias by reflection. Probe potentials and the energy range are unrestricted.

A single common probe temperature leaves a strictly positive gap, uniformly over every choice of that temperature and even with unlimited modes. Any two distinct prescribed temperatures suffice [in the limit](../2026-12-19-contacts/rational.md). Here we show that the choice of the two values can change the powers of the resource counts.

Write $b,c>0$ for two fixed distinct inverse temperatures. Define their quadratic moment using only the unrestricted optimum,
$$
 \mathcal J(b,c)=\sum_{l=H,C}\int_\Omega (Z_l-bx)(Z_l-cx) j_l^*\,dx.      \tag{1}
$$
Here $x$ is energy relative to the cold potential, $\Omega$ consists of the two rays outside the optimal direct interval, $Z_l$ is the optimal return logit and $j_l^*=F(a_l)-F(Z_l)$, with $F(z)=1/(1+e^z)$ and $a_H=(v_m+x)/2,\ a_C=x$. Formula (1) is affine in each parameter separately.

**Proposed theorems.** Uniformly as $\min(N,E)\to\infty$ the infimum loss with the prescribed pair has the following orders, with constants allowed to depend on the pair.

* For **every** fixed distinct pair with $\mathcal J(b,c)=0$,
$$
 \boxed{\Delta_{N,E}\asymp\max\{N^{-1},E^{-1/2}\}.}                  \tag{2}
$$
At $b=.57$ there is a unique root $c_*\in(.755,.80)$ of (1). Thus two temperatures between the leads attain the optimal rate even among arbitrary choices between the leads. With $N$ probes and $M\ge N$ total probe modes, and unrestricted links, the sharp order for each fixed zero is $\max\{N^{-2},(NM)^{-1/2}\}$.
* For **every** fixed pair with $\mathcal J(b,c)\ne0$, including $.57,.80$,
$$
 \boxed{\Delta_{N,E}\asymp\max\{N^{-1/3},E^{-1/5}\}.}                 \tag{3}
$$

The lower bounds allow arbitrary reciprocal probabilities. The constructions use reciprocal unitary blocks on finitely many bands, with no bound on rational order or stability. Probes may have identical states. Section 4 treats the certified zero with a particularly simple graph. Section 7 gives the general construction for zeros of (1).

## 1. A uniform gap at one common temperature

If all probe inverse temperatures equal $B\in[1/2,1]$, the [single-temperature bound](../2026-12-19-contacts/rational.md), Section 6, limits power to the direct maximum. For the remaining temperatures suppose a sequence approaches the unrestricted ceiling. Pass to a subsequence with $B\to B_0$ in $[0,1/2]$ or $[1,\infty]$. Use the definitions and contact convergence from [the forest proof](../2026-12-19-ring/forest.md), Sections 1 and 3. In particular, for $z_i=A_i+B x$ let $q_i$ be the particle demand from the external contacts of probe $i$. For every bounded Lipschitz function $\chi$,
$$
 \left|\sum_i\chi(A_i/(1+B))q_i\right|
 \le \frac{\mathrm{Lip}(\chi)}{1+B}\,R\ \longrightarrow 0.
$$
Indeed by balance the sum equals the internal currents tested against price differences, and the two logits on any internal link differ by the fixed intercept difference. Here $R=O(\Delta)$ is the total internal entropy.

On each compact set the contact test converges on good contacts to $\chi(Y_l(x))$ as their tolerance goes to zero, where
$$
 Y_l(x)=\frac{Z_l(x)-B_0 x}{1+B_0}
$$
for finite $B_0$, and $Y_l(x)=-x$ otherwise. Boundedness controls the tails by (1) of the forest proof. Thus the sum of the signed measures obtained by mapping $j_l^*(x)\,dx$ on $\Omega$ through $Y_l$ vanishes.

For finite $B_0$ both maps are strictly monotone in the same direction and onto, by the derivative and tail estimates in [the temperature proof](../2026-12-19-thermal/thermal.md), Section 6. At $B_0=1/2$ the hot displacement grows as $\pm\log|x|+O(1)$ at the respective ends by [the contact asymptotics](../2026-12-19-resource-rates/resources.md), Section 4. Each individual signed measure has support $Y_l(\overline\Omega)$ since the densities have only isolated zeros and the maps are homeomorphisms. Cancellation requires equality of the two gaps in the supports, in particular $Z_H=Z_C$ at the lower direct endpoint. That endpoint is above $2.84$ by Section 2 below. The cold return is below $2.4$ by Section 4 of the forest proof, and the hot return exceeds $(2.135+2.84)/2$ there. This is impossible. For $B_0=\infty$ the maps coincide, but $j_H^*+j_C^*$ is strictly positive sufficiently far to the right. Indeed $j_H^*\sim e^{-(v_m+x)/2}$ while $j_C^*=O(e^{-(1+s)x})$ with $1+s>.6645$. This finishes the proof, including temperatures arbitrarily far outside the leads.

## 2. Certifying the tuned pair

Use the voltage and price enclosure of radius $2\cdot10^{-7}$ in [the matched saddle proof](../2026-12-19-support/matched_saddle.md). Its unique direct interval has $x$ endpoints in $[2.846,2.848]$ and $[16.08,16.10]$, by enclosing the direct score advantage at these four test points. The [checker](pair.py) also encloses (1) on $[-32,32]$. It uses interval rectangles of width $.001$, omitting cells surely inside the direct interval and including zero in the enclosure on boundary cells. The stationarity residual for the displacement $\ell=Z-a$ increases in $\ell$, is nondecreasing in $a$ at fixed price and decreases in the price. A floating proposal for each displacement bound is checked by opposite residual signs in the directed integer interval arithmetic of [the one-band certificate](../2026-12-19-support/single_band.py). All assertions use interval endpoints. The [transcript](pair.txt) shows the compact integral above $.001$ for $c=.755$ and below $-.001$ for $c=.80$.

For $|x|\ge32$ bound the absolute hot current by $e^{1.073-|x|/2}$ and the cold one by $e^{.276-.6645|x|}$. Indeed the hot return lies between $a_H$ and $(1+t)a_H+d$, and the cold one between $x$ and $(1+s)x+e$ using the saddle prices $t,s,d,e$. These same bounds give
$$
 |Z_H-.57x|\le.12|x|,\quad |Z_H-cx|\le.35|x|,\qquad
 |Z_C-.57x|\le.43|x|,\quad |Z_C-cx|\le.25|x|
$$
throughout the indicated range of $c$. The tails together cost at most
$$
 2\int_{32}^\infty x^2\left(.042e^{1.073-x/2}+.11e^{.276-.6645x}\right)dx<.001 .
$$
For example, the exponential factors at the starting point are below $4\cdot10^{-7}$ and $10^{-9}$ by the positive Taylor sums through degree 50. This proves the two signs, hence the unique root by affinity.

## 3. A fourth load condition on a bipartite graph

Write $z_i=A_i+B_i x$ and use signatures $y_i=(-A_i,-B_i)$ for $B_i=b$ or $c$. Define another vector field on the probes by
$$
 U_i=(A_i^2,(B_i-B_{\rm other})A_i).
$$
Its test on $(1,x)$ equals $(z_i-bx)(z_i-cx)$. If the two slopes on a link differ, then
$$
 U_i-U_j=-(A_i+A_j)(y_i-y_j).
$$
Thus for an edge current vector $J_{ij}$ oriented from $i$ to $j$ its entropy $r_{ij}=(y_i-y_j)\cdot J_{ij}$ also determines its pairing with $U_i-U_j$. On such graphs prescribed edge entropies and vertex demands $D_i=(q_i,m_i)$ in moments $(1,x)$ must obey
$$
 \sum_i D_i=0,\qquad \sum_i y_i\cdot D_i=\sum_{ij}r_{ij},\qquad
 \sum_i U_i\cdot D_i=-\sum_{ij}(A_i+A_j)r_{ij}.                    \tag{4}
$$
The edge sums use each link once. The final identity is the additional constraint for two slopes.

These four scalar conditions suffice for vector currents on a complete bipartite graph with three vertices on each side of the respective slopes, with distinct intercepts within each side. Start with $J_{ij}=r_{ij}(y_i-y_j)/|y_i-y_j|^2$. Correct divergences by perpendicular additions. A field $(u_i,v_i)$ and $(u'_j,v'_j)$ annihilating all divergences of these additions must satisfy
$$
 (b-c)(u_i-u'_j)=(A_i-A'_j)(v_i-v'_j).
$$
Taking mixed differences forces all divided differences of $v_i$ in $A_i$ to equal the negative of every divided difference of $v'_j$ in $A'_j$. Thus both are affine with opposite slopes. The remaining $u$ coordinates are fixed up to common translation. The annihilator has dimension at most four. Translations, $y$ and $U$ give four independent fields by the distinct intercepts and their constant, linear and quadratic first coordinates. Hence the perpendicular map has rank eight and image exactly the loads with the four zero pairings. Its right inverse on this image is uniformly bounded when the intercepts are bounded and uniformly separated within each triple, by compactness and constant rank.

## 4. Attaining the tuned rate

Apply [the temperature proof](../2026-12-19-thermal/thermal.md), Sections 4–6, with $\theta=1$, all contact slopes $b=.57$, all auxiliary slopes $c=c_*$. We detail the changes needed for a pair. Use the same $k,g,\rho$ with $1\le g\le k$ and $k^{-2}\le\rho\le k^{-1}$. The lower bounds in (2) follow there as well, using the [fixed-list bound](../2026-12-19-resource-rates/resources.md) for multiple modes.

**External controls.** Add a fifth grouped intercept shift to solve the last pairing in (4) with target zero on the contact side, along with zero total moments, entropy $\rho$ and heat $Q_*$. The ideal value of the additional quantity vanishes by (1). In the notation $w_H=(1+t)a_H+d,\ w_C=(1+s)x+e$, the derivative of this quantity under a contact shift divided by $g_F(Z_l)=-F'(Z_l)$ is
$$
 (2Z_l-(b+c)x)w_l-Z_l^2+bcx^2 ,
$$
by $j_l^*/g_F(Z_l)=w_l-Z_l$. This is nonaffine on every open hot contact interval. The analytic continuation to the right has a quadratic term followed by $t x\log x+O(x)$ since $Z_H=x/2+\log x+O(1)$ and $t>0$. The other four rows divided by $g_F$ are affine on each lead and independent jointly by [the four-control proof](../2026-12-19-resource-rates/resources.md), Section 4. Thus five independent point columns, then five small interval columns, can be chosen on the strict contact region. The additional polynomial weights preserve $O(1/k)$ mesh error by exponential decay. The same uniform inverse argument gives shifts $O(1/k)$ reaching all five targets exactly, with loss $O(\rho+k^{-2})$. Cut the contact lists at all shift boundaries.

**Auxiliary probes.** Use weights $w_i=e^{-.425|t_i|}$ at the mesh centers $t_i$. The contact demands are $O(k^{-1}e^{-.45|t_i|})$ and $|A_i|\le C+.10|t_i|$ as in Section 6 of the temperature proof. The weighted mean $\bar A=\sum_i w_i A_i/\sum_i w_i$ is bounded, since $\sum_i w_i\asymp k$ and the weighted summands in the numerator are uniformly bounded. For each of $g$ auxiliary triples take three intercepts
$$
 -\bar A+(-1+\delta,\ -2\delta,\ 1+\delta)
$$
with equally spaced $\delta\in[-.02,.02]$ across the triples, or zero for a single triple. For every internal crossing the common logit has magnitude bounded by
$$
 C+\frac{.755}{.755-.57}\,.10|t_i|\le C+.41|t_i|.
$$
Thus $-F'$ is bounded below by a constant times $w_i$ in the unit crossing neighborhoods. The fixed partner lists have the required crossing spacings of order $1/g$ and $1/k$.

**Internal loads.** Assign each triple a fraction $1/g$ of every contact demand and prescribe $r_{ij}=\rho w_i/(3g\sum_h w_h)$ on all its edges. Each triple now satisfies (4) because its mean intercept is $-\bar A$. After the initial entropy currents, use perpendicular additions to set each contact demand exactly. Two auxiliary directions suffice since the determinant of the two signature differences has magnitude $|b-c|$ times the intercept separation. For unit directions the inverse bound is $C(1+|t_i|)^2$. As in the temperature proof these corrections are $O(w_i/(kg))$. The remaining three auxiliary residuals are $O(1/g)$ with the four zero pairings. Divide them equally over order $k$ disjoint triples of contacts at separated bounded intercepts. Apply Section 3 to each complete bipartite subgraph. This costs $O(1/(kg))$ per corrected edge.

The two windows on opposite sides of each crossing now apply exactly as in the temperature proof. They use $O(k)$ probes and $O(k+\rho^{-2}/g)$ modes. For bounded mode count per probe, cyclic splitting gives $O(k)$ one-mode probes with $O(kg)$ links. The budget choices there give (2). For the multiple-mode version take $g=k=N$ and $\rho=\max\{N^{-2},(NM)^{-1/2}\}$. As in that proof reduce input counts by fixed factors for exact upper budgets. This proves the tuned result.

## 5. Why a nonzero quadratic moment costs more

Suppose $\mathcal J(b,c)\ne0$ and set
$$
 L=\min\{N^{1/3}, E^{1/5}\}.
$$
For contradiction take $L\to\infty$ with $L\Delta\to0$, so $R=o(1/L)$. The following test works even if both slopes occur on external contacts, or probes at equal slopes exchange current internally.

Let $u_i=-A_i/B_i$, so $z_i=B_i(x-u_i)$. Choose a fixed smooth compactly supported function $\psi$ equal to one on $[-1,1]$. Put
$$
 P_L(u)=bc\,u^2\psi(u/L),\qquad
 p_i(x)=P_L(u_i)-\frac{B_i-B_{\rm other}}{2bc}\,P_L'(u_i)z_i(x).
$$
These prices are affine at each probe. For $|u_i|\le L$ they equal $(z_i-bx)(z_i-cx)$. The estimates
$$
 |P_L'|\lesssim\min\{L,|u|\},\quad |P_L''|\lesssim1,\quad
 |P_L'''|\lesssim L^{-1}
$$
give $|p_i|\lesssim\min\{L(|x|+|z_i|),x^2+z_i^2\}$.

**Contact limit.** The integrated external demand tested with $p_i$ tends to $\mathcal J(b,c)$. To justify this use Section 3 of [the forest proof](../2026-12-19-ring/forest.md) for the weighted currents $j_{li}$ and individual contact score deficits. On a compact energy interval, for sufficiently large $|z_i|$ the negative score alone controls $|z_i||j_{li}|$ up to a constant. Thus these terms cost $O(L\Delta)$ by the linear estimate. On the remaining compact set of logits and energies use the exact quadratic test for large $L$ and contact convergence. For the tails, both the lead logit and the affine price $w_l$ of Section 4 have sign $x$ and magnitude between $\delta|x|$ and $D|x|$ with fixed $0<\delta<D$. Unless $z_i$ has this sign and $\delta|x|/2\le |z_i|\le 2D|x|$, the negative score $(z_i-w_l)j_{li}$ controls $(|x|+|z_i|)|j_{li}|$ up to a constant, costing $O(L\Delta)$. In the remaining case the quadratic estimate and lead capacities give an integrable bound $C x^2e^{-\delta|x|/2}$. This proves the limit.

**Internal test.** Write $D_{ij}=z_i-z_j$, $H=|z_i|+|z_j|$, $f_i=F(z_i)$. Unless the logits have the same sign and are within a factor two in magnitude, $|p_i-p_j|\lesssim LH\lesssim L|D_{ij}|$ by the derivative bound and $|u_i-u_j|\lesssim H$. This part contributes $O(LR)$. On the remaining set,
$$
 |f_i-f_j|\le e^{-H/3}|D_{ij}|.
$$
The part with $H>L$ is negligible even with the estimate $|p_i-p_j|\lesssim LH$. Indeed the exponential integral, with polynomial factors absorbed, is $O(e^{-\delta' L})$ per incident unit mode for some $\delta'>0$ by change of variable $x\mapsto z_i$ and capacity. At most $\min(N,2E)\le 2L^5$ probes have internal links.

It remains to consider comparable logits with $H\le L$. On equal-slope links,
$$
 |p_i-p_j|\lesssim L|D_{ij}|
$$
by $u_i-u_j=-D_{ij}/B_i$ and the first two derivative estimates. On different-slope links,
$$
 |p_i-p_j|\lesssim L|D_{ij}|+ H^3/L.                               \tag{5}
$$
Indeed $u_i-u_j=z_j/B_j-z_i/B_i$ equals $(B_i-B_j)z_i/(bc)$ up to $O(|D_{ij}|)$, and the same holds with $z_j$. The remaining difference is exactly the error of the trapezoidal approximation of $\int_{u_j}^{u_i} P_L'(u)\,du$, bounded by $C|u_i-u_j|^3/L$.

The first term costs $O(LR)$. For the second let $S$ be the sum of integrals of $H^3 T_{ij}|f_i-f_j|$ on these different-slope regions. We have
$$
 S\lesssim \min\{\sqrt{NR},\ E^{1/3}R^{2/3}\}.                     \tag{6}
$$
Cauchy–Schwarz with entropy gives the first estimate, since the integrals of $H^6 T_{ij} e^{-H/3}$ sum to $O(N)$ by mode capacity and the fixed positive slopes. For the second, on each edge with entropy $R_{ij}$ split at $|D_{ij}|=\eta H^3$. Where the difference exceeds this threshold the contribution is at most $R_{ij}/\eta$. On a slice $k\le H<k+1$ with $k$ a nonnegative integer, the remaining region has length at most $2\eta(k+1)^3/|b-c|$ since $D_{ij}$ has slope of magnitude $|b-c|$. Its integrand is bounded by $\eta(k+1)^6 e^{-k/3}$. Summing and taking $\eta=R_{ij}^{1/3}$, or a limit at zero, gives $O(R_{ij}^{2/3})$ per edge. Hölder gives (6).

For $L=N^{1/3}$ the first estimate gives $S=o(L)$, and for $L=E^{1/5}$ the second does. Hence the integrated internal test tends to zero. Balance equates this to the external test, contradicting its nonzero limit. This proves the lower bound in (3).

## 6. A sequence of local exchanges for an arbitrary pair

We prove the matching construction in (3). Fix any distinct $b,c>0$. For a large integer $L$ put $k=L^2$. We use $O(Lk)$ one-mode probes and $O(Lk^2)$ links for loss $O(1/L)$. In the following proof a group of probes with $u_i=-A_i/B_i$ near an integer $a$ will be called a station. Consecutive stations share some probes. All actual transfers occur inside stations, and the two stations' demands at a shared probe cancel exactly.

**Contacts.** Use the mesh of Section 4 of [the temperature proof](../2026-12-19-thermal/thermal.md) with size parameter $k$. On each lead subdivide the contact domain into finitely many intervals and assign a slope $B\in\{b,c\}$ on each, so that $|Z_l'-B|\ge |b-c|/2$. This is possible by choosing the farther slope and cutting when the derivative crosses the midpoint. There are finitely many such cuts by [the tail regularity proof](../2026-12-19-resource-rates/resources.md), Section 4. Include these cuts in the mesh. Match the selected slope line to $Z_l$ at the cell center $t_i$. As before, four grouped intercept shifts give zero total contact moments, heat $Q_*$ and entropy reserve
$$
 \rho=D/L
$$
for a sufficiently large **fixed** constant $D$ to be chosen. The shifts are $O(1/L)$ because the initial errors are $O(1/k)$ and the reserve is $O(1/L)$. The external score loss is $O(k^{-2}+L^{-2})$ and the power loss is $O(1/L)$ by the same four-control proof. The initially prescribed slopes are bounded, so all mesh estimates used there are unchanged.

The contact probes have the following properties.

* Within a bounded number of lists their intercepts at each slope have spacing at least $c_0/k$, for fixed $c_0>0$, by monotonicity with derivative bounded away from zero and the constant shifts within lists. The total count is $O(k)$.
* Their centers satisfy $|u_i|\le C(1+|t_i|)=O(\log k)$. Their demands $D_i$ and both pairings $y_i\cdot D_i,U_i\cdot D_i$ are bounded by $C k^{-1}e^{-\delta |t_i|}$ for some $\delta>0$ by exponential decay including polynomial factors. The total absolute size of these quantities over $|u_i|\ge h$ is therefore $O(e^{-\delta' h})$ for some $\delta'>0$.
* The total quadratic pairing $J_k=\sum_i U_i\cdot D_i$ tends to $\mathcal J(b,c)$ by the mesh approximation and the same tail estimates.

**Stations and entropy assignment.** Use stations $a=-L,\ldots,L$, placing each contact probe at $a=\lfloor u_i\rfloor$. Add $k$ private triples of probes of each slope to each station. Between consecutive stations $a,a+1$ add $k$ shared triples of slope $b$, with no external contacts. For a triple based at $a$ choose the three centers $u_i$ in three fixed disjoint closed subintervals of $(a,a+1)$ translated from $(0,1)$, with positive separations. In each family of $k$ triples use equally spaced centers in each subinterval. Within a station join every probe of slope $b$ to every probe of slope $c$. The station graphs have disjoint edge sets because shared probes have only slope $b$. All centers are within one of their station, and each side consists of $O(k)$ probes with spacing at least a constant times $1/k$ within a bounded number of lists.

Prescribe total station entropy
$$
 \eta_a=\frac{\rho}{2L+1}(1+\alpha a/L),\qquad -1/2\le\alpha\le1/2,
$$
split equally among its edges. Thus $r_{ij}\asymp k^{-3}$, and $\sum_a\eta_a=\rho$. Let $h_a$ be the mean of $-(A_i+A_j)$ over the edges of station $a$. Then $h_a=(b+c)a+O(1)$ uniformly. Hence
$$
 \sum_a h_a\eta_a=(b+c)D\alpha/3+O(D/L).
$$
Choose $D$ with $(b+c)D/6>|\mathcal J(b,c)|+1$. For all large $L$ choose $\alpha$ to give exactly $\sum_a h_a\eta_a=J_k$ by continuity. The graph now satisfies all four conditions (4) in aggregate.

**Sharing the four quantities.** For any list of demands let its four coordinates be
$$
 (q,m,R_0,H_0)=
 \left(\sum_i q_i,\sum_i m_i,\sum_i y_i\cdot D_i,\sum_i U_i\cdot D_i\right).
$$
In the local energy $x-a$, replace $A_i$ by $A_i+B_i a$ and $m_i$ by $m_i-aq_i$. The four coordinates then become
$$
 q,\quad m-aq,\quad R_0,\quad H_0-(b+c)aR_0-2bc\,a m+bc\,a^2 q .       \tag{7}
$$
The last identity follows by expanding $(z_i-b(x-a))(z_i-c(x-a))$.

For the interface between stations $a,a+1$, prescribe at the shared probes in the left station the four-vector
$$
 V_a=\sum_{d=-L}^a\big((0,0,\eta_d,h_d\eta_d)-C_d\big),
$$
where $C_d$ is the four-vector of external contact demands in station $d$. Prescribe the negatives of those individual demands in the right station. Since $V_L=0$ and $V_{-L-1}=0$, each station then satisfies (4). Moreover every $V_a$ is bounded in its local coordinates (7). Its first two entries in the original coordinates are $O(e^{-\delta''|a|})$ by the tail estimate, using the sum on the other side when $a>0$. Its third entry is $O(\rho+e^{-\delta''|a|})$, and its fourth is bounded by absolute summation since $\sum_d |h_d|\eta_d=O(1)$.

Split $V_a$ equally over its $k$ shared triples. For any triple of a single slope with bounded separated local intercepts, its map from six demand coordinates to the four coordinates (7) has a uniformly bounded right inverse. Indeed the four rows are independent by the constant, linear and quadratic first coordinates on three distinct intercepts and the independent total second moment. Compactness gives the bound. Thus all shared demands have size $O(1/k)$ in local energy, including their negatives in the next coordinate system one unit away. Contact demands also have this bound by the exponential estimate.

**Realizing the station demands.** In local coordinates all intercepts are bounded. Start with the entropy currents of Section 3, now of size $O(k^{-3})$ on each edge. The remaining demands are $O(1/k)$ per probe and have four zero pairings. For every probe outside the private triples correct its residual by perpendicular additions to edges to the $k$ opposite private triples, dividing the residual equally over these triples. Two directions in each triple have determinant bounded away from zero because the opposite intercepts are separated and the slope difference is fixed. Hence each correction is $O(k^{-2})$ and each private probe still has residual $O(1/k)$.

On the private triples let $X_i,Y_j$ denote the remaining six-component demand vectors on the two sides, now indexed by triples $1\le i,j\le k$. Let $F_i,G_j$ be the four-coordinate maps of those triples, with bounded right inverses $F_i^+,G_j^+$ as above. Write
$$
 W=\sum_i F_i X_i=-\sum_j G_j Y_j,\qquad
 H_{ij}=F_i X_i/k-G_j Y_j/k-W/k^2 .
$$
Then $H_{ij}=O(k^{-2})$, with row sums $F_i X_i$ and column sums $-G_jY_j$. For the block between triples $i,j$ assign residual demands
$$
 X_i/k+F_i^+(H_{ij}-F_i X_i/k),\qquad
 Y_j/k+G_j^+(-H_{ij}-G_j Y_j/k).
$$
They sum back to all original demands, have size $O(k^{-2})$ each and have four zero pairings together in every block. Section 3 gives perpendicular corrections $O(k^{-2})$ per edge. This finishes the vector currents with the desired entropies and with local moments of size $O(k^{-2})$ per edge.

**Windows.** The crossings in local energy have bounded position and logit, and spacing of order at least $1/k$ in each partner list at a probe. On each edge the ratio of particle current to moment relative to its crossing has magnitude $O(k)$, since the latter moment has magnitude $r_{ij}/|b-c|\asymp k^{-3}$. Two windows at distances between $\epsilon/k$ and $2\epsilon/k$ on opposite sides, with sufficiently small fixed $\epsilon>0$, therefore realize the moments by positive coefficients as in Section 4 of [the temperature proof](../2026-12-19-thermal/thermal.md). Each full window supplies crossing-relative moment at least a constant times $k^{-3}$ in magnitude since the Fermi derivative is bounded away from zero on all these crossings. Thus the coefficients are bounded uniformly. Allocate a bounded number of parallel modes per partner list for these partial swaps, using separate modes for the two stations of any shared probe and separate modes for the external contacts. Cyclic splitting into one-mode probes preserves the balances and increases the number of links by at most a fixed factor.

This gives the promised $O(L^3)$ probes and $O(L^5)$ links. Take $L$ the integer part of a sufficiently small constant times $\min\{N^{1/3},E^{1/5}\}$ to meet both budgets. This proves (3).

## 7. Every zero of the quadratic moment gives the fast rate

Take any fixed $b,c>0$ distinct with $\mathcal J(b,c)=0$. We modify Section 6 by using fewer probes and less entropy at distant stations. No explicit slope or price bounds beyond the matched saddle and its asymptotics are needed. The two bounds in (2) then hold for this pair by the same lower bounds, with temperature ceiling $\max\{2,1/b,1/c\}$.

For large $k$ let $k^{-2}\le\rho\le k^{-1}$. Use the mesh of Section 6, with a slope separated from the derivative chosen on each interval. Impose the five targets of Section 4 including $\rho$ and zero quadratic pairing. The rank proof there works for these $b,c$ verbatim since the $x\log x$ coefficient does not depend on the choice. The mesh cutoff and exponential estimates can use constants depending on the pair. The resulting loss is $O(\rho)$.

Take stations $a=-A,\ldots,A$, with $A$ a sufficiently large constant times $\log k$ rounded up to cover the contact centers. There exists $\delta>0$ such that each station has
$$
 O(1+k e^{-\delta |a|})\ \text{contact probes},\qquad
 O(k^{-1} e^{-\delta |a|})\ \text{demand and pairings per such probe}.
$$
The second estimate follows from Section 6. For the first, $|u_i|\le C(1+|t_i|)$, and the transformed contact mesh with density $e^{-\kappa |x|/50}$ has at most $O(1+k e^{-\kappa h/50})$ cells with $|t_i|\ge h$. Reduce $\delta$ if necessary.

Put $\lambda=\delta/3$ and
$$
 k_a=\left\lceil k e^{-\lambda |a|/2}\right\rceil.
$$
Use $k_a$ private triples of each slope and $k_a$ triples at the interface from $a$ to $a+1$, all as in Section 6. Each station has order $k_a$ probes on each side since neighboring counts are comparable, and $\sum_a k_a=O(k)$. The mean $h_a$ in Section 6 still satisfies $h_a=(b+c)a+O(1)$ uniformly. We can choose
$$
 \eta_a\asymp\rho e^{-\lambda |a|},\qquad
 \sum_a\eta_a=\rho,\qquad \sum_a h_a\eta_a=0.
$$
Indeed start with $\eta_a/\rho=\epsilon e^{-\lambda|a|}$ for a sufficiently small fixed $\epsilon>0$. This costs less than half the available mass and gives a moment of absolute size less than $1/4$. Choose two fixed indices far enough on opposite sides of zero to have $h_a$ above 1 and below $-1$ respectively. Divide the remaining mass between those indices to cancel the moment. This preserves the comparison bounds as the indices are fixed. The entropy per edge is now of order $\rho e^{-\lambda|a|}/k_a^2$.

For the interface vector $V_a$ of Section 6 the four coordinates (7) are $O(e^{-\lambda|a|})$. To check this, take the defining sum on the side away from zero using $V_A=0$. The contact part is bounded by a fixed polynomial in $|a|$ times $e^{-\delta|a|}$ by the demand estimate and the total count $O(k)$. Each entropy assignment at a station $d$ on that side contributes only to the last two coordinates, with size at most
$$
 (1+|h_d-(b+c)a|)\eta_d\lesssim(1+|d-a|)\rho e^{-\lambda|d|}.
$$
Summing gives the assertion. All local demands thus have size $O(e^{-\lambda|a|}/k_a)$ including the shared ones. Applying the local linear solve of Section 6 at scale $k_a$ gives edge currents bounded by $C e^{-\lambda|a|}/k_a^2$. The ratio to the crossing-relative moment is $O(1/\rho)$.

Use windows at distances from $\epsilon'\rho$ to $2\epsilon'\rho$ on both sides of each crossing for small fixed $\epsilon'>0$. The spacing in partner lists is at least a constant times $1/k$, which suffices. Each full window supplies crossing-relative moment of order $\rho^3$, so the required coefficients are bounded by
$$
 C e^{-\lambda|a|}/(k_a^2\rho^2)\le C/(k^2\rho^2).
$$
Separate the bounded number of partner lists as before and split over parallel modes. The construction uses $O(k)$ probes, $O(k^2)$ links and $O(k+1/(k\rho^2))$ modes. For the one-mode result take $\rho=1/k$, split cyclically and use $k$ of order $\min(N,\sqrt E)$. For multiple modes take $k=N$, $\rho=\max\{N^{-2},(NM)^{-1/2}\}$ and reduce input counts by fixed factors as before. This proves the fast rate for every zero of (1), completing the one-mode classification.
