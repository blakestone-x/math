# Full conditional maximum-profile and rare-extreme excursion shape laws for critical branching random walks in time environment

Same source program, companion after independently reviewed main publication. Depends on final parent 22663B SHAa2e28df80c597473464e2cab85b446044e5d450e66e2aa604f5c7f6e1f73dc95, immutable published main commit 9e6b364cde19ab3dccc485591734d5a5f665237f at https://github.com/blakestone-x/math. Main exact tail constant resolved Fu–Hong 2026 Conj1 under source Assumption1. This candidate extends its grid method to a functional convergence and exact joint rare-extreme shape/lifetime; no additional original named conjecture count. Three independent mathematical/source audits passed.

## 1. Notation, exact theorem and scope

Fu–Hong, *On the maximal displacement of critical branching random walk in random environment*, arXiv2503.15841v1, SPA199 (2026) 104973, DOI10.1016/j.spa.2026.104973. Same actual source Assumption1: iid generation-shared environment F_j, log offspring means X_j with mean0 variance σ²∈(0,∞), standardized truncated second moment log^(2+δ) as in parent; independent standard Gaussian spatial jumps on each edge. Start one particle at0. S_j=Σ_{i≤j}X_i, Z_j population, M_j generation maximum (−∞ if extinct), M=sup M_j≥0. Extinction time D=min{k≥1: Z_k=0}, finite almost surely; choice of last living generation D−1 versus D differs by one only.

For n→∞ set

    L_n=D/n,
    e_n(t)= S_(⌊nt⌋)/(σ√n) if ⌊nt⌋<D, and 0 otherwise,
    H_n(t)= max(0,M_(⌊nt⌋))/(√σ n^(3/4)), 0 if extinct.

These are right-continuous step paths with compactly supported realizations; use D([0,∞)) with Skorohod J1 on compacts. We prove stronger asymptotic uniform-on-compacts approximation by continuous paths. In limit for positive continuous excursion e lifetime L(e), define A_t(e) exactly as parent suffix-min variational functional for 0<t<L(e):

    A_t(e) = sup {g(t): g∈H¹([0,t]), g(0)=0,
                  (1/2) ∫_0^u |g'|² ≤ min_{u≤s≤t} e(s), all u≤t},

and A_t=0 at t=0 and after L. It is continuous including endpoints by parent variational continuity proof and A_t≤√(2t e(t)). Let W(e)=sup A_t(e).

**Conditional process theorem.** For any fixed ε>0, condition on Z_⌊εn⌋>0. Then jointly

    (e_n,H_n,L_n) ⇒ (e^(ε), A(e^(ε)), L(e^(ε)))                 (1)

where e^(ε) has Brownian excursion law conditioned on lifetime>ε: positive Brownian meander over [0,ε], continued by independent variance-one BM from its endpoint to first hit0 and zero thereafter. Full process limit holds in product J1-on-compacts and ordinary real lifetime. In fact, both coordinate path limits continuous and the proof controls uniform-on-compacts error against finite-grid interpolation; no claim about entire branching tree or actual log-population process beyond earlier source inputs. The scaled whole maximum M/(√σ n^(3/4)) may be adjoined jointly to (1) with limit W(e^(ε)).

**Rare-extreme tilt theorem.** For a real threshold x→∞ let n_x=(x/√σ)^(4/3), not necessarily integer; define e_x,H_x,L_x as above with this real-valued scale replacing n. Conditional on M>x,

    (e_x,H_x,L_x,M/x) ⇒ (e,A(e),L(e),W(e))                      (2)

under probability law equal to normalized positive Itô excursion measure N restricted to W(e)>1, with parent normalization N(L>t)=t^-1/2. Its explicit probability representation is:
- choose duration-one standard Brownian excursion E under tilted law with density W(E)^(2/3)/E[W(E)^(2/3)] relative to ordinary normalized Brownian excursion;
- independently choose R≥1 with P(R>u)=u^-1/2 for u≥1;
- set L=R W(E)^(-4/3), e(t)=√L E(t/L) for 0≤t≤L and zero after;
- A_t(e)=L^(3/4) A_(t/L)(E), and W(e)=R^(3/4).

Consequently M/x tends Pareto exponent2/3, independent of the normalized excursion shape in this limit, and the lifetime normalized by n_x has the exact above coupled law. Equivalently under M>x the duration-normalized environment and positive spatial maximum profile

    ( S_(⌊D u⌋)/(σ√D) for u<1, 0 at u=1;
      max(0,M_(⌊D u⌋))/(√σ D^(3/4)), 0 if empty;
      0≤u≤1 )

converge jointly in J1 (continuous limit) to (E,A(E)) under tilted E law, independent of the limiting M/x. These are log-mean environmental paths and maximum profiles only; not genealogy, ancestry path, or actual maximizer time uniqueness.

Prior: source fixed-generation meander law and deterministic moderate deviation theorem, Afanasyev–Geiger–Kersting–Vatutin BPRE survival and meander limit, classical Brownian excursion disintegration, all credited in parent. Parent newly obtained entire scalar tail; this proof adds uniform profile and exact conditional shape tilt. Direct author/ID + joint maximum profile/lifetime conditioned rare BRWRE searches and indexed prior screening in parent found no matching theorem; external priority provisional. No non-Gaussian jumps or spatially varying environment claim.

## 2. Joint environmental path, survival and finite grids

Fix ε>0, use P_(n,ε)=P(.|Z_⌊εn⌋>0). Parent §§3–4 proves actual joint one-horizon approximation conditional on Z_m>0, with strict reduced-mean perturbation where needed; the environmental path convergence under P_(n,ε) up to every fixed T to meander followed by unrestricted independent BM B^(ε), and actual survival indicator at any fixed t>ε approximated in probability by 1{min_{⌊εn⌋≤j≤⌊nt⌋}S_j>0}. Its boundary event in the continuous limit has probability0 for fixed t>ε. At t≤ε survival certain. These conclusions jointly hold with environment for every finite set of deterministic times, by union of approximation errors.

In particular actual L_n converges jointly with unrestricted scaled environment on any compact [0,T] to L = first zero of B^(ε) after ε. Here is a precise argument independent of assuming continuity of a first-hitting-time map for arbitrary discrete paths. Conditional lifetime tail for t≥ε equals P(Z_⌊nt⌋>0)/P(Z_⌊εn⌋>0) up to at most one grid step, hence →√(ε/t), so L_n tight and L_n≥ε−o(1). Across any subsequential joint limit of unrestricted environment and lifetime, take Skorohod representation. For every rational t>ε except at most countably many atoms of the limiting lifetime (one can also use its explicit continuous tail), the observed survival indicator 1_{L_n>⌊nt⌋/n} converges to indicator of limiting lifetime>t. By parent approximation it also converges jointly to 1{min_[ε,t] B^(ε)>0}, i.e. 1{L>t} (probability of min=0 at fixed t zero). For t≤ε both one. Simultaneous equality on countable dense grid identifies limiting lifetime exactly L. Unrestricted environment on compacts converges to B^(ε) by consistency; joint lifetime/environment thus established. The stopped/zeroed path e_n converges jointly to e^(ε): on compact intervals, away from random neighborhood of L, life indicators agree eventually on coupling and unrestricted paths converge uniformly; in small neighborhood of L, continuity B^(ε)(L)=0 bounds discrepancies arbitrarily small, including step rounding. This gives uniform-on-compacts convergence of the stopped environment on representation. We do not assume continuity of hitting time without the survival proof.

Parent §5 additionally establishes for any fixed finite grid of times, under P_(n,ε), joint convergence of scaled positive M_j and environment to corresponding A_t(e^(ε)), zero at extinct times. Specifically errors of source one-horizon approximation restricted to survival later or earlier transfer by bounded ratio P(Z_m>0)/P(Z_⌊εn⌋>0) as parent (7); finite union suffices. Combine with preceding lifetime argument by joint tightness and rational grid identification, or retain L_n as additional tight coordinate in parent finite-grid limit. No independence between horizons is assumed.

## 3. Two-sided interpolation control of entire positive maximum path

Parent final §5 finite-horizon population entropy cap, from first moment and conditional environment tightness, gives for every fixed T>0

    lim_(C→∞) limsup_n P_(n,ε)(max_{k≤⌊Tn⌋} Z_k
                              >exp(Cσ√n))=0.                  (3)

We extend the parent grid-maximum bound to all individual times. Fix grid 0=t_0<...<t_r=T, spacings≤δ. Write integer indices m_i=⌊nt_i⌋. Consider every vertex u up to generation ⌊Tn⌋, and every ancestor v of u whose generation differs by at most δn+2 (this includes all ancestors back to preceding grid and all intervening ancestors of vertices at right grid). Conditional on actual tree and environment, each path difference V(u)−V(v) is centered Gaussian of variance ≤δn+2; zero-length pairs identically zero. Total number of such pairs on population-cap event is at most (Tn+1)^2 exp(Cσ√n), no independence needed. Thus for fixed ρ>0,

    P_(n,ε)(exists such pair with |V(u)−V(v)|>ρ√σ n^(3/4),
                  max Z≤exp(Cσ√n))
       ≤2(Tn+1)^2 exp(Cσ√n−ρ²σ n^(3/2)/(2(δn+2)))→0

if δ sufficiently small depending on C,ρ. Conditioning survival/population uses only genealogy/environment, not movement.

On complementary good event, for any j∈[m_i,m_(i+1)]:
- any living vertex at j descends from a vertex at m_i; hence M_j≤M_(m_i)+ρ√σ n^(3/4) if alive. If empty its positive max zero. This implies H_n(j/n)≤H_n(m_i/n)+ρ always.
- if M_(m_(i+1))>0, choose maximizing living vertex at right grid. It has ancestor at j, so M_j≥M_(m_(i+1))−ρ√σ n^(3/4), giving H_n(j/n)≥H_n(m_(i+1)/n)−ρ. If right grid max nonpositive or extinct, its positive max zero and inequality remains valid trivially.

These two inequalities hold regardless of doom of earlier lineages, and explicitly cover interval containing extinction. They sandwich every positive maximum between right and left grid values with small respective errors. There is no monotonicity assumption on M_j. Linear interpolation of actual positive grid values thus has uniform distance at most ρ plus maximal adjacent grid-value difference from H_n on [0,T], with rounding t_i versus m_i/n causing only at most one time step and covered by the same grid pair bounds. More simply for t∈[t_i,t_(i+1)), m=⌊nt⌋ between these integer endpoints and the same bound applies to interpolation at actual t, which lies between their two values.

By §2 finite-grid convergence, for each fixed grid the adjacent differences converge in law to those of A_t(e^(ε)). Since limiting A path continuous on [0,T], its modulus of continuity tends0 almost surely as meshδ→0. To obtain uniform approximation: for arbitrary error tolerance choose C large so entropy exception limsup small by (3), choose ρ small, then choose δ small enough both for Gaussian union bound and for limiting modulus probability small. Along grids becoming fine with these parameters, continuous interpolation of actual grid vectors converges in law to interpolation of limit vectors, which approximates continuous limit uniformly. Standard converging-together argument for bounded Lipschitz functionals in J1 (uniform distance dominates J1), jointly with tight environment/lifetime coordinates, gives H_n⇒A(e^(ε)) in J1 on [0,T] and full joint convergence. In particular the proof explicitly controls uniform interpolation error rather than deriving tightness from one-sided upper maxima only.

Consistency across compact intervals yields joint local J1 convergence on [0,∞). Parent law of whole-lifetime maximum can now be adjoined: on event D≤Tn the maximum over all times equals compact [0,T] supremum; under P_(n,ε) complementary probability tends √(ε/T), and limit analogous. Compact supremum is continuous at continuous limit paths under J1. Send T→∞ to get joint (1) with M/(√σ n^(3/4))⇒W(e^(ε)). This proves the stronger conditional process statement.

## 4. Removing initial survival conditioning under rare extreme

Consider bounded continuous test function Φ on joint path/lifetime/maximum space. For fixed ε>0 and threshold y>0, parent and §3 yield

    √n E[Φ(e_n,H_n,L_n,M/(√σ n^(3/4)))
            1_(M>y√σ n^(3/4)) 1_(Z_⌊εn⌋>0)]
      → K N[Φ(e,A(e),L(e),W(e)) 1_(W>y, L>ε)].

This uses P(Z_⌊εn⌋>0)∼K/(√ε√n), and no atom at W=y under excursion measure by lifetime disintegration established in parent. For complement Z_⌊εn⌋=0, absolute expectation up to √n bounded by ||Φ||∞ times source early-death remainder Eq68 after scale change, which vanishes as ε↓0, exactly as parent §6. Monotone support limit and integrability of ||Φ||∞1_(W>y) under N give

    √n E[Φ(...) 1_(M>y√σ n^(3/4))]
      → K N[Φ(e,A(e),L(e),W(e))1_(W>y)].                       (4)

In particular divide by same limit for Φ=1, positive finite N(W>y), to obtain conditional joint law. For real x→∞ let n=floor((x/√σ)^(4/3)). The moving threshold y=x/(√σ n^(3/4))→1; replace by1 in conditional convergence using sandwich of probabilities of W within arbitrary fixed η of1 via (4), no limiting atom. Real scale n_x can replace n in all variables: n/n_x→1, so paths undergo time dilation by factor→1 and amplitude scaling→1; local J1 convergence to continuous paths and tight lifetime allow this continuous change. M/x corresponds to scaled maximum divided by y→1. This proves (2) for all real thresholds, not only integer scales.

## 5. Excursion shape tilt and exact independent Pareto factor

Parent normalized positive Itô measure has disintegration

    N(de)=∫_0^∞ (1/2)ℓ^-3/2 dℓ · Law(√ℓ E(t/ℓ)),

standard duration-one excursion E. Its max functional obeys W(e)=ℓ^(3/4)W(E), with 0<W(E)<∞ and finite positive E W(E)^(2/3). Restrict W(e)>1, equivalent ℓ>W(E)^(-4/3). Integrating lifetime gives W(E)^(2/3), so normalized E law is tilted by exactly this factor. Given E, substituting ℓ=W(E)^(-4/3)R into restricted density and dividing by W(E)^(2/3) gives (1/2)R^-3/2 dR for R>1, independent of E. This proves representation; W(e)=R^(3/4) hence P(W(e)>v)=v^-2/3 for v≥1, independent of tilted E, consistent with parent's scalar regular variation. Lifetime L=R W(E)^(-4/3) couples shape and extreme amplitude as stated.

The dilation map of paths to duration1, using amplitude factors L^-1/2 for environment and L^-3/4 for positive maximum profile, is continuous at every pair of continuous compact excursion/profile paths with 0<L<∞. To check explicitly, on joint Skorohod representation local J1 with continuous limit gives uniform on bounded intervals; L_j→L, and uniform continuity on a fixed compact containing these intervals controls evaluating at L_j u versus L u, uniformly 0≤u≤1. Division by converging positive L powers harmless. Our discrete e_n at t=L_n is zero by definition and H_n likewise; rounding errors vanish by the already established path convergence. Hence continuous mapping of (2) yields duration-normalized paths converging to E,A(E) and independence of their limit from M/x, as asserted.

No assertion about a.s. quenched conditional law, individual extreme particle ancestry, maximizing-time uniqueness, or non-Gaussian jumps. Same source assumptions precisely as independently reviewed parent. The new functional and tilted laws follow from the stronger two-sided ancestor interpolation control and explicit Brownian excursion mixing; no further named problem count.
