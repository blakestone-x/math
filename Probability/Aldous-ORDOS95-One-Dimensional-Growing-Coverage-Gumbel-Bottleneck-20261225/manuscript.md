# Growing-ball coverage on one-dimensional domains: the Gumbel and vanishing-density bottleneck phases

Research manuscript, 25 December 2026. Two independent internal mathematical audits passed on the exact original proof SHA-256 62aab98f1d3d1e3de068dfc6dc1737f2fe08ac9cc6793fe984eda9fc74c4f54c; this reviewed copy changes only the status sentence. Audit receipts accompany this proof; no external peer review or definitive priority claim. This study treats the deterministic integer-birth model recorded in [ORdős Problem 95](https://ordos-problems.github.io/problems/random-growing-balls-cover-time.html), and its Poisson-birth analogue. David J. Aldous, *Covering a compact space by fixed-radius or growing random balls*, ALEA 19 (2022), 755–767, [arXiv:2101.12671](https://arxiv.org/abs/2101.12671), §3 equation (3.1) and Proposition 3.1, considers Poisson births and fixed-speed radial growth, proving a weak-concentration bound. The problem record explicitly distinguishes deterministic integer-time births and general monotone growth from that theorem. We give sharp coverage laws on a unit circle and unit interval for arbitrary nondecreasing regularly varying growth profiles, with nonuniform center densities: a complete positive-Lipschitz-density Gumbel theorem with exact implicit centering and power-minima logarithmic corrections, and a different polynomial-scale limiting bottleneck process for finitely many power-law zeros. The latter has an exact logarithmic right-tail constant.

Classical fixed-length arc coverage is prior: Stevens's finite formula, Holst and Hüsler's uniform-circle gap limits, Hall's *Random, nonuniform distribution of line segments on a circle*, Stoch. Proc. Appl. 18 (1984), 239–261, and Hüsler's *Maximal, non-uniform spacings and the coverage problem*, J. Appl. Probab. 25 (1988), 519–528, respectively address positive and zero density minima for fixed arcs. Siegel and Holst, *Covering the circle with random arcs of random sizes*, J. Appl. Probab. 19 (1982), derive exact finite coverage and gap formulas for randomly sized uniform arcs. These works are credited as prior, not newly claimed. Full-text inspection of Hall/Hüsler's original journal articles was limited by their publisher access; available abstract and bibliographic descriptions explicitly confirm their fixed-length setting. The homogeneous variable-radius Boolean coverage and linear-speed Johnson–Mehl theory (including Mathew D. Penrose and Frankie Higgs, [arXiv:2405.17687](https://arxiv.org/abs/2405.17687), Lemma 3.1 and Theorems 2.1–2.3) is prior and not a novelty claim. Our scope is the combined varying-age growth, deterministic birth transfer, nonuniform positive and finitely vanishing densities, and exact new bottleneck description; in particular β=0 fixed-radius special cases relate directly to classical spacing laws.

## 1. Setup and statements

The domain A is the unit circle R/Z with its geodesic distance, or [0,1] with Euclidean distance and no external centers. Lebesgue length is one. Let f be a probability density on A. Let g:[0,∞)→[0,∞) be finite, nondecreasing, with g(0)=0, eventually positive and regularly varying at infinity with index β≥0:

    g(ct)/g(t)→c^β,   each c>0.

For ε↓0, a ball born at age zero grows at radius ε g(age). This includes g(t)=t^β for β>0, g(t) tending to a finite positive limit with β=0, or any slowly varying nondecreasing g with β=0. Births are either at deterministic integer times i≥1 with independent centers of density f, or the points of a Poisson process in A×[0,∞) with intensity f(x)dx du. Let T_ε be the infimum of times at which the domain is covered by the closed balls. Both versions are considered. Covering is a monotone event in time. There is eventual coverage almost surely under either of the density assumptions below, since g is bounded below by a positive constant after a finite age, every nonempty open interval has positive probability, and finitely many fixed small cells can eventually each acquire an old center. We do not assume right-continuity of g; where necessary the weak-limit statement follows by bounding the infimum by coverage at neighboring times, rather than assuming coverage holds at the infimum itself.

**Positive-density regime.** Suppose f is Lipschitz and f_0=min_A f>0. Define

    θ_ε(t)=2ε ∫_0^t g(u)du,
    Λ_ε(t)=t ∫_A f(x)exp(−θ_ε(t) f(x)) dx.                    (1)

For small ε there is a unique large root t_ε of Λ_ε(t)=1 in the region f_0 θ_ε(t)>2. Then t_ε→∞ and

    f_0 θ_ε(t_ε)∼log t_ε,
    b_ε=t_ε/[(β+1) log t_ε].

Theorem 1:
    P((T_ε−t_ε)/b_ε≤x) → exp(−e^(−x)),     each real x,       (2)

for both birth schedules, and both domains.

This centering accommodates arbitrary positive Lipschitz f without requiring a unique or nondegenerate minimum. If f is constant on a plateau of positive measure at its minimum, then Λ_ε(t)∼ t f_0 |{f=f_0}|exp(−f_0 θ_ε(t)) in the critical window. For uniform density on either unit domain, the exact large-root equation is θ_ε(t_ε)=log t_ε. If f instead has finitely many isolated global minimum points x_j, and on each domain side of x_j has

    f(x_j+h)=f_0+c_j |h|^{r_j}+o(|h|^{r_j}),     c_j>0, r_j>0,

with the same coefficient/exponent on both sides of an interior point, set r=max_j r_j and

    C=f_0 Γ(1+1/r) Σ_{j:r_j=r} e_j c_j^(−1/r),
    e_j=2 for interior/circle points, e_j=1 for interval endpoint minima.

Then the centering can equivalently be described by

    f_0 θ_ε(t_ε)
      = log t_ε − (1/r)log log t_ε + log C +(1/r)log f_0 + o(1).   (3)

The formula remains valid with different coefficients on the two sides by summing their separate contributions; the display uses the common-sided case.

**Vanishing-density regime.** Suppose f is continuous, strictly positive except at finitely many distinct zero points x_j. At every zero assume f(x_j+h)∼c_j|h|^{α_j} with c_j>0 and α_j>0, on the domain side(s); the same coefficient is assumed on each side of an interior/circle zero. Let α=max_j α_j>0. Choose t_ε→∞ such that

    a_ε=εg(t_ε),        t_ε a_ε^(α+1)→1.                     (4)

Such a choice exists by asymptotic inversion of the nondecreasing regularly varying function t g(t)^(α+1) of positive index 1+β(α+1); it gives a_ε→0. The scale t_ε is polynomial/regularly varying rather than the positive-density logarithmically modified scale.

Define κ=1+β(α+1). For D=R or R_+ and λ>0, let G_{α,β,D}(λ) be the probability that all of D is covered by the following fixed-time process: a Poisson process on D×[0,1] of intensity λ |z|^α dz du, with each center z at time mark u assigned radius (1−u)^β. For β=0 the radius is one for u<1 (the value at u=1 is immaterial). Although there are infinitely many centers on D, every compact set is affected by finitely many balls because radii are bounded, so coverage is a well-defined measurable event. Let D_j=R for each interior/circle zero, and D_j=R_+ after reflection if it is an interval endpoint.

Theorem 2:
    P(T_ε/t_ε≤s) → Π_{j:α_j=α} G_{α,β,D_j}(c_j s^κ),  s>0,  (5)

for both schedules. This limiting CDF is continuous and proper, strictly between zero and one at each finite positive s. Only zeros of maximal α contribute; each gives an independent limiting bottleneck. Its right tail is explicitly characterized:

    lim_{λ→∞} λ^(−1) log(1−G_{α,β,D}(λ)) = −K_D,             (6)
    K_R=2/[(α+1)κ],     K_{R_+}=1/[(α+1)κ].

Consequently for the limit T_* in (5),

    lim_{s→∞} s^(−κ) log P(T_*>s) = −min_{j:α_j=α} c_j K_{D_j}.  (7)

This is a bottleneck limit on an unbounded rescaled domain, not the positive-density Gumbel limit. No arbitrary fractal, infinitely many zeros, higher-dimensional general-growth or merely continuous positive-density theorem is claimed.

## 2. Poisson birth law at a fixed time

At time t the Poisson process consists of centers with intensity t f(x) dx and independent uniform ages on [0,t]. Let U be uniform on [0,1] and write L=2εg(tU) for interval length, M=2εg(t) for its maximal possible length. Its mean is θ/t, θ=θ_ε(t). By the regular variation theorem and dominated convergence (g nondecreasing), as t→∞,

    L/M ⇒ U^β,     θ/(tM)→1/(β+1).                            (8)

For β=0 the limit is one almost surely. In particular the limit distribution has no atom at zero. Zero-length balls, if any, can be ignored for coverage because finitely many isolated points cannot cover a nonempty open missing interval of a finite union of closed positive-length intervals. In the local processes below, ignoring zero-length balls also does not affect compact coverage except a null set; the limiting ages are strictly positive almost surely. When counting endpoints we count only positive-length intervals; P(L>0)→1 by (8).

Represent each interval on the circle by its positively oriented left endpoint y and length l. On the interval, take the untruncated left endpoint y=x−l/2 for original center x and length l, then intersect its arc with [0,1]. In both cases a left endpoint in the interior is called exposed if it belongs to no other positive-length interval (using strict interior or closed coverage is equivalent almost surely, since centers have densities). For the circle with at least one positive-length ball and M<1, coverage is equivalent to having no exposed left endpoints. Indeed if not covered, choose a gap; immediately following it is a left endpoint not covered by any other interval (ties have probability zero). Conversely an exposed endpoint of a positive-length interval is preceded by a nonempty gap, since only finitely many intervals and no ties are present. For [0,1], coverage is equivalent almost surely to both endpoints 0,1 being covered and no exposed left endpoint in (0,1). The same reasoning applies to each interior gap. These assertions are only used in the fixed-time Poisson model with finitely many intervals.

## 3. Exact asymptotics of exposed endpoints with positive density

We prove first a fixed-time theorem. Let ε→0 and t=t(ε)→∞ be such that Λ_ε(t)→λ∈(0,∞). Then

    f_0 θ∼log t,   M∼(β+1)θ/t,   θ M→0.                        (9)

For the first equivalence use the Laplace principle:
(1/θ)log ∫ f(x)e^(-θ f(x))dx→−f_0 as θ→∞. This follows by the upper bound e^(-θ f_0) and a lower bound over a fixed positive-length neighborhood where f≤f_0+δ, f≥f_0. Since t→∞ and Λ is bounded, θ→∞; combining the Laplace principle with log Λ=O(1) gives (9). The other assertions follow from (8).

Let N_t denote the count of exposed positive-length left endpoints on the circle, or on the interior region [M,1−M] of the interval. We claim

    N_t ⇒ Poisson(λ).                                            (10)

Here and in the proof of (10), symbols such as o(1) are uniform with fixed q (a factorial moment order), as t and ε vary in the stated window. Let F_L be the distribution function of L. Small-gap integrals vanish in the following precise form: for any fixed d_0>0,

    J_t(d_0)=t∫_0^M F_L(d) exp(−t d_0 E[min(L,d)]) dd →0.       (11)

For 0≤d≤M, min(L,d)≥d L/M, so E min(L,d)≥c d, some c>0 eventually by (8). Substitute y=td; integrand after multiplying the measure by t is bounded by e^(-c d_0 y), extended by zero for y>tM. For each fixed y, y/(tM)→0 by (9); F_L(y/t)→0, since L/M converges to a law with no atom at zero. Dominated convergence proves (11). The same bound applies to integrals with P(0<L<d) in place of F_L(d); endpoint equality is irrelevant for integration.

For a positive integer q, apply the factorial Mecke formula to q positively oriented left endpoints y_1,…,y_q with associated iid lengths l_i. Their density measure is t^q∏ f(y_i+l_i/2)dy_i dP_L(l_i), using circle coordinates modulo one; for the interior interval endpoints and M<1/2 all indicated centers are inside [0,1]. Require positive l_i and that no selected arc covers a different selected endpoint. In cyclic order on the circle, if d_i is the gap from y_i to its successor, this is exactly l_i<d_i (null ties). On the line, the q−1 consecutive gaps impose analogous restrictions; the last arc has no following selected endpoint, so no length restriction besides positivity.

Every other random interval is forbidden to cover any selected endpoint. For its length l its left endpoint must therefore avoid the union of arcs [y_i−l,y_i], of total length Σ_i min(l,d_i) on the circle, provided the d_i are its cyclic gaps (the formula includes q=1, d_1=1). On the line this measure is l+Σ_{i=1}^{q−1}min(l,d_i), because the first forbidden interval contributes l and each subsequent interval adds min(l,preceding spacing). At selected interior points the forbidden left endpoints and corresponding centers are within distance M of those points and lie inside the allowed center domain. The actual intensity of the union is t times the integral, also over the independent length l, of f(v+l/2) on this union in the left endpoint variable v. Its void probability is the exponential of minus that intensity.

Partition a sorted tuple into clusters by breaking exactly at gaps ≥M. On the circle at least one such gap exists eventually since qM<1; pick a deterministic break or upper bound by summing q choices. On the line split after the same large gaps. Anchor each cluster at its first endpoint, after a large gap or the first endpoint of the line. Every cluster has diameter at most qM; the forbidden interval union within a cluster is disjoint from those of other clusters at all lengths l≤M, and has length l plus min(l,d) for each small internal gap d. Lipschitz continuity with constant C_f implies replacing f(v+l/2) by f(anchor) changes the void intensity by at most O(t q² M²)=o(1) in total, because forbidden neighborhoods are of total length ≤qM. Likewise the product of endpoint density factors f(y_i+l_i/2) is bounded above and below by (1+O(qM)) times the product of f(anchor) for the q endpoints, uniformly since f≥f_0. These estimates hold even if a cluster crosses the circle coordinate seam: use the circle metric and unwrap that cluster after its chosen break.

Thus when all gaps are large, the factorial integrand after the length averages equals uniformly (1+o(1)) ∏_{i=1}^q [ t f(y_i)e^(-θ f(y_i)) ], since the selected lengths need only be positive and its probability tends to one. For configurations with at least one small gap, bound the integral using the cluster anchors and small-gap coordinates. The anchor of each cluster contributes factor t f(anchor)e^(-θ f(anchor)). Each of its additional endpoints contributes at most

    t f_max F_L(d) exp(−t f_0 E[min(L,d)]),    0≤d≤M,

because the immediately preceding arc is required to end before that endpoint. All these restrictions involve distinct selected marks, and the remaining void factors have already been separated. With q fixed, the change of variables from ordered positions to anchors and internal distances has Jacobian one away from a coordinate seam (or by using lifted cyclic coordinates). Drop all restrictions on anchor separation and on cluster fitting to get an upper bound by the product of their full-domain integrals and the independent small-gap integrals. The finitely many orderings and cluster-size patterns contribute only constants depending on q. The anchors have total integrals at most Λ=O(1), and each small-gap integral tends to zero by (11) times f_max. Therefore the entire contribution of configurations with any small gap is o(1).

For the all-large-gap contribution, the full product integral tends to λ^q, and deleting close endpoint configurations changes it by o(1). To see this, normalize the anchor weight w_θ(y)=f(y)e^(-θ f(y))/∫ f e^(-θ f). Its supremum is O(θ): a density minimum has a neighborhood (one-sided if necessary) of length at least c/θ on which f≤f_0+C/θ, by Lipschitz continuity; hence the normalizing integral is at least c' e^(-θ f_0)/θ, while the numerator is at most f_max e^(-θ f_0). The uniform case also satisfies this estimate. Under the q-fold product of these weights, the probability of any pair within M is O(q² θ M)=o(1). On the line, the weight of the omitted end collars of total width 2M is likewise O(θ M)=o(1). Thus the all-large-gap integral is Λ^q(1+o(1)). Combining cases gives E[(N_t)_q]→λ^q for every fixed q, including q=1. The factorial-moment characterization of the Poisson law yields (10); for instance higher moment bounds imply uniform integrability along tight subsequences and the Poisson moment sequence is determinate.

For the interval, the omitted end collars and endpoint failures are negligible. At every fixed y∈[0,1], the intensity of covering intervals is at least f_0 θ/2, since a ball of length l≤M<1 has intersection with the allowed center domain of length at least l/2. Thus each of 0,1 is uncovered with probability at most e^(-f_0 θ/2)=t^(−1/2+o(1)). By one-point Mecke, the expected number of exposed positive-length left endpoints in the collars [0,M] and [1−M,1] is at most 2 t M f_max e^(-f_0 θ/2)=o(1). For the circle the chance of no positive-length intervals at all is e^(-t P(L>0))=o(1). The exposure characterization in §2 and (10) now imply in either domain

    P(covered at t)→e^(−λ).                                      (12)

This proof does not require a special density law for mark lengths or a smooth growth function.

## 4. Time centering and deterministic transfer

We now turn (12) into (2). The function θ_ε is absolutely continuous, increasing to infinity; since g is eventually positive and nondecreasing, θ'_ε(t)=2εg(t) almost everywhere and θ'_ε(t)≥θ_ε(t)/t. For each fixed t>1, Λ_ε(t)→t as ε→0. For each ε>0, Λ_ε(t)→0 as t→∞. At the time when θ_ε(t)=2/f_0, that time tends to infinity as ε→0 and Λ_ε(t)≥ t e^(-2 f_max/f_0)→∞. On the region θ_ε(t)>2/f_0, the almost-everywhere derivative of log Λ is

    1/t − θ'_ε(t) [∫ f² e^(-θ f)/∫ f e^(-θ f)]
      ≤ (1−f_0 θ_ε(t))/t <0.

Therefore its large root is unique for small ε and tends to infinity. Equations (8)–(9) hold at that root. Karamata's integral theorem gives θ_ε(t)∼2ε t g(t)/(β+1). The uniform convergence theorem for regularly varying functions yields, for any fixed real x and b_ε=o(t_ε),

    θ_ε(t_ε+x b_ε)−θ_ε(t_ε)
       =2ε ∫_{t_ε}^{t_ε+x b_ε} g(u)du
       =2ε g(t_ε)x b_ε(1+o(1))

for x≠0 (and zero at x=0); the approximation is uniform for x in compact sets in the sense of an additive o(εg(t_ε)b_ε). With the specified b_ε and f_0 θ_ε(t_ε)∼log t_ε, the difference tends to x/f_0. The probability weights proportional to f e^(-θ f) concentrate on arbitrarily small neighborhoods in density value of its minimum: for δ>0, the mass of f≥f_0+δ is exponentially small relative to a positive-length neighborhood where f≤f_0+δ/2. Consequently

    Λ_ε(t_ε+x b_ε)/Λ_ε(t_ε)→e^(−x)

by bounded convergence applied to e^(-(θ(t_ε+xb_ε)−θ(t_ε))f), and by (t_ε+xb_ε)/t_ε→1. Equation (12) gives the Poisson-birth Gumbel law; if the infimum is not attained exactly, sandwich between coverage at t_ε+(x−δ)b_ε and t_ε+(x+δ)b_ε and then let δ↓0.

For deterministic births, couple the two models using the same iid sequence of centers, with Poisson birth times T_i^P=E_1+…+E_i, where E_i are independent rate-one exponential variables independent of centers. For a deterministic horizon h→∞, Kolmogorov's maximal inequality gives

    P(max_{i≤ceil(2h)} |T_i^P−i| > √h log h)→0.                 (13)

On this event of high probability write d=√h log h. For times t in any fixed O(1) neighborhood relative to h with t+d<h (enlarge h by a fixed factor if needed), Poisson coverage at t−d implies deterministic coverage at t, which implies Poisson coverage at t+d. Indeed every relevant index is ≤ceil(2h), by monotonic birth times, and for each such ball its age is ordered in the required direction. This uses only monotonicity of g. Take h=2t_ε in the positive-density case, and fixed x in the Gumbel window. Since d=o(b_ε), use the preceding two-sided time sandwich and continuity of the limiting CDF to transfer (2), even for a nonattained cover infimum.

The plateau formula follows by dominated convergence after factoring out e^(-θ f_0) from ∫ f e^(-θ f). The isolated-minima expansion follows by the elementary Laplace integral: on a side with f(x_j+h)−f_0∼c_j |h|^{r_j}, substituting θ^(1/r_j)h and bounding between (1±δ)c_j terms gives contribution f_0 Γ(1+1/r_j)c_j^(−1/r_j) θ^(−1/r_j)e^(-θf_0). Away from minima there is a fixed positive gap above f_0 and the contribution is exponentially smaller. Thus only maximal r_j=r survive, giving ∫ f e^(-θ f)∼C θ^(−1/r)e^(-θf_0). Taking logs of Λ=1 and using log θ=log log t−log f_0+o(1) proves (3). This completes Theorem 1.

## 5. Vanishing-density bottlenecks: local limit and global localization

Under (4), fix s>0 and first take Poisson births. Choose disjoint fixed small neighborhoods of the finitely many zeros, and local coordinates y=x−x_j (reflected if endpoint). At a zero of critical exponent α, zoom space by a=a_ε and time by t_ε. On every bounded spatial window and bounded rescaled time interval the intensity measure becomes

    t_ε a f(x_j+a z) dz du → c_j |z|^α dz du

on the limiting line or half-line. This convergence holds in L^1 on bounded windows: the power asymptotic gives a uniform multiplicative approximation for 0<|az| within a small enough neighborhood, and the value at z=0 contributes no measure. Independent Poisson restriction on disjoint original neighborhoods gives asymptotically independent local processes around distinct critical zeros. Local convergence can be realized by coupling Poisson processes with their intensity measures on any compact window using the common part of the two finite measures, so that with probability tending to one their actual points on the window agree.

At fixed time s in scaled units, a mark u<s has rescaled radius

    εg(t_ε(s−u))/a = g(t_ε(s−u))/g(t_ε) → (s−u)^β.             (14)

This is uniform away from u=s by regular variation, and for the finitely many coupled marks on a compact window all ages are strictly positive almost surely. All radii up to s are bounded by a constant (depending on s) by (14) at u=0 and monotonicity. Thus to determine coverage of a fixed compact subinterval of local coordinates, include sufficiently large compact windows of centers and times; outside centers cannot affect that compact set. After the coupling, the covered intervals' endpoints converge. The compact coverage indicator is almost surely continuous at the limiting marks and radii. Indeed the minimum over the compact set of the maximum of finitely many continuous functions radius_i−|x−center_i| is nonzero almost surely whenever there is any relevant interval. Equality zero would force an endpoint of the compact set to coincide with a ball endpoint or two ball endpoints to touch, since a finite union of intervals changes between covered and uncovered only at endpoints. Conditional on age marks, center positions have densities; all such endpoint equalities have probability zero. This also treats β=0 fixed radii. If no intervals exist the compact set is not covered and this event is stable. Compact intervals within a half-line are understood relative to it, with endpoint zero included. Thus for finitely many compact windows about critical zeros the joint local coverage probability converges to that of the stated independent limiting processes at time s.

We need uniform control outside these compact local windows; local convergence alone would not imply (5). Use only births in the first half of the time interval [0,s t_ε], which at final time s t_ε have ages at least s t_ε/2. By (14) there is a constant c_s>0 such that their original radii are at least c_s a for small ε. Partition A into deterministic cells of length between c_s a/4 and c_s a/2, using intervals or arcs; choose a uniform mesh with a rounded number of cells so that their lengths are all in this range. If every cell in a region of interest contains one of these early centers, the entirety of those cells is covered. The early center count in a cell I is Poisson with mean (s t_ε/2)∫_I f.

For cells in a sufficiently small fixed neighborhood about zero x_j, the power asymptotic yields a local lower bound f(x)≥c'_j|x−x_j|^{α_j}. Let k≥0 index the cell's distance from x_j in units of its cell length, counting the finitely many closest cells as k=0,1. There are only O(1) cells in each successive such distance band. Since cell widths are bounded above and below by fixed positive multiples of a, the integrated lower bound, including for a cell meeting the zero itself, is

    ∫_I f ≥ C_s a^(α_j+1)(1+k)^{α_j}.                         (15)

For the nearest cells this follows by integrating the power over an interval of length at least c_s a/4, minimized when centered at the zero; for distant cells every point except bounded bands is at distance at least const·ka. The same lower bound applies near interval endpoints using one-sided cells. Constants may depend on the fixed zeros, f, s but not ε or k. Cells crossing the boundary of a chosen neighborhood are either away from its zero by a fixed distance, or can be included in a slightly larger neighborhood where the same bound applies.

By (4), for a critical zero the early-center mean in (15) is at least C_s'(1+k)^α for small ε. Summing empty-cell probabilities for all k≥R/C_s−O(1) bounds the probability of any missing coverage outside its local ±R a window but within the fixed neighborhood by a tail of the convergent series Σ e^(-C_s'(1+k)^α); this tends to zero as R→∞, uniformly in ε. At a subcritical zero α_j<α, the bound contains the stronger prefactor a^(α_j−α)→∞. Summing over all k≥0 the empty-cell probabilities is then o(1), by dominated convergence of the same convergent exponential series (with exponent α_j>0). Away from all zero neighborhoods, f has a positive minimum, cell means at least C_s t_ε a∼C_s a^(−α), and the O(a^-1) empty-cell union bound tends to zero. These estimates prove that all regions outside the scaled bounded windows about critical zeros are covered with probability tending to one as ε→0 followed by R→∞. Cells intersecting a window boundary are covered by the same bounds with R adjusted by a fixed constant in scaled coordinates.

Exactly the same argument for each limiting Poisson process at time s shows that outside large compact windows, the coverage failure probability is controlled by Σ_{k≥R/C_s} e^(-C_s'(1+k)^α). Use a fixed mesh and births before s/2, with lower radius (s/2)^β (one if β=0). Thus compact coverage converges as R→∞ to the full-domain coverage probability. Combining upper and lower comparisons for the prelimit with the local compact limit, then letting R→∞, gives the product of full-domain probabilities at time s for the independent inhomogeneous growing processes.

Under the deterministic rescaling z=s^β w, u=s v in each such limiting process, time interval [0,s] becomes [0,1], interval radii divide by s^β, and intensity c_j|z|^α dz du transforms to c_j s^(1+β(α+1)) |w|^α dw dv. The spatial domain R or R_+ is preserved. This proves exactly the right side of (5) as the limiting Poisson fixed-time coverage probability.

## 6. Proper continuous bottleneck law and deterministic transfer

Consider one limiting growing process on D with intensity c |z|^α dz du in unscaled time u≥0 and growth v^β. Its time-s coverage probability is G_{α,β,D}(c s^κ) by the preceding rescaling. It is less than one for every positive finite s, since the origin is uncovered with positive probability: the potential covering center-time set has finite intensity. It tends to zero as s↓0, since that intensity tends to zero. It is positive at every s>0: partition D into disjoint cells of length less than (s/2)^β (length less than one if β=0), use births before s/2, and require each cell to have a center. These are independent Poisson tests of strictly positive probabilities, approaching one so rapidly with distance from the origin that the sum of their failure probabilities is finite by (15) in the limiting geometry. The resulting infinite product is positive. As s→∞, the union bound on empty cells in the rescaled fixed-age model gives coverage probability tending to one: choose a fixed mesh of length less than (1/2)^β and births before u=1/2, then each cell has mean bounded below by c' λ (1+k)^α with λ=c s^κ→∞. The sum over all k of failure probabilities tends to zero. Hence this defines a proper nondegenerate cover-time CDF.

For continuity at any s>0, first consider coverage of a fixed compact interval in D. The events just before/after s converge to the fixed-time event almost surely: restrict to a bounded center window large enough to determine coverage for times up to s+1 (bounded radii), and consider only finitely many marks there. There is almost surely no birth at exactly s, and conditional on their ages the endpoint equalities excluded in §5 have probability zero. For β>0 the existing interval endpoints vary continuously in time, and the signs of compact coverage margins are locally fixed. For β=0 radii are constant one after birth and no birth occurs at s. This proves no atom for the compact cover time. At the earlier fixed time s/2, the far-cell summable failure estimates imply almost surely that all of D outside some random bounded compact interval is covered (Borel–Cantelli, no independence needed). These far points remain covered at subsequent times. Thus in a neighborhood of s the full-domain coverage condition reduces to that of one of a countable family of compact intervals. An atom of the full-domain cover time at s would imply an atom event for one of these compact cover times at s, which has probability zero. The full-domain CDF is continuous; its finite product over critical zeros is also continuous. Use this continuity and the time sandwich as in §4 to identify the fixed-time limits with the CDF of the original cover infimum.

For deterministic births, apply the same coupling (13) with h=(s+2)t_ε. Its time discrepancy d=o(t_ε). Fixed positive s can be bracketed by s−δ and s+δ, and letting δ↓0 using the limiting continuity transfers (5) for the deterministic schedule. No uniform-in-s Poissonization assertion is needed.

## 7. Exact logarithmic right tail of one bottleneck

Work now in the fixed-age definition of G, with intensity λ|z|^α dz du on D and radii R(u)=(1−u)^β. The intensity coefficient at a point x is

    K_D(x)=∫_0^1 ∫_{D∩[x−R(u),x+R(u)]} |z|^α dz du.

For D=R this is minimized at x=0, because for each fixed radius the integral of an even function increasing in |z| over an interval of prescribed length is minimized by centering at zero (differentiate in x≥0 or compare the slices). For D=R_+ the truncated integral is also minimized at zero: x∈[0,R] gives [0,x+R], increasing in x, and x≥R gives an interval of length 2R moving to the right on the positive half-line. Thus K_D=min_x K_D(x)=K_D(0), with

    K_R(0)= (2/(α+1))∫_0^1 (1−u)^{β(α+1)}du =2/[(α+1)κ],
    K_{R_+}(0)=K_R(0)/2.

Failure to cover the origin has probability e^(-λ K_D), a lower bound on total failure.

For an upper bound use a countable mesh of spacing η>0 in D (include zero), and require each mesh point x to be hit by a ball whose radius exceeds its center distance by at least η. It suffices to use only radii R(u)≥η and reduce them to R(u)−η; equality cases have no effect. This condition covers the entire domain, since every point is within η of some mesh point. Its failure probability is at most the sum over mesh points of e^(-λ K_{D,η}(x)), where K_{D,η} is the analogous integral with those reduced radii. For fixed η small and positive, K_{D,η} is again minimized at zero by the same argument, and K_{D,η}(0)→K_D as η↓0 by monotone convergence. Also K_{D,η}(x)≥C_η |x|^α for |x| large, by considering u≤1/2, for which the reduced radius remains bounded below. To bound the countable sum, take a fixed large cutoff R so that at each mesh point |x|≥R the latter bound satisfies C_η|x|^α≥K_{D,η}(0)+1+(C_η/2)|x|^α. The remote sum for λ≥1 is at most a finite constant times e^(-λ(K_{D,η}(0)+1)); the finitely many inner points each give at most e^(-λ K_{D,η}(0)). Hence limsup of λ^-1 log failure is at most −K_{D,η}(0). Let η↓0 and combine with the origin lower bound to obtain (6). For a finite product CDF, failure is bounded below by the largest individual failure and above by their sum, giving (7). Theorem 2 is proved.

## 8. Prior and scope

The primary Aldous model and ORdős95 secondary deterministic-birth record were directly inspected. The homogeneous static arc formulas and gap limits are longstanding; Hall (1984) treats fixed-length segments with nonuniform density and positive minima, Hüsler (1988) treats fixed-length coverage with zero-density minimum, and later maximal-spacing literature addresses positive power minima. Siegel–Holst (1982) treats random arc lengths under uniform centers. The exact length-scaling/cluster factorial argument above is not claimed to originate the general Mecke or Poisson-gap method. Penrose–Higgs 2026 explicitly derive homogeneous Poisson linear birth-growth results from variable-radius Boolean coverage; their unrestricted Lemma 3.1 is itself prior Janson-type theory, and their restricted smooth-domain Theorems 2.2–2.3 focus on d≥2. The present statements combine the varying-age regular-variation regime, both birth schedules, positive Lipschitz nonuniform and multiple power-zero minima, and boundary bottleneck limits; β=0 fixed-radius special cases and homogeneous linear Poisson results are specifically not novelty claims. An independent direct World Research State search of exact source2101.12671, ORdős95 and deterministic growing-ball Gumbel/inhomogeneous regular-variation phrases found no exact matching package; internal source-ID repository search returned zero. Conventional literature and indexed alternate repository searches found the above adjacent prior and original source. Priority is provisional, especially given access limits on some old spacing articles; no external-review or formal verification claim.
