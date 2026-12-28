# Thermodynamic persistence diagrams for arbitrary sampling laws; planar total persistence

Internally audited proof, 28 December 2026. Two independent mathematical and source audits passed. External priority and peer review remain open. This is a full arbitrary-measure vague-diagram theorem in all fixed dimensions/degrees for ambient Čech and Rips, and a full planar ambient Čech resolution of Adams et al. Conjecture 4.3 (all nontrivial degrees, with H0 already classical). The [companion counterexample](Total-Persistence-Counterexample.md) disproves the all-dimensional Conjecture 4.3 in ambient Čech H1 for every d≥6, while this positive theorem holds in the plane. [General simultaneous multi-sphere weighted divergence](Multisphere-All-Low-Degrees.md) extends the negative result to every low degree h with the same law and subsequence. [Standalone paper (PDF)](Multisphere-Counterexample.pdf) · [LaTeX source](Multisphere-Counterexample.tex). No claim for Čech dimensions 3–5 at p=1. [Separate positive Vietoris–Rips H1 total-persistence theorem](Vietoris-Rips-H1-All-Dimensions.md) covers every ambient dimension d≥2 and compact law, with all powers 0<p<d; higher Rips degrees remain open here.

## Source and priority

Adams, Aminian, Farnell, Kirby, Mirth, Neville, Peterson, Shipman, Shonkwiler, "A fractal dimension for measures via persistent homology", arXiv:1808.01079v4, https://arxiv.org/pdf/1808.01079v4, §4 Definition4.1 and Proposition4.2 (physical p7) explicitly use a nonsingular measure to mean a measure with positive absolutely continuous component, and allow VR, intrinsic Čech, and ambient Čech. Conjecture4.3 physical p8 predicts L_i(X_n)/n^((d−1)/d)→constant for such measures; their "probability one as n→∞" convention is convergence in probability in Def4.1. We prove stronger almost-sure and all finite moments in ambient planar Čech, plus all powers below 2, for arbitrary probability laws (including purely singular). No statement for intrinsic restricted-center Čech.

Prior: Hiraoka–Shirai–Trinh, "Limit theorems for persistence diagrams", arXiv:1612.08371, https://arxiv.org/pdf/1612.08371, Thm1.11 gives homogeneous stationary-process mean and almost-sure persistent-rank law, Thm1.5 vague-diagram law, Cor4.1 rectangle limits; these are essential prior inputs, not new claims. Their model includes both Čech and Rips. Their block argument bounds boundary simplices (moment assumptions); ours deterministic blockwise-net modification avoids any density or moment bound on local sample counts. Divol–Polonik arXiv:1807.03678v5, https://arxiv.org/pdf/1807.03678v5, Theorem 4.3 (physical p9) already establishes expected and almost-sure vague diagram convergence for densities in every finite L^j on compact C¹ d-manifolds, crediting prior Remark 2.4 and HST. Their Remark 4.5(a), Eq (4.7), gives the exact density-mixture formula in that class; neither this formula nor the all-L^p theorem is new. Theorem 4.4 strengthens convergence for the bounded positive density cube/convex-support regime (Eq 4.1). Strong Betti LLN arXiv:1805.05032 assumes density in every finite Lp. The new scope here is arbitrary compact probability including singular components and densities in L¹ only, plus planar ambient Čech full subcritical moments on this class. Goel–Trinh–Tsunoda thermodynamic results and Krebs–Polonik stabilization are further related. The source itself explicitly acknowledges Divol–Polonik and Schweinhart. Classical nerve/alpha persistence, bottleneck stability, Alexander duality, and H0 MST total-length LLN (Steele; Adams Prop4.2) are credited.

Current repo exact source ID search at main 76753b560fd39b1e05cc4b0481993235646778f6 returned Dec24 Topology/Adams-EtAl-Separated-Sierpinski-Periodic-H0-Persistence-Phase-Laws-20261224 and Dec25 Topology/Adams-et-al-Cech-Lifetime-Nonconvergence-Conjecture61-20261225. Both explicitly do NOT answer Conj4.3; second refutes unrestricted empirical normalized **bar-count** lifetime CDF in ambient R4 via superlinear short bars. This is compatible with our all-d vague limit, which uses 1/n and tests away from diagonal, and our planar total moment result. Related Dec28 EKK square-root persistent-rank proof is earlier internal, not claimed new here. Search exact 1808.01079, nonsingular, arbitrary density mixture, planar total persistence, WRS/Diderot/LTS/AIProofWatch indexed variants identified source and named prior, no exact matching all-measure vague theorem or planar all-measure moments. MathDB persistent homology list still marks source scaling conjecture open. Registry screening provisional; no first-priority claim without direct audit.

## Notation and statements

Fix d≥1, degree q≥0, field F and filtration K: ambient Čech of closed Euclidean balls of radius r, or Vietoris–Rips with diameter threshold r. Write D_q(A) for multiset of finite positive-length persistence pairs (b,e) of finite set A (reduced H0, all other degrees usual). Domain Δ={0≤b<e<∞}, with topology relative to [0,∞)^2. Repeated sample sites are treated as one geometric point.

Let μ be ANY compactly supported Borel probability on R^d with Lebesgue decomposition μ=f dx+μ_s. Draw i.i.d. X_i∼μ; let P_n={n^(1/d) X_i:1≤i≤n}, and ξ_n=n^-1 Σ_{(b,e)∈D_q(P_n)}δ_(b,e).

Let ν be the deterministic HST homogeneous intensity-one thermodynamic persistence diagram per unit spatial volume for this filtration, d,q,F, restricted to finite endpoints. For λ>0 put ν_λ=λ (S_{λ^-1/d})_*ν, where S scales both endpoints; ν_0=0. Define mixed intensity measure

       Ξ=∫_{R^d} ν_{f(x)} dx.

Then ξ_n→Ξ vaguely almost surely, and integrals against every fixed compactly supported continuous test converge in all finite absolute moments. This includes d≥1 and q=0. For ambient Čech q≥d both sides zero. No assumption f bounded, positive, or continuous, no restrictions on μ_s, and no moment claim near the diagonal for arbitrary high q. In particular purely singular compact measures have zero vague limit at full ambient dimension scale.

For d=2, ambient Čech, q=1, fix any 0<p<2 and put c_p=∫_Δ(e−b)^p dν(b,e). Then 0<c_p<∞ and

       n^(p/2−1) Σ_{(b,e)∈D_1({X_1,…,X_n})}(e−b)^p
          → c_p ∫ f(x)^(1−p/2) dx

almost surely and in all finite absolute moments. At p=1 this proves the precise scaling of Conj4.3 for planar ambient Čech H1, with exact density dependence and singular component contributing zero. H0 is already Steele for p=1; the same proof below also gives all 0<p<d in H0 for both filtrations (no first claim of classical MST laws). No higher-dimension total persistence, Rips H1 total persistence, or critical p=2 statement.

## 1. Deterministic localization with nets

For 0≤a<b write R_q(A;a,b)=rank H_q(K(A,a))→H_q(K(A,b)). For q=0 temporarily use ordinary H0, so rank equals #components at b. The single essential component changes finite diagram rank by at most one in nonempty A. For q≥1 use ordinary homology.

Three standard elementary facts:
(i) if d_H(A,B)≤ε, the persistence modules are η-interleaved for η=2ε for either filtration. Thus for a≥η and b−a>2η,

 R_q(B;a−η,b+η) ≤ R_q(A;a,b) ≤ R_q(B;a+η,b−η).

For Čech this follows via inclusions of offsets and natural nerve equivalence; for VR nearest vertex maps and contiguous composites give 2ε (standard bottleneck stability/interleaving). Diagram bars endpoint matching within η is also classical. For H0 only b matters, and the same comparison with b±η works when b>η even at a=0.

(ii) If filtered complexes K0⊆K1 have same finite vertex set, individual-time inclusion H_q(K0(t))→H_q(K1(t)) has kernel dimension bounded by #new (q+1)-simplices and cokernel by #new q-simplices (relative LES, including H0). For the commuting square of ranks at a,b, lower bound R(K1)≥R(K0)−dim kernel at b and upper R(K1)≤R(K0)+dim coker at a (factor through common image then extend domain by a complement). Therefore the absolute rank difference is bounded by total #new q- and (q+1)-simplices up to b. We do NOT assume that an exact sequence of persistent homology ranks exists; this elementary rank inequality is at two actual scales.

(iii) In a cube side L≥1, arbitrary finite A has an ε-separated net subset N with d_H≤ε by maximality. Packing gives at most C_d(1+L/ε)^d sites and at most C_d(1+t/ε)^d neighbors within distance 2t of each net site. The count of simplices of a fixed dimension k at scale t is bounded by #net sites times a fixed power of this neighbor bound (both Čech and VR have edges ≤2t). Consequently for fixed a<b, using η< (b−a)/2 and the right inequality of (i), uniform R_q(A;a,b) ≤ C(d,q,a,b,ε) L^d, independent of #sites. This also holds for ordinary H0 when a=0,b>0 (rank comparison via b−η), and for q≥1 at a=0 rank zero.

Now for finite A in R^d with at most n sites, partition into half-open cubes of side L with shift u∈[0,L)^d, assigning boundary points unambiguously. For any cube Q denote A_Q=A∩Q. Fix 0<a<b, choose ε small with 2η<a and 4η<b−a, L≥1+4(b+2η). In each cube take ε-net N_Q⊆A_Q (empty if empty), and N=∪N_Q. Then d_H(A,N)≤ε and blockwise d_H≤ε. Every ball of radius 2(b+2η) contains at most C(d,b,ε) points from N uniformly in shift and L, since it intersects only boundedly many L-cubes and each N_Q is ε-separated. All new simplices when passing from disjoint within-cube complexes of N_Q to global K(N,t), t≤b+2η, use vertices in at least two cubes; at least one vertex lies within 2(b+2η) of a grid boundary. Thus for each fixed dimension their total ≤C #original sites of A in the boundary band of width h=2(b+2η), denoted B_u(A). Here use N⊆A, and each vertex can support only O(1) such simplices by bounded neighbor count. Rank difference by (ii) has same bound.

Combining comparisons first global A→N, then net global→net disjoint, then local N_Q→A_Q gives, for every shift,

 Σ_Q R_q(A_Q;a−2η,b+2η)−C B_u(A) ≤ R_q(A;a,b)
 ≤ Σ_Q R_q(A_Q;a+2η,b−2η)+C B_u(A).                 (1)

Constants depend only on a,b,ε,d,q, not L or A. Empty sets have zero ranks. Ordinary H0 direct sum across disjoint cubes has exact ranks, so no essential-component ambiguity before reduction. For H0 same inequality uses a=0 and b±2η only, with ε small relative to b. For q≥1 a=0 rank zero identically. For q≥1 finite bars all positive birth (finite distinct set has minimum positive spacing).

Average (1) uniformly over u∈[0,L)^d; every site belongs to boundary band for shift fraction at most 2dh/L. Therefore boundary error after averaging ≤C n/L for every finite configuration, regardless of local density. Nets need no measurable choice because the final inequality (1) consists solely of measurable original complexes and boundary counts, and holds for every choice of maximal net.

## 2. Local law without any density hypothesis

Fix a',b' with positive gap, and L≥1. Write S_n for average over u of Σ_Q R_q(P_n∩Q;a',b'), divided by n. In H0 use ordinary ranks; all have fixed-gap uniform cube bound M_L by (iii). For each fixed u changing one sample X_i changes at most two cube terms, each in [0,M_L], so |ΔS_n|≤2M_L/n. Averaging preserves this. McDiarmid bounded-difference inequality yields P(|S_n−ES_n|>t) ≤2 exp(−c_{L,t} n), for fixed t>0. Thus almost-sure S_n−ES_n→0 (and bounded moment concentration). Measurability: cube membership, finite simplex thresholds, homology ranks are Borel functions for finite labelled sets (duplicates collapsed); integration over shifts legitimate.

Shift-average converts sum exactly into integral of cubes over anchors z∈R^d divided by L^d. By translation invariance and change z=n^(1/d)x,

 E S_n = (1/L^d) ∫_{R^d} E R_q({n^(1/d)(X_i−x): X_i∈x+n^(-1/d)[0,L)^d};a',b') dx.             (2)

Boundary shifts have measure zero for each label, so the half-open convention is harmless. Integrand vanishes outside a fixed bounded box for all large n, by compact μ support, and is bounded by M_L.

For Lebesgue-a.e. x, differentiation of measures gives x a Lebesgue point of f with finite f(x) and μ_s(B(x,r))/r^d→0. Let Λ_n the rescaled local intensity measure n μ(x+n^(-1/d)·) restricted to [0,L)^d. Total variation difference from f(x) times Lebesgue on that cube tends to zero: for the AC part it is the rescaled L1 average |f(y)−f(x)|, bounded by centered ball average times constant; for singular part mass=o(1) by same ball bound. This includes f(x)=0. The restricted sample as labelled counting process is binomial with p_n=Λ_n(cube)/n, so p_n=O(1/n) and its law is TV-close to PPP of intensity Λ_n (compare binomial N to Poisson np_n via standard rare Bernoulli coupling, conditional point law same). Poisson processes of intensity measures TV-close are TV-close by common-intensity coupling, also when singular/atomic. Thus local law converges TV to homogeneous PPP of intensity f(x). When atoms repeat, taking geometric support is a measurable transformation and only reduces TV distance. Since R bounded by M_L, convergence of expectations follows without geometric continuity or moment assumptions.

Dominated convergence in (2) yields
 S_n→ (1/L^d)∫ E R_q(Π_{f(x)}∩[0,L)^d;a',b') dx     a.s.

This holds jointly over all countably chosen parameters/shifts L needed below (no random choice of L). It is crucial that concentration acts on local bounded rank, NOT on number of raw simplices, which can have arbitrarily large rare dense clusters.

## 3. Passage to the homogeneous limit and vague convergence

For fixed a',b', HST Thm1.11 gives expected rank/L^d for homogeneous PPP converging to β_{λ}^{a',b'} as L→∞, with λ=f(x). Scaling of space yields ν_λ=λ(S_{λ^-1/d})_*ν, as unit-intensity counts observed in cube of side λ^(1/d)L divided by L^d. For λ=0 count zero. For ordinary H0 the one essential component/L^d vanishes. HST Cor4.1 identifies limits of rectangle differences with these ranks, and at continuity thresholds the ranks themselves agree with measure of {birth≤a',death>b'} (their extended endpoint domain includes ∞; possible infinite-endpoint terms cancel in finite rectangle differences). Use their theorem on extended domain for these comparisons. The uniform deterministic bound (iii) for L≥1 gives domination independent of λ, even arbitrarily large f; hence integrate limits over compact support.

For q≥1 fix positive a<b at continuity thresholds of the mixed extended diagram measure, i.e. the boundary of the rank rectangle has no mass (and all considered rank masses finite by uniform bound). Fix small η>0 such that broadened/narrowed parameters in (1) also continuity thresholds, apply section 2 to each and send L→∞ along integers. The deterministic error C_{η}/L vanishes; then η↓0 in a sequence avoiding exceptional boundary values, yielding a.s.

      n^-1 R_q(P_n;a,b) → ∫ β_{f(x)}^{a,b} dx.

Likewise for q=0 with a=0,b>0, using its one-parameter comparisons and subtracting at most one global essential bar. To see continuity threshold choice exists, the mixed extended measure is finite on every rank region with positive gap by the bound above or by HST rank limits on slightly broadened parameters. Thus only countably many vertical/horizontal coordinate levels carry positive mass away from diagonal, as a countable union of such compact/rank domains. Choose countable dense sets avoiding them. For q≥1 births zero have no limit mass: HST homogeneous Čech/Rips positive-degree birth at zero has no mass, because β^{0,s}=0 for every finite sample and standard rank identification; alternatively, each positive-degree q bar born by a requires a q-simplex present by a. At a→0 the homogeneous PPP expected q-simplex density is O_q(λ^{q+1} a^{dq})→0 for fixed λ>0. With positive death gap the uniform rank bound above gives an intensity-independent domination for the mixed measures, so dominated convergence excludes zero-birth mass in the mixture. Hence rectangles [0,a]×(b,c] can be treated as rank differences with no lower birth cut. For q0 all births zero.

Finite rectangle counts away from diagonal are differences of these ranks, and therefore converge jointly a.s. over a countable generating class with continuity boundaries. On each compact subset of Δ total mass uniformly bounded by a finite cover of such rank rectangles (or by global net packing as in (iii) with containing cube side O(n^(1/d))). Simple-function approximation gives vague convergence against every compactly supported continuous test. Restrict to finite death endpoints, so no statement of convergence at ∞ needed. The same deterministic uniform bound for normalized rank on any fixed compact implies all finite absolute moment convergence of such test integrals by dominated convergence.

For singular all μ, f=0 a.e. and limit zero. This is compatible with unboundedly many very short bars, which disappear from every fixed compact in Δ.

## 4. Planar Čech deterministic control of all lifetime moments below two

Take d=2, q=1. For any finite A of m sites there are at most C m positive-length bars in ambient Čech. In general position this follows from planar Delaunay alpha filtration with O(m) total simplices and natural persistence equivalence to Čech (classical alpha/nerve theorem). For nongeneric sets perturb arbitrarily little into general position, use bottleneck stability: any of finitely many positive bars survives a sufficiently small perturbation matched to distinct bars; hence same bound. Thus repeated points and equal critical values harmless.

Let A=P_n, lying in a fixed box of side C√n after scaling. All positive bar death times ≤C√n (one ball center in sample witnesses intersection of all balls by diameter). Let N_n(t)=# bars of lifetime >t. An ordinary maximal (t/4)-net of A has ≤C(1+n/t²) sites; Čech bottleneck distance ≤t/4. Therefore every bar of life >t in A matches a distinct positive bar in the net, so

    N_n(t)≤C min(n,1+n/t²).                                  (3)

Constants depend on containing box, not n or sample. For 0<p<2, small lifetimes ≤δ contribute at most Cn δ^p. Long lifetimes >T contribute at most T^p N_n(T)+∫_T^{C√n} p t^(p−1) N_n(t) dt ≤ C_p[n T^(p−2)+n^(p/2)], using (3) (if T>C√n the contribution zero). Dividing by n and taking limsup gives uniform tail O(T^(p−2)). This proves length-tail control but not yet escape in both endpoints along diagonal strip at very large birth/death; next argument handles that.

**Maxima separation for all persistent holes, simultaneously over scales.** For generic A let D(x)=min_{a∈A}|x−a| and V_t={D>t} exterior of closed offset. By natural Alexander duality, planar H1 barcode of offsets is the reversed reduced H0 barcode of complements (duals of finite-dimensional spaces preserve rank). Interpret V_t as t DECREASES: components are born at local maxima of D, merge with existing components, and never split. Unbounded exterior is present at every t and is oldest. Finite bounded components born just below finite maximum d have a representative maximizer c with D(c)=d. Elder rule pairs each such representative to the merging level b when its component joins an older one (larger death maximum; ties assigned arbitrary consistent priority). This is the elementary H0 persistence construction on a semialgebraic one-parameter family with finitely many critical values; generic choices can also ensure distinct finite local maxima values. Every finite positive H1 bar (b,d) corresponds to one representative. All bounded-component maximizers lie in conv(A): a point outside has a separating direction along which distances to all sites increase to infinity, so belongs to the unbounded component of every V_t containing it. Local maximum inside bounded component is attained in its compact closure and has positive value; birth is at exactly that value.

Consider two distinct bars with deaths d_i,d_j≥R and lifetimes ≥δ>0, where R≥δ. Label younger as the smaller death (tie via fixed priority), d_i=min deaths. At reverse threshold t=d_i−δ/2 its component is still alive (because t>b_i) and cannot contain any older representative, even an older bar that has itself merged into an even older component; elder rule always retains oldest representative in a merged component. Hence c_i,c_j belong to distinct components of V_t.

For any point on their connecting segment, x=(1−u)c_i+u c_j, and a∈A,
 |x−a|²=(1−u)|c_i−a|²+u|c_j−a|²−u(1−u)|c_i−c_j|²
 ≥ d_i²−|c_i−c_j|²/4.
If |c_i−c_j|² <4[d_i²−(d_i−δ/2)²]=4d_iδ−δ², entire segment lies in V_t, contradiction. Thus distances ≥sqrt(3Rδ), since d_i≥R≥δ. All centers inside same box side C√n. Disjoint disk packing of radius sqrt(3Rδ)/2 shows count ≤C(1+n/(Rδ)). This argument compares maxima across all death scales simultaneously and does not sum over separate birth bins. For nongeneric A, perturb arbitrarily little and match any original bars with life≥δ and death≥R to perturbed bars with life≥δ/2 and death≥R/2. Take relaxed constants and slightly enlarged box; same bound. Therefore uniformly

 # {bars death≥R, lifetime≥δ} ≤ C(1+n/(Rδ)), R≥δ.       (4)

Open/closed convention: V_t uses strict > because closed balls; selected t strictly between endpoints, so associated components genuine, geometric connection uses strict inequality, and equality is allowed in separation lower bound. No claims about ranks at critical thresholds needed.

For δ≤lifetime≤T and death≥R, total p-power divided by n ≤ C T^p (1/n+1/(Rδ)). Thus fix δ small, T large, send R large to remove high-death moderate-lifetime contribution, then δ↓0,T↑∞. Combining with small/large lifetime bounds proves deterministic asymptotic uniform integrability outside compact subsets of Δ for weight (e−b)^p. More formally take continuous cutoff χ supported in {lifetimes≥δ/2,death≤2R}, equal 1 when lifetimes≥δ,death≤R; add length cutoff if desired. Estimate omitted tails by above. Vague convergence therefore yields full weighted moment convergence. Limiting ν has finite c_p by applying these bounds also to uniform probability on unit square, whose mixture ν is exactly ν, and monotone cutoff; c_p>0 by homogeneous HST support theorem 1.9 (planar Čech realizes positive-length intervals, e.g. isolated acute triangle) or direct isolated triangle packing. Mixture change variables gives
 ∫(e−b)^p dΞ = ∫ f(x) f(x)^(-p/2) c_p dx = c_p∫ f^(1−p/2),
 since f=0 contributes zero and exponent positive. Compact support guarantees finite integral by Hölder.

Finally deterministic full moment bound uniformly for all n (integrate (3) from 0 up using small length part n and t≥1 tail) gives n^-1 Σ lifetimes^p ≤ C_p, so a.s. convergence implies convergence in every finite absolute moment. For pure singular law limit zero. H0 analogous N_n(t)≤C min(n,1+n/t^d) by net and #H0≤n, all birth zero so no endpoint escape; all p<d. These H0 statements recover classical Euclidean MST results, not new first claims.

## Scope

Full vague law for arbitrary compact μ in both ambient filtrations and all degrees, strong planar ambient Čech total-persistence theorem for all 0<p<2. Source Conj4.3 planar ambient entirely covered (H0 prior; H1 new scoped candidate), higher dimensions and Rips total persistence not established. No statement about arbitrary μ empirical barcode-count normalized law including diagonal, which prior internal Dec25 disproves in R4. Proof is prose, internally independently audited; external peer review pending.


[Full empirical lifetime CDF for arbitrary compact AC laws](Vietoris-Rips-H1-Empirical-Lifetime-CDF.md): weak finite-measure limit, universal bar count and continuous lifetime marginal, completing the degree-one Rips versions of Conjectures 6.1–6.2. Classical RNG and prior vague law credited. No claim for singular unweighted laws or higher Rips degrees.


[High-degree Vietoris–Rips counterexamples](Vietoris-Rips-High-Degree-Counterexamples.md): robust long-lived matching joins and induced-matchings give one compact AC law with divergent normalized total persistence in every h≥3, h<d, in d≥4, and additionally H2 for d≥9. This refutes the literal universal scaling conjecture for Rips itself, consistent with the positive H1 theorem. Goff's static Betti constructions fully credited; no bounded-density or remaining low-dimensional H2 claim.


[Actual finite multisphere geometry and cycle-rank proof in Lean](Actual-Multisphere-Rank-Lean/README.md): 40 scoped theorem declarations, including actual Euclidean block sites, weighted variance and Čech face predicate, oriented cycles over an arbitrary field, and quotient-image rank. Ordinary homology identification, stochastic law and packing/interleaving remain prose.
