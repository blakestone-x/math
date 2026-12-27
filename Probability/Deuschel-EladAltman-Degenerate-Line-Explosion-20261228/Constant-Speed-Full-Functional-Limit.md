# Complete constant-speed scaling law for fully degenerate random line environments: joint independent trap-clock representation

Candidate mathematical proof, 2026-12-28. No public edits. This resolves the constant-speed scaling question in Deuschel–Elad Altman §1.1 (under genuine regularly varying marginal tails, including proportional pure-power examples in their broader logarithmic-exponent source class), independently of their proposed singular variable-speed SDE. We do not assert a VSRW scaling limit. The exact phase of the VSRW lifetime is a separate prior-lane result; CSRW is conservative even if VSRW explodes.

## 1. Exact source, normalization and prior

Deuschel–Elad Altman, *Scaling Limits of Line Models in Degenerate Environment*, arXiv:2512.01483v2, https://arxiv.org/html/2512.01483v2, §1.1 lines183–206. Source defines constant-speed rates to each horizontal neighbor H(y)/(H(y)+V(x)), to each vertical neighbor V(x)/(H(y)+V(x)), thus total rate 2. Fully degenerate case α_H=α_1<1 and α_V=α_2<1: lines201–206 explicitly leave its scaling limit open, predict it under a still-unproved VSRW limit Eq1.4–1.5. We prove directly, both equal and unequal indices, and all genuine regular variation tails. Their introduction lines84–86 actually assumes c L^{-α(1+o(1))}, not exact proportional pure powers: our tail theorem covers its genuine RV subclass, not arbitrary non-RV logarithmic-exponent tails. Their semi-degenerate stable-law case source Thm4.11 is previous work, not re-solved as a new count. Remark4.2 explicitly distinguishes environment-rescaled quenched statement from annealed original fixed environment scaling. We maintain this distinction.

Source normalization caution: Eq1.1 prints A1=∫2H, A2=∫2V, then doubles them in preceding quadratic-variation prose and uses J=A1+A2 for time-change at lines190–193. To obtain exact generator rates total2, actual VSRW-to-CSRW clock is ∫(H+V) dt, as explicitly correctly used later Eq4.19. Also line201 states α_1<α_2 implies γ1<γ2, whereas their own formula line131 gives γ1>γ2; the scaling in line203 corresponds to the latter ordering. Line206 left side omits inverse superscript. Our theorem fixes actual rates, correct axes, and clock inverse notation rather than relying on those typographical inconsistencies.

The exact independent-coordinate slow-trap representation is prior within this program, from prior lane strict explosion proof `Deuschel-EladAltman-Degenerate-Line-Model-Full-Strict-Explosion-Threshold-Conjecture-Independent-Product-Trap-TimeChange-Reversible-Rate-Estimate-Review-20261228.md`. One-dimensional FIN trap diffusion, Stone's convergence of generalized diffusions (Illinois J Math7 (1963), 638–660), Fontes–Isopi–Newman Ann Probab30 (2002)579–604, local-time time change by speed measure, stable random measures and quantile regular variation all classical. Source itself uses FIN in Thm4.11; its Remark4.4 suggests extension to more general tails in the one-degenerate setting. We prove the distinct 2D CSRW functional limit by combining two independent generalized diffusions and **sum** of their inverse clocks; no new general one-dimensional FIN theorem or exact priority claim. Direct current exact source/title CSRW scaling searches located source and seminar; indexed WRS exact ID query no matching result surfaced; live blakestone-x/math exact ID returned zero at freeze gate. Priority provisional.

## 2. Model and main theorem: all genuine regular variation indices, all weight subsequences

Let H(y), V(x) be independent families iid along each axis, positive finite a.s. Assume for τ=H,V either finite mean or upper tail P(τ>u) regularly varying with index −α_τ, α_τ>0. A common positive lower bound is **not needed for CSRW**; source's original lower bound included, also positive stable laws without one. Let a_τ=min(α_τ,1) when tail index exists, or 1 for arbitrary finite mean. Put
 φ_τ(λ)=−log E exp(−λτ),     A_τ(s)>0 uniquely by √A_τ(s) φ_τ(√A_τ(s)/s)=1.
As proved in the mean companion under lower bound, and directly justified here without it, A_τ is continuous strictly increasing from0 to∞ and regularly varying at ∞ with index κ_τ=2a_τ/(1+a_τ) in (0,1]. For s→∞ set r_τ(s)=√A_τ(s). For CSRW time scale T→∞ choose deterministic s=s(T) solving
                    A_V(s)+A_H(s)=T,
and weights ρ_V(T)=A_V(s)/T, ρ_H(T)=1−ρ_V(T).

Define independent spatial measures M_V,M_H; if a<1, M is positive a-stable homogeneous random measure on R normalized by
 E exp(−∫f dM)=exp(−∫f(x)^a dx), f≥0 compact supported continuous;
 if a=1, M is deterministic Lebesgue measure. Independently take two Brownian motions B_U,B_W of variance2 per unit time, each started0. Their occupation local time density L_B normalized by ∫_0^t f(B(u))du=∫f(x)L_B(t,x)dx. Define, with axes assigned to their inverse-rate traps,
 D_U(u)=∫L_{B_U}(u,x) M_V(dx),       D_W(u)=∫L_{B_W}(u,x) M_H(dx),
 C_U=D_U^{-1}, C_W=D_W^{-1}.
Almost surely each D is continuous strictly increasing unbounded, and C its same true continuous increasing inverse. Let ρ∈[0,1] be any limit of ρ_V(T) along a deterministic sequence T→∞. Set
 G(u)=ρ C_U(u)+(1−ρ) C_W(u),      G^{-1} its continuous inverse.
Then the actual CSRW from origin satisfies annealed functional convergence along that sequence,
 ( Xhat_1(Tt)/r_V(s(T)), Xhat_2(Tt)/r_H(s(T)) )_{t≥0}
       ⇒ ( B_U(C_U(G^{-1}(t))), B_W(C_W(G^{-1}(t))) )_{t≥0}.          (A)
Convergence in D([0,∞),R²) J1; limit continuous, and under the coupling in proof locally uniform. This gives full sequence whenever ρ_V(T) has a limit. If κ_V>κ_H, ρ=1; if κ_V<κ_H, ρ=0; if equal, constants and slowly varying functions determine weights, and (A) gives all weight-subsequential limits without assuming weight convergence. No assertion of distinct laws for each weight or failure of convergence when weights oscillate.

For ρ=1, G=C_U, so limit simplifies to
              ( B_U(t), B_W(C_W(D_U(t))) ).
This proves the source's unequal-index CSRW limit directly, interpreting their assumed clock composition as explicit independent FIN clocks. ρ=0 symmetric. For ρ∈(0,1) both clocks enter total, giving equal-index coupled diffusion-time law, in particular full two-heavy equal-exponent regime. If both a=1 then D_U(u)=D_W(u)=u and limit is pair independent variance2 Brownian motions in respective scaling r_V,r_H.

**Quenched scope:** for any deterministic sequence T_n→∞ with convergent weights, there exists a coupling of entire environment pairs at those scales (each pair retaining exactly original joint iid-law marginals), such that almost surely over that coupled rescaled-environment sequence, the conditional CSRW path laws converge to the conditional law in (A) given M_V,M_H. Original unmodified fixed iid environment quenched full scaling is not asserted for heavy traps. For exact positive stable marginal laws, explicit common underlying stable-measure increment coupling works for all T (Section6), matching source's type of quenched formulation.

## 3. Exact constant-speed clock without VSRW existence assumption

Take two independent base continuous-time nearest-neighbor simple random walks S_U,S_W on Z, each jumping to each neighbor at rate1 (total2). For fixed positive finite trap sequences τ^U_x=V(x), τ^W_y=H(y), define
 A_i^base(u)=∫_0^u τ^i_{S_i(v)}dv, C_i^disc=(A_i^base)^{-1},
 Y_i(s)=S_i(C_i^disc(s)).
Each A_i^base continuous strictly increasing unbounded: base walk nonexplosive and recurrent, makes infinitely many visits to 0, holding time total there infinite a.s., τ_0>0. Hence Y_i conservative even without deterministic lower bound on τ, with each-neighbor rates1/τ_x by multiplying base holding times by τ_x. C_i^disc(s)=∫_0^s (τ^i_{Y_i(v)})^{-1}dv exactly (inverse derivative piecewise). Both Y_i independent for fixed env and annealed, because environments independent.

Define J(s)=C_U^disc(s)+C_W^disc(s). This continuous strictly increasing unbounded clock has genuine inverse. The process Y(J^{-1}(t)) has exactly source constant-speed generator: at y=(u,w), total Y rate 2/V(u)+2/H(w); multiplying its exponential holding time by J'=1/V(u)+1/H(w) gives total rate2. Horizontal + or − jump probability individually (1/V)/(2/V+2/H)=H/[2(H+V)], so each horizontal rate H/(H+V), likewise vertical V/(H+V). This directly constructs actual CSRW on all t≥0, no prior requirement original VSRW nonexplosive. In conservative VSRW branch this agrees with clock Eq4.19; otherwise CSRW still defined by bounded stated rates. Thus prove scaling only of Y and its two inverse clocks, then undo J.

## 4. Joint one-dimensional clock convergence from Brownian lattice traces

We include explicit elementary local-time coupling so no appeal to a weak path limit that neglects its clock. φ is continuous strictly increasing from0 to∞ since τ>0 a.s., finite a.s.; as λ↓0, regular variation φ of index a follows Karamata as in mean companion (finite mean dominated convergence; α<1 integrated tail; α=1 truncated tail expectation). If A unique as above, increasing in s and A→∞ as s→∞ because φ(√A/s)→0 for bounded A. Necessarily √A/s→0: otherwise some subsequence bounded below gives √A φ≥const·√A→∞ contradiction. Similarly A→0 when s↓0 because φ→∞ if A bounded below. Joint ratio of g(xA,ys)=√(xA)φ(√(xA)/(ys)) tends x^{(1+a)/2} y^-a, proving A regular variation index 2a/(1+a) by monotonic bracketing. Thus r→∞.

For each trap family define random rescaled speed measure on grid h=1/r:
                       M^{(s)}=Σ_{x∈Z}(r/s) τ_x δ_{x/r}.             (B)
Its law converges vaguely to M above. Indeed with λ=r/s and r φ(λ)=1, for f≥0 compact supported continuous,
 −log E exp(−∫ f dM^{(s)})=Σ_x φ(λ f(x/r))
                          =(1/r) Σ_x φ(λ f(x/r))/φ(λ).
Uniform convergence of regularly varying ratio on compact subsets of (0,∞), and Potter bound φ(λ z)/φ(λ)≤C z^{a−δ} for 0<z≤1 (δ∈(0,a)), justify replacing ratio by z^a uniformly on bounded z≥0. Riemann sums give ∫ f^a dx. Laplace functionals determine law and tightness of positive Radon measures under vague topology (e.g. for compact K choose f≥1 there: P(M_s(K)>M)≤(1−E exp(−η∫f dM_s))/(1−e^-ηM), choose η small then M large). a<1 limit explicit PPP of masses w>0 at intensity dx [a/Γ(1−a)]w^{-1-a}dw, locally finite total mass, positive mass on every nonempty open interval a.s.; a=1 deterministic dx. Two measure families independent, so joint convergence to independent pair.

For unscaled Brownian B variance2 with continuous occupation local time L(u,z), let
 D^{(s)}(u)=∫L(u,z) M^{(s)}(dz),
 K^{(s)}(u)=∫L(u,z) h Σ_{x∈Z}δ_{xh}(dz)
and E^{(s)} be right-continuous generalized inverse of D^{(s)} (inf{u:D^{(s)}(u)>t}). Then path pair
                 ( B(E^{(s)}(t)), K^{(s)}(E^{(s)}(t)) )
has exactly the same quenched law as
                 ( Y(st)/r, C^disc(st)/r² ).                        (C)

Verify exact discrete factors in Brownian trace. At grid site z, stop Brownian on first hit z±h. Its occupation local time at z until exit has Exp mean h/2. For completeness, memoryless follows by strong Markov at inverse local time at z before exit (Brownian then at z; event local-time accumulated crosses prescribed level), expected local time is h/2 by Tanaka for variance2 (semimartingale local time =2 occupation density; E|B_exit−z|=h). Reflection gives equiprobable exit signs independent of local time. Successive neighboring grid hits use strong Markov and independent future. Between these hits, D^{(s)} advances only during local time at present grid site, multiplying Exp mean h/2 by mass (r/s)τ_x, so holding mean τ_x/(2s) and next neighbor fair; exactly rates s/τ_x to each scaled neighbor. The inverse can skip Brownian excursions off grid during which D constant; excursions returning same site do not change traced path. At a jump clock value its right-continuous inverse selects arriving grid site (standard trace construction); no issue at endpoint because Brownian continuous and D continuous. D unbounded by repeated Brownian local time at any grid atom, likewise K. This proves first coordinate of (C).

For second coordinate, on the same trace sojourn at x/r, K advances h times the identical local-time increments that D advances (r/s)τ_x; thus ratio h/[(r/s)τ_x]=s/(r²τ_x). Consequently exactly
 K^{(s)}(E^{(s)}(t))=(s/r²)∫_0^t 1/τ_{r B(E^{(s)}(v))}dv
                    = C^disc(st)/r²
in coupled law, also at jump endpoints by continuity of these additive clocks. K and D both constant on skipped clock flats, so composition continuous. This supplies joint clock with path, not just marginal FIN convergence.

Couple M^{(s_n)}→M vaguely almost surely along a deterministic s_n→∞ by usual Skorokhod representation for locally finite Radon measures, both independent families jointly. Choose B independent of all measures. Then D^{(s_n)}→D=∫L M locally uniformly in u: for each compact Brownian-time interval [0,U], spatial local times supported in a common random compact, jointly continuous; set {L(u,·):u∈[0,U]} compact in uniform norm, and measures' masses on slightly enlarged compact uniformly bounded by vague convergence; finite-net approximation yields uniform integral convergence. Similarly K^{(s_n)}→u locally uniformly by ordinary Riemann sums and occupation identity.

Limit D continuous; for u<v, nonnegative continuous local-time increment has positive integral v−u, hence positive on some open interval; full support M gives D(v)>D(u). This holds simultaneously all u<v by rational pairs and continuity. D unbounded because Brownian recurrent local time tends∞ at every fixed x a.s.; for a=1 D=u; for stable M independent of B, condition on measure and choose any one atom from countable atoms (or integrate via Fubini), get unbounded. D(0)=0. Hence D has true continuous inverse, and locally uniform convergence of generalized inverses E^{(s_n)}→C=D^-1 follows by deterministic monotone bracketing (for any compact t interval choose larger U with D(U)>T, compare D(u±η), uniform strict increment on compact away from 0). This argument applies even though discrete D^{(s)} flat; inverse right-continuity not an issue. Then (C) converges locally uniformly jointly to (B(C(t)),C(t)), by continuity of B and K→identity; both coordinate families simultaneously with independent Brownian motions. In particular conditional path laws converge a.s. in coupled environments: for each deterministic pair of vaguely convergent measures with full-support limit such that Brownian clock unbounded almost surely, the above works for Brownian-almost every path. Fubini gives this conditional assertion under random coupling. Skorokhod representation preserves original one-scale environment laws (B masses uniquely recover positive grid τ for known r,s). No same-fixed-iid realization quenched convergence stated.

## 5. Sum clock functional limit

For time T, s=s(T), let
 G_T(u)=J(su)/T
      =ρ_V(T)[C_U^disc(su)/A_V(s)] +(1−ρ_V(T))[C_W^disc(su)/A_H(s)].
Joint convergence just proved gives G_T→G uniformly on compacts along coupled subsequence with weights converging. G continuous strictly increasing unbounded since both C_i are, including weights 0/1. Therefore G_T^-1→G^-1 locally uniformly, where G_T^-1(t)=J^-1(Tt)/s. By exact J representation,
 Xhat_1(Tt)/r_V(s)=Y_U(s G_T^-1(t))/r_V(s),
 similarly Y_W/r_H. Uniform convergence of each Y_i rescaled to continuous path and G_T^-1 yields (A) jointly. Conditional convergence as in §4 also preserved. Thus no unproved independence of original coordinates, or assumed VSRW singular-clock existence.

For pure asymptotic powers P(τ>u)∼c_τ u^{-α_τ}, α_τ<1, set d_τ=Γ(1−α_τ)c_τ. Then
 A_τ(s)∼d_τ^{-2/(1+α_τ)} s^{κ_τ}, κ_τ=2α_τ/(1+α_τ).
If α_H<α_V<1, A_V dominates, r_V(s)∼√T, r_H(s)∼K T^{κ_H/(2κ_V)}, with
 K = d_H^{-1/(1+α_H)} d_V^{κ_H/[κ_V(1+α_V)]}.
Source Eq203 exponent γ2/(2γ1), computed using its own γ formula in strict-conservative branch, equals κ_H/(2κ_V) (since 1+ε_i=(1+1/α_i)/2). Our result gives same exponents with corrected appropriate constant and explicit limit, no assumption strict-conservative. α_H>α_V reverse. Equal α<1 and pure powers, weights tend fixed ρ_V=d_V^{-2/(1+α)}/(d_V^{-2/(1+α)}+d_H^{-2/(1+α)}), both spatial scales ∼√(ρ_i T). For same index arbitrary slowly varying tails weights may vary; formula (A) exact subsequential. If α_V≥1 (a_V=1), α_H<1, then D_U identity, ρ=1, limit (B_U(t), B_W(C_W(t))) recovers semi-degenerate CSRW Brownian×FIN law with independence, including infinite-mean α_V=1 having possible logarithmic scale correction via A. For α≥1 finite means, A∼s/Eτ and both Brownian, thus r scales sqrt(T) with weights proportional 1/Eτ; rate2 normalization as source.

## 6. Exact stable rescaled-environment quenched coupling

For exact positive stable τ_i with Laplace exp(−d_i λ^{α_i}), α_i∈(0,1), A_i(s)=d_i^{-2/(1+α_i)}s^{κ_i} exactly, r_i=√A_i(s). On one common pair independent M_i stable normalized as §2, set at scale s
             τ_x^{(s)}=(s/r_i) M_i([x/r_i,(x+1)/r_i)).
This gives each grid family iid with exactly original τ law: Laplace exponent of cell mass multiplied by s/r_i is (1/r_i)(s/r_i)^{α_i} λ^{α_i}=d_i λ^{α_i}. Positive finite almost surely each cell, simultaneously all cells/scales since measure full support locally finite. The rescaled grid measure (B) is simply M_i with each cell mass pushed to its left endpoint, so converges vaguely to M_i almost surely as r_i→∞, by uniform continuity of test functions on compact support. Apply §4–5 pathwise to these rescaled environments for any T→∞; weights converge for exact stable marginals. This is source-style environment-rescaled a.s. quenched limit, not original unmodified environment fixed across scales. Brownian coupling works for all s deterministically once M fixed, with local-time continuous Brownian paths, no arbitrary subsequence issue. General RV result gives sequential Skorokhod rescaled coupling, not claiming one fixed-subordinator canonical quantile representation for every tail.

## 7. Scope and open companion

The original VSRW clock differs: physical time there is ∫(1/V(U_s))(1/H(W_s)) ds, product of reciprocal instantaneous rates, not sum. Our joint inverse-clock convergence does not imply convergence of that derivative product; no construction of source singular SDE Eq1.4–1.5 or VSRW scaling, no tightness assertion there. CSRW sum is exactly a sum of continuous integrated coordinates, avoiding that obstruction. This is the source's actual CSRW generator and fully-degenerate functional question, under genuine regularly varying tails; no claim for mere tail logarithmic exponent without regular variation. Prior-lane critical lifetime theorem is separately audited; no duplicate named count. Independent mathematical review requested.
