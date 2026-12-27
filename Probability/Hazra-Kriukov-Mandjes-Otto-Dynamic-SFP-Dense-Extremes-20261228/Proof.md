# Dense dynamic scale-free percolation in finite boxes: exact universal-vertex law, critical hub-fraction PPP and sublinear Fréchet phase

Candidate mathematical theorem 2026-12-28. No public edits, outside endorsement or first-priority claim. This is a distinct finite-box extreme-degree extension of the latest origin-degree fluctuation paper; spatial multi-root CLT is not claimed here.

## 1. Exact source and prior

Rajat Subhra Hazra, Nikolai Kriukov, Michel Mandjes, Moritz Otto, *Degree fluctuations in the dense regime of dynamic scale-free percolation*, arXiv:2612.41422v1 submitted Dec24 2026, https://arxiv.org/abs/2612.41422 and https://arxiv.org/pdf/2612.41422. Source §1 physical pp1–3, §2.1 and §2.2 physical pp4–7, Remark2.2: Model I whole lattice labels and all edges refreshed at rate-μ common Poisson epochs, and Model II all labels frozen, every distinct unordered edge independently refreshed at rate1 by new uniform, including renewals with no state changes. Stationary edge probability p(r,w,v). Example4.1 physical pp11–12 uses exactly P(W>w)=w^-τ, w≥1, and p=1−exp(−λwv/r^α). Source investigates degree of single origin restricted to growing radius, not finite-box maxima; their displayed Pareto CLT examples have strict dense exponents, τ>1 α<d or τ≤1 ατ<d. Our result treats induced finite-box graph, degrees within same box, not each origin's own translating ball and not full infinite degrees (infinite in dense regime). Distinct extension, not a claim source explicitly asks named max problem.

Critical prior: Chinmoy Bhattacharjee and Matthias Schulte, *Large degrees in scale-free inhomogeneous random graphs*, Ann Appl Probab32 (2022)696–720, DOI10.1214/21-AAP1693, arXiv:1910.01627, direct PDF https://arxiv.org/pdf/1910.01627. Their model I uses exactly same SFP lattice edge kernel, but Theorem2.3(a) physical pp9–10 requires d<min(α,αβ) (their β weight tail exponent), **locally finite**, and computes extreme degrees of vertices in observation window with full graph degree, Frechet and degree-point-process limit. Their weight-to-degree approximation and PPP extreme-value mechanism are prior. Also their Theorem3.7 ranks weights vs degrees in those homogeneous full-degree settings. Here dense finite-box truncation changes scales, yields nonlinear marked degree-fraction critical map and deterministic divergent universal-vertex count, and boundary-specific Frechet intensity above saturation; we do not claim prior sparse Frechet or generic PPP method new. Source initial SFP kernel Deijfen–van der Hofstad–Hooghiemstra and classical extreme PPP of iid Pareto marks credited. Current exact source-ID live repo search returned zero at freeze. Direct conventional searches dense SFP maximum degree universal vertices critical phase and indexed specialty source-ID/author queries surfaced above papers and adjacent work, no matching finite-box phase/universal count proof. Priority provisional, no exhaustive registry check or external acceptance claim.

## 2. Model and complete dense extreme phase

Let K=[0,1]^d, Λ_u= uK∩Z^d, N_u=|Λ_u|∼u^d. For lattice vertex x write z=x/u. Each label W_x iid Pareto tail P(W>w)=w^{-τ}, w≥1, τ>0. For distinct vertices x,y in Λ_u, given labels, edge probability
                 p_{xy}=1−exp(−λ W_x W_y/||x−y||^α), α,λ>0.
We use exactly source dynamics I or II restricted to the induced box. Let D_x(t) be degree inside Λ_u, U_u(t)=# vertices of degree N_u−1 (universal), and M_u(t)=max_x D_x(t). Fix time horizon T<∞. Let
 R(z)=max_{v∈K}||z−v||,    t_c(z)=d R(z)^α/λ,   z∈K.
R continuous, √d/2≤R(z)≤√d. Write `w_u=u^{d/τ}` for extreme label scale, and PPP Ξ on K×(0,∞) of intensity dz τ s^{-τ−1}ds. All formulas below use K volume1. These Ξ points are (location, scaled extreme label).

**A. Saturated regime ατ<d.** Put a_u=u^{d−ατ}(log u)^−τ→∞. Under either source dynamic model,
             sup_{0≤t≤T}| U_u(t)/a_u − C_U | →0 in probability,
 C_U=∫_K [t_c(z)]^{-τ}dz = (λ/d)^τ ∫_K R(z)^{−ατ}dz.                   (1)
Thus with probability→1 the maximum degree equals N_u−1 **throughout** [0,T], not just at a fixed time. Leading count depends on geometry via farthest corner distance. For ατ≥d (including sparse outside our other claims), with probability→1 no universal vertex exists at any t∈[0,T] in either model.

**B. Nonlinear critical hub phase ατ=d.** Define
 D(z,s)=∫_K E[1−e^{-λ sW/||z−y||^α}]dy,   s>0,
integrand at y=z defined1 (irrelevant single point). Joint point process of location, degree fraction at any fixed time converges on K×(0,1] (locally finite away0) to
               Σ_{(z,s)∈Ξ} δ_{(z,D(z,s))}.                             (2)
D continuous in z,s>0, strictly increasing in s from0 to1 for each z, uniform endpoints over z. For 0<t<1 let s_t(z) uniquely solve D(z,s_t(z))=t. Maximum degree fraction therefore converges to M_*, with
              P(M_*≤t)=exp[-∫_K s_t(z)^{-τ} dz],   0<t<1.               (3)
M_*∈(0,1) a.s., continuous law, and all top k ranked degree fractions and their locations jointly converge to sorted images of Ξ (no ties a.s. in degree fraction). This is nonlinear geometry-dependent, not Frechet.

**C. Above saturation but still dense, ατ>d and α≤d, equivalently τ>1 in this subcase.**
If α<d put B_u=u^{d−α+d/τ}→∞ and
 C(z)=λ E W∫_K ||z−y||^{-α}dy .
If α=d put B_u=u^{d/τ} log u and
 C(z)=λ E W ν_d(1−1/τ), where ν_d=area unit sphere, E W=τ/(τ−1).
Then degree/location point process on K×(0,∞) scaled by B_u converges to
               Σ_{(z,s)∈Ξ} δ_{(z,C(z)s)}.                              (4)
Thus M_u/B_u→Frechet with
               P(M_*≤t)=exp[-t^{-τ}∫_K C(z)^τ dz], t>0.                 (5)
All top k ranked degrees and locations jointly converge; B_u=o(N_u). For arbitrary ατ>d even if locally finite outside dense source regime, we also prove M_u/N_u→0 uniformly finite time, but no sublinear extreme scale asserted in those sparse cases (full-degree previous theorem distinct).

**Dynamic strengthening B/C.** In Model II conditional labels frozen, the normalized degree vector uniformly in box vertices and times is close in probability to its conditional-on-own-label deterministic means in scale N_u or B_u respectively (precise bound below). Consequently all fixed top k ranked normalized degree-value paths converge jointly in D([0,T],R^k) to constant processes with values (2)/(4). Their top k vertex locations can likewise be taken constant with probability→1 throughout [0,T], since limiting gaps positive. In Model I, the whole-graph successive normalized marked PPP images are iid and independent common Poisson clock, so top k paths converge in D(J1) to piecewise constant process with fresh independent marks (2)/(4) at actual rate μ epochs. This does not model changing geometry or edge-specific rates. No path claim for full infinite graph or growing observation horizon.

## 3. Uniform dynamic concentration mechanism, actual renewal law

Define g(a)=E_W(1−e^{-aW}), f_u(x,w)=Σ_{y∈Λ_u\{x}} g(λ w /||x−y||^α). Conditional on root W_x=w (not all labels), at a fixed time the edge indicators incident to x are independent Bernoulli with these marginal success probabilities, because distinct neighbor weights W_y independent and edge randomness conditionally independent; only common label is conditioned. Thus f_u exact own-label conditional degree mean. For Model II condition additionally on entire independent edge-refresh schedules in finite box through T. At any deterministic time or at any one of root's incident refresh times, each incident edge state uses its independent uniform draw at latest epoch (including t=0 draw), even after a refresh of a selected edge. Thus conditional on schedules and root label, same independent Bernoulli distribution at that time. No conditioning on previous edge states that would bias this assertion. The degree of root can change only at its own incident refresh times (some renewals leave state unchanged).

Consequently for ANY deterministic bad set of degree values depending on w, if the single-time conditional probability at root ≤p_u(w), then
 P(root ever bad on [0,T] | W_x=w) ≤ (1+(N_u−1)T) p_u(w).             (6)
Indeed conditional on schedules, union over initial sample plus all incident renewal epochs, each bound p_u; schedule independent root labels, expected count (N_u−1)T. Conditional root label law and fresh uniforms still independent when conditioning schedules. This polynomial union is acceptable for exponential rare errors. Across all roots union adds factor N_u. For Model I one fixed-time graph repeated at finite number 1+Poi(μT) independent epochs, analog bound; or use finite epoch convergence.

For a sum Bernoulli with mean m, standard Bernstein:
 P(|D−m|>ε q)≤2 exp[−ε²q²/(2(m+εq/3))].
In critical phase q=N_u, m≤N_u, use (6) and N_u union → probability0 of any root/time deviation >ε N_u. For above-saturation dense phase q=B_u, will show m≤C_M B_u whenever W_x≤M w_u, uniformly x. Then same Bernstein gives ≤2e^{-c(ε,M) B_u}, and B_u grows polynomial (possibly log), enough for N_u² union. Event any W_x>M w_u has probability ≤N_u (M w_u)^−τ≈M^-τ. Let M→∞ after u→∞. Thus
 sup_{x,t≤T}|D_x(t)−f_u(x,W_x)|/q →0 in probability                   (7)
in Model II for B/C (also static marginal). Model I use separate epoch labels in f. This is not falsely treating root labels as independent across time in Model II or conditioning on all other labels and still centering by integrated mean.

## 4. Universal threshold and sharp count

At any location z=x/u, all distances ≤u R(z), W_y≥1. For w≥(1+ε)t_c(z)u^α log u, expected number of missing incident edges at initial time, conditional on root label, ≤N_u e^{-λ w/(u^α R(z)^α)}≤C u^{-dε}. In Model II need no missing at ANY time. Count initial missing plus each incident renewal whose freshly sampled state is missing. Expected sum ≤(1+T) times same missing expectation by rate1 schedules and independent resampling; this uses actual birth of a missing state, not multiplying by all edges' renewal count. Hence
 P(high-weight root fails to remain universal throughout [0,T] | w) ≤C_T u^{-dε}.   (8)
This holds uniformly all high w and locations. 

For w≤(1−ε)t_c(z)u^α log u, choose small fixed δ>0 such that
                 (1−ε)(1+δ)/(1−δ)^α ≤1−ε/2.
There are at least c_δ u^d lattice neighbors y with ||y−x||≥(1−δ)uR(z), uniformly z∈K. Indeed choose a farthest corner q of cube, restrict y/u in fixed small cube of side δ/(4√d) near q inside K; distance from q≤δ/4≤δ R(z), volume positive, lattice count uniform over finitely many corners (root x cannot be in this separated region). Neighbor weight has P(1≤W≤1+δ)=1−(1+δ)^−τ>0. Therefore for each such y integrated missing probability conditional root label at least
 c_δ exp[−λ w(1+δ)/((1−δ)^α u^α R(z)^α)] ≥ c_δ u^{-d(1−ε/2)}.
Sum missing probability ≥c_δ u^{dε/2}; independent neighbor Bernoulli indicators given root imply universal probability ≤exp(−c u^{dε/2}). By (6) and all roots union, probability any low-weight root ever universal tends0. For Model I common Poisson epoch factor likewise. This establishes two-sided dynamic sandwich, not merely pointwise probability.

Let B_pm(u) count labels in Λ_u above (1±ε)t_c(x/u)u^α log u. For all large u thresholds≥1. Labels independent, expectations exactly
 E B_pm = u^{-ατ}(log u)^−τ(1±ε)^−τ Σ_{x∈Λ_u} t_c(x/u)^−τ
       ∼ a_u (1±ε)^−τ C_U
by continuous Riemann sum. Variance ≤expectation. If ατ<d, a_u→∞ so each B_pm/a_u→(1±ε)^−τ C_U in probability. Model II number of high roots failing universality any time has expectation ≤C_T u^{-dε} E B_+ by (8), hence o_P(a_u). Low roots ever universal absent w.h.p. Thus uniformly in t,
           B_+−o_P(a_u) ≤ U_u(t) ≤ B_−
on good events. Let ε↓0 proves (1). For Model I apply same static estimates on finite number of epochs; Poisson count independent, bound via expected count or truncate at finite high-prob epoch number. Consequence max=N_u−1 at all times with probability→1. For ατ≥d, a_u→0 (incl (log u)^−τ at equality); probability any B_− label→0 by expectation. All roots low then none universal ever w.h.p. All dynamic statements exact finite T, no extrapolation growing time or alternative rates.

## 5. Critical fraction map and extreme label PPP

At ατ=d, w_u=u^α. For root label w=w_u s, f_u(x,w)/N_u is Riemann sum of g(λs/||z-y||^α), with value1 at diagonal; omit self term changes 1/N_u. On s∈[ε,M], integrand continuous on compact K×K×[ε,M] including diagonal, since W≥1 and g(a)≥1−e^-a→1. Uniform Riemann convergence:
 sup_{x∈Λ_u, ε≤s≤M} | f_u(x,w_u s)/N_u−D(x/u,s)|→0.               (9)
Small labels uniformly small mean fraction: split |x−y|≤δu, at most Cδ^d N_u+o(N_u) sites; outside g≤g(λ ε/δ^α) for s≤ε. First ε↓0 then δ↓0 proves sup mean fraction→0. Likewise sup_z D(z,s)→0 as s↓0. At large s g≥1−e^{−λs/(√d)^α} uniform so D→1; for fixed finite s, D(z,s)<1 uniformly compact via continuity and positive missing from all nonzero distances. Strictly increasing s because W>0 and distances positive except single point. Thus inverse s_t(z) finite positive continuous by monotonic bracketing, uniformly bounded away0/∞ over K for each t∈(0,1). As t↓0, s_t→0 uniformly by positive lower bound D(z,s) for s>0; as t↑1, s_t→∞ uniformly by fixed-s uniform <1.

Pareto extreme label marked point process Ξ_u=Σ δ_(x/u,W_x/w_u) converges vaguely on K×(0,∞] away s=0 to Ξ specified. For compact continuous nonnegative test in s bounded away0 and ∞, independence product Laplace; exact Pareto implies
 E[1−e^{-f(x/u,W/w_u)}]=u^{-d}∫ [1−e^{-f(x/u,s)}] τ s^{-τ−1}ds
for support s≥ε and large u. Uniform O(u^-d) per site, log product and Riemann sum converge to standard PPP Laplace. Tail max label >M w_u prob≤C M^-τ and limiting same, so no issue compact upper truncation. With N_u~u^d unit volume, correct intensity no extra factor.

Now map Ξ_u through (z,s)→(z,D(z,s)) on ε≤s≤M, use (9), (7) and continuous mapping. Number high labels tight, small labels s≤ε all mean fractions small and actual degree deviations uniformly oP(N), large labels >M absent with probability tending1 as M→∞. Thus (2) for degree marks vague away0. If desired retain scaled label as extra mark (same pushforward). Top k continuous sorting in limit for PPP finite above any positive cutoff, no ties because for each fixed z map s↦D(z,s) strictly increasing, intensity continuous in s, and infinitely many small marks accumulate at0 (for any desired k choose lower cutoff sufficiently small). Upper bound ≤1; limit maximum <1 a.s. by tail M finite and D(z,M)<1 uniform. PPP mapping maximum event D(z,s)>t iff s>s_t(z), intensity ∫ s_t^-τ dz; yields (3), continuous t by compact inverse continuity. Maximum positive a.s. (infinitely many points; inverse s_t→0 ⇒ intensity→∞ as t↓0). All top k locations similarly no ties.

## 6. Above saturation, dense linear-mean degree map and Fréchet

Now ατ>d, α≤d. Necessarily τ>1 so E W=τ/(τ−1)<∞. Hence g(a)≤a E W for all a≥0 and g(a)/a→E W as a↓0.

### (a) α<d

Let b_u=w_u u^{d-α}=B_u, (epsilon_u=w_u/u^alpha→0). For s∈[ε,M],
 f_u(x,w_us)/B_u
 =u^{-d}Σ_{y≠x} g(λs ε_u /||z-y/u||^α)/ε_u.
Away from ||z−y/u||≤δ, small-argument ratio uniform and Riemann sum gives λs E W integral of ||z-v||^-α on truncated region, uniformly z (one can use continuous cutoff instead of sharp moving boundary). Near region contribution bounded by
 λ M E W u^{α-d} Σ_{0<||y−x||≤δu} ||y−x||^-α
 ≤C M δ^{d−α} + o(1),
uniform z, by lattice shell estimate for α<d (group shells of integer radii or dyadic). Corresponding integral tail similarly. Thus
 sup_{x, ε≤s≤M} | f_u(x,w_u s)/B_u −C(z)s |→0,
with C(z) continuous positive via integrable translated singularity and compact cutoff, bounded away0/∞. Also for all s∈[0,M], f≤C' s B_u by total radial lattice sum. This handles uniform dynamic concentration (7) and exclusion small labels.

### (b) α=d

Let B_u=w_u log u, w_u=u^{d/τ}, l_u=u^{1/τ}; saturation radius order l_u. For root positions distance at least fixed δ>0 from boundary of K, and s∈[ε,M], choose large fixed L such that for r≥L l_u, λ w_u s/r^d≤λ M/L^d small, hence g(a)/(a E W) uniformly close to1. Nearby r<L l_u contributes ≤C L^d w_u=o(B_u) for fixed L. For outside, full shell up to δu available for such interior positions, all neighbors within √d u. Lattice annular sum
 Σ_{L l_u≤||j||≤c u} ||j||^{-d}
       = ν_d[(1−1/τ)log u+O(1)]  for c=δ or √d.
This follows count lattice ball v_d R^d+O(R^{d−1}+1) by unit cube cover, partial summation of r^-d, outer-inner error bounded. Sandwich f after linear g ratio between these annulus sums times λs w_u EW; then u→∞ and L large gives
 sup_{x/u distance≥δ, ε≤s≤M} |f_u(x,w_us)/B_u − λ E W ν_d(1−1/τ)s|→0.
Root positions near box boundary may have different shell fraction; we do not pretend uniform expansion there. However expected number of labels ≥ε w_u in boundary strip of depth δ is ≤ Cδ ε^-τ+o(1) by iid tail and lattice count (finite strip), so letting δ↓0 excludes all high labels there with high probability. Uniform upper f_u(x,w_us)≤C s B_u all x by g≤EW·a and total lattice sum ||j||^-d≤C log u, small labels negligible and concentration (7) valid. Limiting PPP locations are a.s. interior.

Combine either above regime with same marked Ξ_u, convergence on bounded [ε,M] extreme weights (and interior strip when α=d), dynamic (7), small-label bound, large-label tail and boundary-strip exclusion. Gives (4) with C(z) formula, top ranks/locations unique since s continuous and C(z)>0. Maximum C(z)s>t intensity t^-τ∫ C(z)^τ dz, giving (5). B_u=o(N_u) since α>d/τ strictly (α<d case exponent d−α+d/τ<d; α=d,τ>1 gives d/τ<d). No claim max rankings exactly by weights in finite box, because C(z) geometry can rearrange ranks; formula keeps locations.

For arbitrary ατ>d even outside dense above-conditions, same root-own-label mean bound on fraction: with all weights≤M w_u (failure O(M^-τ)), split within δu (fraction O(δ^d)) and outside g≤g(λ M w_u/(δu)^α)→0, since w_u/u^α→0. Uniform mean fraction→0 by δ↓0. Hoeffding at scaleN via (6) gives uniform degree fraction→0 in Model II and finite epochs Model I, then M→∞. No locally finite extreme scale here.

## 7. Dynamic ranked paths and scope

In Model II (7) yields uniform over t and x error from same label-determined mean as t=0. Sorting of N real numbers is 1-Lipschitz in sup norm for each rank, hence normalized top k degree-value path uniformly close to its initial vector in probability. Static limit (2)/(4) then gives constant path law in D(J1). Since static approximations to *label-determined* degree marks converge to PPP with no ties and positive finite gaps between ranks k and k+1 (and within top k), for any tolerance choose gap≥δ with high prob as δ↓0; uniform errors≤δ/3 guarantee all top k identities same throughout T (ties improbable, can choose deterministic tie-breaking if needed) and equal to ranking by those deterministic means. Locations therefore constant with probability→1; marks joint convergence. This argument uses common incident edge renewal count, not informal continuity across many jumps.

Model I graph epoch states iid exact; each has static top-k convergence and iid root positions/marks from Ξ. Poisson clock independent, finite epochs a.s. on [0,T]; for fixed bound on number epochs, finite iid vectors converge jointly, coupled with same clock gives uniform convergence of step paths when underlying marks converge (or J1 continuous map at distinct epoch times). Bound count tail then remove restriction. Universal count uniform (1) already proved. Thus both dynamic source mechanisms distinguished at extreme level: fresh iid marks vs static frozen environment extremes, despite nontrivial local degree-process OU fluctuations at lower scales.

This theorem gives a full macroscopic finite-box degree saturation phase diagram and all dense non-universal extreme scales. It does not claim CLT around the top-degree marks (their fluctuations smaller), exact finite-n universal count distribution, full spatial root degree-field FCLT, or sparse full-degree maximum theorem. Source single-origin CLT credited. Independent reviews requested.
