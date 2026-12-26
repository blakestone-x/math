# Sharp logarithmic subcritical scale for the Euclidean travelling salesman problem on sparse subsets

26 December 2026. Candidate complete answer to Aldous–Krikun (2005/06) Open Problem 5, with almost-sure strengthening and the matching logarithmic obstruction. Awaiting independent mathematical and priority audits. No claim of resolving Open Problem 4 (variance), the numerical value of the time constant, or the critical window itself. Classical entropy tensorization, self-bounding concentration, Poisson factorial moment and Palm formulas, and the Aldous–Krikun limit theorem are essential prior inputs.

## 1. Precise original problem, definitions, and results

David J. Aldous and Maxim Krikun, *Percolating paths through random points*, ALEA Latin American J. Probab. Math. Stat. 1 (2006), 89–109, https://alea.impa.br/articles/v1/01-05.pdf, printed p92, Open Problem 5 (visually checked PDF page index 3). Also arXiv:math/0509492v1 Sept 2005, https://arxiv.org/pdf/math/0509492, §2.1 Open Problem 5, p6. Open Problem 4 in both texts is the variance question. The actual fifth problem asks whether $L(n,m_n)/m_n$ tends in probability to $c(0+)$ if $m_n/n\to0$ and $m_n/\log^\alpha n\to\infty$ for each finite $\alpha$. The accompanying Poisson reformulation asks whether the largest subcritical cheap cycle has polylogarithmically many edges. We prove both, with exact logarithmic order.

Fix dimension $d\ge2$ and write $C_n=[0,n^{1/d}]^d$. In the binomial model let $\mathcal X_n$ be $n$ independent uniform points in $C_n$; in the Poisson model let $\mathcal X_n$ be the restriction of a unit-intensity homogeneous Poisson process to $C_n$. For $m\ge1$ define $L(n,m)$ to be the minimum total Euclidean length of a closed polygonal tour through $m$ distinct points in $\mathcal X_n$, with closing edge included. If fewer than $m$ points exist set $L(n,m)=\infty$; a singleton closed tour has length zero and a two-point tour counts its two traversals. These conventions match the source for all relevant large $m$. No restriction against crossing edges is needed; if desired the Euclidean optimal tour can be uncrossed without increase in length.

Let $c_*:=c(0+)>0$ be exactly the Aldous–Krikun constant of Theorem 2.1 (Theorem 1 in preprint). Two established conclusions are:
(i) for each fixed $0<\delta\le1$ in the binomial model,
$$L(n,\lceil\delta n\rceil)/(\delta n)\longrightarrow c(\delta) \quad\text{in probability},$$
indeed in $L^2$; $c(\delta)$ is nondecreasing and $c(\delta)\downarrow c_*$ as $\delta\downarrow0$;
(ii) for a full-space unit-rate PPP, $T_m$ is the shortest length of a path starting at the deterministic origin and then visiting $m$ distinct process points, without closing edge. Then $T_m/m\to c_*$ in probability. The exact definition and theorem are visible in the preprint §2, Theorem 1(a),(b),(e). We import these as previously established theorems, not as our own new proofs.

Define
$$M_n(c)=\max\{m\ge1:L(n,m)\le cm\},$$
with zero if no cycle exists. The following hold in both sampling models.

**Theorem A (rooted exponential law).** For each $\varepsilon>0$ there are finite positive constants $K,\gamma,m_0$ depending only on $d,\varepsilon$ such that
$$\Pr(|T_m/m-c_*|>\varepsilon)\le K e^{-\gamma m}\quad(m\ge m_0).$$
In particular the rooted limit holds almost surely. This by itself does not settle the centered variance exponent.

**Theorem B (sharp subcritical logarithmic scale).** For every fixed $0<c<c_*$ there exist positive constants $a,b$ depending only on $c,d$ such that
$$a\log n\le M_n(c)\le b\log n$$
with probability tending to one, indeed almost surely eventually for any common probability-space coupling of the sequence of samples. More quantitatively, for suitable $\gamma,C>0$, the Poisson upper-tail bound for integer $M\ge M_0$ is
$$\Pr(M_n(c)\ge M)\le C n e^{-\gamma M}.$$
In the binomial model the right-hand side is at most $C' n^{3/2}e^{-\gamma M}$, by conditioning on the Poisson count (a direct coupling also gives the $n$ prefactor with changed $\gamma$). The lower bound is exponentially likely in a positive power of $n$, up to a logarithmic factor in its exponent. Thus the logarithmic order is exact, not just an upper polylog bound.

**Theorem C (complete Open Problem 5).** For any deterministic integer sequence $1\le m_n\le n$ eventually, if $m_n/n\to0$ and $m_n/\log n\to\infty$ then
$$L(n,m_n)/m_n\longrightarrow c_*$$
almost surely under any common coupling (hence in probability). For any deterministic $m_n=o(\log n)$, $m_n\ge1$, the same quantity tends to zero almost surely. Thus the actual divergence threshold for convergence to the positive constant is at logarithmic rather than unspecified superpolylog scale, in the sense of the two complementary regimes proved here. We do not determine the limit when $m_n/\log n\to\lambda\in(0,\infty)$, or constants in the maximal-length law beyond order. The strengthened almost-sure statement is per fixed deterministic sequence and arbitrary coupling; it does not assert simultaneous convergence over all uncountable choices of sequences without further qualification.

## 2. Self-bounding count concentration

For a finite list of points, with absent coordinates permitted, let $Z$ be the maximum number of distinct listed points that can be visited along an admissible polygonal path of total length at most a fixed budget, starting at a fixed external root; or along a closed tour subject to same total-length constraint in a fixed set. Listed points are indices so repeated locations cause no mathematical problem under product approximations; continuous distributions have distinct locations almost surely. An empty route is admissible, and closed visits to one point have zero length. Let $Z_i$ be the same optimum after deleting coordinate $i$. It depends on the other independent coordinates only. By deletion and shortcutting along distance triangle inequality, $0\le Z-Z_i\le1$. Furthermore choose any maximizing route. If coordinate $i$ is not among its $Z$ selected points, the route persists unchanged so $Z_i=Z$. Consequently
$$\sum_i (Z-Z_i)\le Z.$$
The functions involved are measurable because each finite candidate route has length a continuous function of selected positions on the corresponding coordinate-presence stratum, and the number of candidate routes finite. Restricting points to a Borel region merely designates outside coordinates absent. This is exactly the classical self-bounding property (one, zero) of Boucheron–Lugosi–Massart.

For independent coordinates the classical concentration inequality gives, writing $\mu=EZ$,
$$\log E e^{t Z}\le\mu(e^t-1)\qquad(t\in\mathbb R). \tag{2.1}$$
Citation: S. Boucheron, G. Lugosi, P. Massart, *A sharp concentration inequality with applications*, Random Structures & Algorithms 16 (2000), 277–292, DOI10.1002/(SICI)1098-2418(200005)16:3<277::AID-RSA4>3.0.CO;2-1; *On concentration of self-bounding functions*, EJP 14 (2009), 1884–1899, DOI10.1214/EJP.v14-690, introductory self-bounding mgf formula. We provide the short entropy argument to remove ambiguity about two-sided applicability. Use entropy tensorization for independent coordinates, $\mathrm{Ent}(Y)\le E\sum_i\mathrm{Ent}_i(Y)$, with conditional relative entropy variational inequality
$$\mathrm{Ent}_i(Y)\le E_i[Y\log(Y/a)-Y+a]$$
for any positive $a$ measurable in the remaining coordinates. Apply to $Y=e^{tZ}$ and $a=e^{tZ_i}$. Writing $\Delta_i=Z-Z_i$, the RHS is $E_i[e^{tZ}(e^{-t\Delta_i}+t\Delta_i-1)]$. By convexity in $\Delta\in[0,1]$ and vanishing at zero, the bracket is at most $\Delta_i(e^{-t}+t-1)$. Sum, use self-bounding, and divide by $Ee^{tZ}$. With $H(t)=\log Ee^{tZ}$ this yields
$$tH'(t)-H(t)\le(e^{-t}+t-1)H'(t),$$
equivalently $(e^t-1)H'(t)\le e^t H(t)$. Thus the derivative of $H(t)/(e^t-1)$ is nonpositive for $t\ne0$. Its limit at zero is $\mu$. For $t>0$ the ratio is at most $\mu$, and for $t<0$ it is at least $\mu$; multiplying by the negative denominator in the latter case reverses the sign. Both give (2.1). All variables bounded by the number of input coordinates, so mgf differentiation valid.

For a finite window of volume $v$ carrying unit PPP, approximate exactly in count-mixture law by $N$ independent list coordinates that are absent with probability $1-v/N$ and otherwise uniform on the window, with $N\ge v$. Their nonabsent count $B_N\sim\mathrm{Bin}(N,v/N)$ tends in law to $\mathrm{Poi}(v)$, and conditional on the count the nonabsent locations have exactly the PPP conditional iid uniform law. Thus any count statistic above, bounded by $B_N$, converges distributionally to the corresponding PPP statistic. This can be seen by first truncating the count at a finite value and comparing each probability, then bounding the omitted count probability. Also $\sup_N E e^{u B_N}\le\exp(v(e^u-1))$ for all $u>0$, by the binomial formula and $(1+x/N)^N\le e^x$. This gives uniform integrability of $Z_N$ and $e^{tZ_N}$ at every fixed real $t$ (for positive $t$ use higher exponential moment, negative $t$ bounded by 1). Hence taking limits gives (2.1) in the finite-window PPP case. No infinite product entropy theorem or approximation with unresolved discontinuities is required.

For $\mu>0$, Chernoff with $t=\log(x/\mu)$ gives
$$
\Pr(Z\ge x)\le e^{-[x\log(x/\mu)-x+\mu]}\quad(x>\mu),\qquad
\Pr(Z\le x)\le e^{-[x\log(x/\mu)-x+\mu]}\quad(0<x<\mu).
\tag{2.2}$$
At $x=0$ the lower bound holds by $t\downarrow-\infty$. If $\mu=0$, nonnegative $Z=0$ almost surely. We only apply (2.2) under strict constant-factor separation of threshold and mean. For fixed threshold $x$ the rate $I(x,\mu)=x\log(x/\mu)-x+\mu$ is decreasing in $\mu<x$ and increasing in $\mu>x$.

## 3. Inverse budget count in full space: mean convergence and exponential tails

For a unit PPP in all of $\mathbb R^d$ let $Z(L)$ be the maximum count of distinct process points along a path starting at the deterministic origin, of length at most $L>0$. Every visited point lies in closed ball $B(0,L)$ by triangle inequality, so this is a finite-window measurable count to which (2.1) applies. Precisely,
$$\{Z(L)\ge m\}=\{T_m\le L\},$$
since a feasible longer path can be truncated at its $m$-th point. $T_m$ is attained almost surely: some finite path through $m$ points supplies a finite upper length, and only finitely many points lie within the corresponding ball, so minimization over that ball succeeds. No origin point is present almost surely. This establishes the inverse relation at every $m,L$.

Aldous–Krikun's $T_m/m\to c_*$ in probability and monotonicity imply $Z(L)/L\to1/c_*$ in probability as $L\to\infty$. Indeed for $x>1/c_*$, put $m=\lceil xL\rceil$: $P(Z(L)\ge m)=P(T_m/m\le L/m)\to0$, since $L/m\to1/x<c_*$. For $0<x<1/c_*$ use $m=\lfloor xL\rfloor$ and the same equivalence with $L/m\to1/x>c_*$; rounding changes $Z(L)/L$ by at most $1/L$. We need convergence of the mean as well, which is not automatic and is verified next.

Let $\kappa_d$ be unit Euclidean ball volume and $b_d=e(\kappa_d\Gamma(d+1))^{1/d}/d$. By Markov's inequality and the PPP factorial moment formula, the probability that there is an ordered distinct $m$-point route from the origin of length at most $L$ is at most
$$
\int_{(\mathbb R^d)^m}
1_{\{\sum_{j=1}^{m}|x_j-x_{j-1}|\le L\}}\,dx_1\cdots dx_m
=\frac{(\kappa_d\Gamma(d+1))^m L^{dm}}{\Gamma(dm+1)}
\le (b_dL/m)^{dm},\tag{3.1}
$$
where $x_0=0$. The middle equality uses the change of variables $y_j=x_j-x_{j-1}$ (determinant one), radial measure $d\kappa_d\,r^{d-1}dr$ and the elementary Dirichlet simplex integral $\Gamma(d)^mL^{dm}/\Gamma(dm+1)$. The last step is $(dm)!\ge(dm/e)^{dm}$ for integer $dm$ (also immediate from the usual integral lower bound for $\log((dm)!)$). This is the source paper's type of first-moment comparison, explicitly prior in spirit.

For $L\ge1$ and $z\ge\max(1,2b_d)$, take $m=\lceil zL\rceil\ge2b_dL$ in (3.1); then $\Pr(Z(L)/L\ge z)\le2^{-dm}\le2^{-dz}$. Thus $Z(L)/L$ has uniformly integrable powers of every fixed positive finite order. In particular
$$\mu(L):=E Z(L),\qquad \mu(L)/L\to 1/c_*.\tag{3.2}$$
This also supplies finiteness independent of the finite ball count.

For any fixed $0<c<c_*$, $\mu(cm)/m\to c/c_*<1$. Choose $\alpha\in(c/c_*,1)$. For all sufficiently large $m$, $\mu(cm)\le\alpha m$, so (2.2) gives
$$\Pr(T_m\le cm)\le\exp[-m(\log(1/\alpha)-1+\alpha)].\tag{3.3}$$
The rate is positive since $-\log\alpha>1-\alpha$. For $c>c_*$ choose $\beta\in(1,c/c_*)$, so $\mu(cm)\ge\beta m$ eventually. Then
$$\Pr(T_m>cm)=\Pr(Z(cm)<m)\le\exp[-m(\beta-1-\log\beta)],\tag{3.4}$$
again positive rate. If $c\le0$, $T_m$ is strictly positive almost surely for $m\ge1$, so the subcritical tail there is trivial. Equations (3.3),(3.4) prove Theorem A (take $c=c_*\pm\varepsilon$, with nonpositive case omitted). Sum over integers $m$ and take countably many rational $\varepsilon$ for almost sure convergence by Borel–Cantelli. No claim about the rate of $(ET_m)/m-c_*$ or centered fluctuations.

## 4. Subcritical finite-window cheap cycles

Fix $0<c<c_*$, integer $m\ge2$. If the PPP restricted to $C_n$ contains a tour through $m$ points of total length at most $cm$, choose any tour point as root. Removing closing edge gives a route from that root through the other $m-1$ points with length at most $cm$. For each potential root $x\in\mathcal X_n$, use full-space remainder process, which can only increase budget count. The single-point Mecke formula, translation invariance, and the union bound show
$$
\Pr(L(n,m)\le cm)
\le\int_{C_n}\Pr(Z(cm)\ge m-1)\,dx
=n\Pr(Z(cm)\ge m-1).\tag{4.1}
$$
This is an upper bound using the independent Palm remainder, not a false assumption that events at distinct sample roots are independent. By (3.2), $\mu(cm)/(m-1)\to c/c_*<1$, so for $\alpha$ chosen between this limit and one, (2.2) bounds the last probability by $e^{-\gamma(m-1)}$ for all sufficiently large integer $m$, with $\gamma=\log(1/\alpha)-1+\alpha>0$. Adjusting a constant to absorb $e^\gamma$, summing over $m\ge M$ yields
$$\Pr(M_n(c)\ge M)\le C n e^{-\gamma M}\quad(M\ge M_0).\tag{4.2}$$
The sum can extend to infinity regardless of finite random sample count.

For exactly $n$ uniform points in volume $n$, condition the PPP restriction on its total count being $n$. The conditional law is exactly the binomial model, and $\Pr(\mathrm{Poi}(n)=n)\ge c_0 n^{-1/2}$ with an absolute $c_0>0$ by Stirling. Thus probability of each event depending on the restriction is at most $c_0^{-1}\sqrt n$ times its Poisson probability. This gives $C' n^{3/2}e^{-\gamma M}$ for (4.2) in the binomial model, with the same $\gamma$. Choose $b> (5/2+1)/\gamma$ to make either upper bound at $M=\lceil b\log n\rceil$ summable in $n$; enlarging $b$ absorbs rounding. This proves upper half of Theorem B almost surely on any common coupling.

Alternatively one may directly construct $\mathrm{Poi}(1+\eta)$ samples and thin down to exactly $n$ points on the event of at least $n$ arrivals (select first $n$ iid positions conditional count); $\Pr(\mathrm{Poi}((1+\eta)n)<n)\le e^{-\gamma_\eta n}$. Choose $\eta>0$ small so $c(1+\eta)^{1/d}<c_*$. Spatial dilation of this process multiplies edge lengths by $(1+\eta)^{1/d}$ and changes volume to $(1+\eta)n$ at unit intensity. The Poisson bound then gives $C n e^{-\gamma' M}+e^{-\gamma_\eta n}$ for direct binomial coupling; conditioning proof suffices and no use of coupling needed elsewhere.

## 5. Matching logarithmic construction, all c>0 and sublog sparse scale

This lower construction applies for any fixed $c>0$ (even above $c_*$, though only a weak lower bound there). Choose a fixed cube side $a=c/(4\sqrt d)>0$ and set $p=1-e^{-a^d}\in(0,1)$. For an integer $m\ge2$, partition disjoint axis-aligned strips inside $C_n$, each strip consisting of $m$ successive adjacent cubes of side $a$ along the first coordinate and one cube wide in every other coordinate. Use half-open cubes to make disjoint. If each cube contains a PPP point, pick one per cube and traverse them in strip order, then return from the last to first. Consecutive distance at most $a\sqrt{d+3}$ (first coordinate≤$2a$, all others≤$a$), and closing distance at most $a\sqrt{m^2+d-1}\le am\sqrt d$. Therefore total length at most $(m-1)a\sqrt{d+3}+am\sqrt d\le 3a m\sqrt d < cm$ since $d\ge2$ implies $\sqrt{d+3}\le2\sqrt d$. The path uses distinct points in separate cubes; the return edge may be long, but its contribution to average is bounded uniformly. If $m=1$, use a single occupied cube and length zero.

For each strip its $m$ cube occupancies independent, success probability $p^m$. Distinct strips independent. If $ma=o(n^{1/d})$, number of strips
$$
J=\left\lfloor \frac{n^{1/d}}{ma}\right\rfloor
\left\lfloor\frac{n^{1/d}}a\right\rfloor^{d-1}
\ge \frac{n}{2^d a^d m}
$$
eventually; the factors floor at least half when their arguments exceed2. For fixed $\lambda>0$ with $\lambda|\log p|<1/2$, take $m=\lfloor\lambda\log n\rfloor$. Then $p^m\ge n^{-1/2}$ and the no-success probability bounded by
$$(1-p^m)^J\le \exp[-n^{1/2}/(2^d a^d m)].\tag{5.1}$$
This is summable even after multiplying by $C\sqrt n$ for conditional binomial law. Thus $M_n(c)\ge\lfloor\lambda\log n\rfloor$ eventually almost surely. Combined with (4.2), absorb floor in smaller positive lower coefficient, proving Theorem B.

For deterministic integers $m_n=o(\log n)$, exactly the same construction with $m=m_n$ (including singleton convention) satisfies $p^{m_n}\ge n^{-1/2}$ eventually for every fixed $c>0$. Therefore (5.1) is summable and $L(n,m_n)/m_n\le c$ eventually. Intersect these full-probability events over $c=1,1/2,\ldots$ and use nonnegative lengths. The resulting almost sure limit is zero. This does not rely on rare clusters of high occupancy in single balls, which would only yield shorter $\log n/\log\log n$ scales.

## 6. Complete Open Problem 5: sparse cycles above the logarithmic scale

Lower bound. Let $m=m_n$ with $m/n\to0$ and $m/\log n\to\infty$. For each $0<c<c_*$, if $L(n,m)/m\le c$, then $M_n(c)\ge m$. Formula (4.2) and binomial conditioning bound this event by $C n^{3/2}e^{-\gamma m}$ eventually (also valid for Poisson with larger polynomial prefactor). This is summable since $m/\log n\to\infty$. Therefore $\liminf L(n,m_n)/m_n\ge c_*$ almost surely by a countable increasing sequence $c\uparrow c_*$.

Upper bound for **all** $m\to\infty,m/n\to0$, stronger than the lower bound's regime. Fix $\varepsilon>0$ and choose fixed $0<\delta<1$ with $c(\delta)<c_*+\varepsilon/4$, then fixed $\eta>0$ small enough that $(1+\eta)c(\delta)<c_*+\varepsilon$. (For a margin, choose $\eta<\varepsilon/(4(c_*+\varepsilon))$.) Let $v_m=(1+\eta)m/\delta$ and choose the deterministic corner subcube of $C_n$ with volume $v_m$; possible eventually since $v_m/n\to0$. Let $K$ be its process point count. In Poisson model $K\sim\mathrm{Poi}(v_m)$; in binomial model $K\sim\mathrm{Bin}(n,v_m/n)$. Both have mean $v_m$, variance at most $v_m$, and $K/v_m\to1$ in probability by Chebyshev. Conditional on $K=k$, its locations iid uniform in that subcube. The source's fixed-density limit applies after deterministic length dilation by factor $(v_m/k)^{1/d}$ from a cube of volume $k$ to volume $v_m$ (for $k=0$ ignore, probability tends zero). Let $Y_m$ be the optimal tour through $\lceil\delta K\rceil$ of these points, with value zero for $K=0$. Then
$$
\frac{\lceil\delta K\rceil}{m}\longrightarrow 1+\eta,\qquad
\frac{Y_m}{m}\longrightarrow (1+\eta)c(\delta)
\quad\text{in probability}. \tag{6.1}
$$
For rigor mixing conditional convergence over $K$: for any tolerance the fixed-$k$ probability of deviating from the AK limit is small uniformly for all $k\ge k_0$ by the definition of convergence of a sequence, while probability $K<k_0$ tends zero. The factor $(v_m/K)^{1/d}\to1$ in probability. Multiplying the other convergent factors yields (6.1). No extension of fixed density LLN to vanishing density is assumed; $\delta$ is genuinely fixed in this local argument.

Let $Z_m$ be the maximum count of points in this subcube visited by a closed tour with budget $(c_*+\varepsilon)m$. By (6.1), with probability tending one, $Y_m$ is within budget and its selected count at least $(1+\eta/2)m$. Thus $\mu_m=E Z_m\ge(1+\eta/3)m$ for all sufficiently large $m$ along the sequence (nonnegativity plus probability convergence suffice). This statement is uniform over every $n,m$ in the asymptotic regime since it uses only $v_m\to\infty,v_m/n\to0$ and conditional law. The subcube statistic is self-bounding by §2, for finite PPP or for the original $n$ independent positions with outside positions absent. Applying its lower tail in (2.2) with $x=m$ gives
$$
\Pr(Z_m<m)\le\exp[-m(\eta/3-\log(1+\eta/3))]=e^{-\gamma_\varepsilon m}.
\tag{6.2}$$
Rate positive. If $Z_m\ge m$, shortcut along a maximizing closed tour to exactly $m$ points, without increasing total length by triangle inequality. Hence $L(n,m)/m\le c_*+\varepsilon$, since the subcube is contained in the original cube. Combining, (6.2) bounds the upper deviation. For $m_n/\log n\to\infty$, or more generally $\sum_ne^{-\gamma_\varepsilon m_n}<\infty$ for every $\varepsilon>0$, these probabilities summable. Countably many positive $\varepsilon\downarrow0$ give almost sure $\limsup\le c_*$. This proves Theorem C, answering the entire convergence problem rather than only its subcritical half. For $m\to\infty,m/n\to0$ without faster logarithmic growth, this also establishes the upper bound in probability.

## 7. Priority and interpretation

Aldous–Krikun's 2005 preprint and 2006 publication have the exact OP5 and earlier fixed-density and rooted results credited above. The present conversion from path-count self-bounding concentration to subcritical finite-size sharpness is an application of existing concentration and PPP machinery, not a claim to have invented those tools. Initial repository search on "Aldous Krikun" returned no hits; exact numeric identifier 0509492 produced only accidental integer substrings in unrelated Golden-permutation certificates, no source overlap; title-word search only unrelated combinatorial result. Conventional primary-source checks on 2026-12-26, including exact title, author+problem number, poly-log, logarithmic subcritical, self-bounding, and indexed aiXiv/Hexagon/TrueTuring terms, returned the original paper and general self-bounding concentration literature but no exact settlement. Specialist archive coverage remains incomplete; do not assert first originality or absence of all prior work. Separate old mean-field percolation is not this Euclidean problem and its known sharp transition papers are not a solution of the stated geometric question. Aldous's 2008 course https://www.stat.berkeley.edu/~aldous/206-LD/index.html explicitly lists classical concentration for TSP and this paper separately; it supplies no explicit OP5 settlement in the checked syllabus.

No numerical value of $c_*$, scaling exponent $c(\delta)-c_*$, strict monotonicity on all positive densities, or variance $T_m$ exponent is determined. No critical-window limit for fixed $\lambda=m/\log n$; the proven regimes are $m=o(\log n)$ and $m/\log n\to\infty$ with $m/n\to0$, and exact order of all subcritical cheap cycles for fixed c. These claims are substantial because they establish logarithmic sharpness without assuming an exponential-tail concentration rate for the source's original length functional itself. The dual budget count and triangle inequality provide the new bridge.

Independent reviewer targets: check self-bounding under any deletion (especially root fixed and degenerate tours), entropy two signs, finite-list Poisson approximation and mgf uniform integrability; verify factorial moment integral and inversion of AK theorem; Palm root removal and union over sizes; conditional binomial probability and arbitrary coupling Borel–Cantelli; independent strip occupancy/return edge; upper local cube conditional sample count, fixed $\delta$ and scaling correction, lower self-bounding tail and shortcutting. No formal verification claim.
