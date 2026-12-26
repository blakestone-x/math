# Greedy integrability suffices at small marks for all Verges continuous greedy path and animal large-deviation laws

Internally independently audited mathematical proof, 2026-12-26 UTC. Three independent cold audits passed on exact frozen 16,703-byte source SHA cfebc59ab326b273afe2a30fee34e8ce7e67f9f6fd5d299342b04de45de9b514; priority unresolved and no external peer review.

## Source and scope

Julien Verges, *Concentration inequalities and large deviations for continuous greedy animals and paths*, arXiv:2503.01484v1 (3 March 2025), https://arxiv.org/pdf/2503.01484. In §1.5, printed p7, equations (1.33)–(1.34), source explicitly asks whether its small-mark assumption (1.34), finite expected total mass of marks ≤1 in a unit cube, is optimal. Its Theorem 1.6 and Corollary 1.7 (printed pp3–4) establish full upper-tail rate and LDP under both small-mark first moment and large-mark exponential moment. Here the small-mark first moment can be replaced entirely by the already-standard weaker Greedy condition.

Conventional prior screening (2026-12-26): exact source arXiv primary text checked, indexed searches for title / author + small marks / moment assumption / (1.34) / infinite expected small mass with large deviations found Verges's source and his earlier LLN papers, no matching correction. GitHub exact 2503.01484 zero matches, author query hits unrelated generic references. No WRS/Hexagon direct search performed due unavailable authorization; no novelty or publication claim.

## Definitions and theorem

Let d≥2, nonzero locally finite measure ν on (0,∞), and marked PPP N on R^d×(0,∞) with intensity Leb_d⊗ν. Mass of finite vertex set is sum of its marks (zero at unmarked vertices), a.s. at most one mark per spatial position. Use exactly source Definitions1.1–1.3: path finite vertex sequence, Euclidean total segment length at most ℓ, starting at 0 or from 0 to ℓβe1; its mass is sum on distinct vertices; P(ℓ), P(0↔ℓβe1,ℓ) are suprema of mass. A(ℓ) and two-anchor A are suprema on finite connected embedded vertex-edge graphs whose sum of edge lengths is ≤ℓ and contain anchor(s). More generally A^q (q∈[0,∞]) takes nonempty connected graph V,E with budget |E|_length+d(0,V)≤ℓ (or +d(ℓβe1,V) for two anchors) and mass objective m(V)−q·#unmarked vertices; empty allowed objective zero. For q=∞, only completely marked graphs allowed. A^0=A by adding anchor vertices and shortest connecting edges; P≤A^q≤A, and A(ℓ)≤P(2ℓ) by traversing a spanning tree from 0 and shortcutting repeated nonessential vertices.

Assume

(G) ∫_0^1 ν([t,∞))^(1/d) dt <∞,
(E) ∫_1^∞ e^(λt) ν(dt)<∞ for some λ>0.

Since (E) also implies ∫_1^∞ ν([t,∞))^(1/d) dt<∞ (exponential tail), these imply the source's full (Greedy) condition. Let G denote any P or A^q with q∈[0,∞], and g_G(β) its finite deterministic LLN limit from source Theorem1.4 (it credits earlier LLN work); both one anchor at β=0 and two anchors β∈[0,1] as in source.

**Theorem.** Under (G),(E), all of source Theorem1.6 (i)–(iv) and Corollary1.7 hold: for β∈[0,1), ζ>0, the limit

J_G(β,ζ) = lim_{ℓ→∞} −ℓ^−1 log P(G(0↔ℓβe1,ℓ)≥ζℓ)

exists, finite, continuous, convex and coordinatewise nondecreasing, vanishes exactly for ζ≤g_G(β), is strictly increasing in ζ from g_G(β) onward and diverges as ζ→∞. The one-anchor rate is J_G(0,ζ). Both normalized variables satisfy the LDP at speed ℓ with rate J*_G(β,z)=∞ for 0≤z<g_G(β) and J_G(β,z) for z≥g_G(β). As usual extend J_G(β,0)=0. The lower-tail statement already source Thm1.5 under Greedy and is not claimed new.

This strictly relaxes source (1.34). For example ν(dt)=1_{(0,1)} t^(-1-α) dt for any 1≤α<d obeys (G),(E), while ∫_0^1 tν(dt)=∞ and total mass in each positive-volume cube is a.s. infinite. Thus the source's question of optimality of (1.34) has a negative answer, with a general replacement, not only example.

Proof follows.

## 1. Quantitative uniform small-mark approximation

First let X_λ(L) be maximum number of points visitable by a path starting at 0, length≤L, through a homogeneous PPP of intensity λ∈(0,∞). If it is ≥m (integer m≥1), there is an ordered m-tuple of distinct PPP points reachable with length≤L: discard other vertices and truncate by triangle inequality. By the Poisson factorial moment formula, exponential Markov in total length and successive changes of variables for increments, expected number such ordered tuples is at most

e^(sL) λ^m ∫_(R^d)^m exp(−s Σ_{i=1}^m |x_i−x_{i−1}|) dx_1...dx_m
= e^(sL) [λ C_d s^(−d)]^m,

where x_0=0 and C_d=∫_{R^d}e^(-|y|)dy∈(0,∞). Choose s=(e² C_d λ)^(1/d). Then

P(X_λ(L)≥m) ≤ exp(s L−2m), hence ≤exp(−m) whenever m≥s L.   (1)

For an arbitrary animal of total edge length≤ℓ containing 0, spanning-tree DFS visits all vertices with total length≤2ℓ. Therefore same bound applies to maximum count of λ-process marks on animals, using L=2ℓ. Any two-anchor path/animal is included among objects containing 0 with same budget; any A^q graph can be joined to 0 or both anchors with same budget when ignoring costs. Count estimates for unconstrained A suffice for all.

Let dyadic bins I_k=(2^(−k−1),2^(−k)] for k=0,1,... and λ_k=ν(I_k)<∞ by local finiteness. Zero intensity bins contribute zero. Let X_k be the count functional X_{λ_k}(2ℓ) using only those marks. All random variables are measurable (finite point configurations at each cutoff, or increasing sup limits for A^0). Every animal containing 0 with budget ℓ collects at most Σ_{k≥K}2^(-k) X_k mass from marks ≤2^(-K), because depth-first traversal gives a count bound separately for each bin. The sum is finite a.s. for fixed ℓ, as also shown below. Define B_K(ℓ) as the unconstrained one-anchor A(ℓ) applied to the marks ≤2^(-K) (zero elsewhere). Thus

B_K(ℓ) ≤ Σ_{k≥K} 2^(-k) X_k.  (2)

The Greedy condition gives summability:
for t∈[2^(-k-2),2^(-k-1)], ν([t,∞))≥λ_k, hence
Σ_{k≥0} 2^(-k) λ_k^(1/d) ≤4∫_0^1ν([t,∞))^(1/d)dt<∞.  (3)

Fix any ε>0, H>0 and set a_k=2(e² C_d λ_k)^(1/d)+H+k+1. Then Σ_{k≥K}2^(-k)a_k→0 as K→∞ by (3). Choose K large enough that this sum is <ε. For any ℓ>0, if every X_k<a_kℓ then (2) gives B_K(ℓ)≤εℓ. By (1) with m=ceil(a_kℓ), L=2ℓ, m≥sL, and using X_k integer,

P(B_K(ℓ)>εℓ) ≤ Σ_{k≥K} exp(−a_kℓ)
 ≤ exp(−(H+K+1)ℓ)/(1−exp(−ℓ)).                   (4)

For fixed ℓ>0, the sum of these probabilities over k finite, Borel–Cantelli gives X_k<a_kℓ eventually a.s.; then (2),(3) show finite random sum, and tail tends to zero. More generally (4) proves exponentially good approximation of small marks at arbitrarily fast rate, indeed

lim_{K→∞} liminf_{ℓ→∞} −(1/ℓ)log P(B_K(ℓ)>εℓ)=∞.  (5)

No assumption on ∫_0^1 t ν(dt) enters. Independence between bins unnecessary for union bound. This is the distinctive replacement for source Lemma5.4's unit-cube total-mass argument, impossible in infinite-small-mass cases.

## 2. Pass to complete upper-tail rate for P and A^0

For t_K=2^(-K), define ν^K=ν restricted to (t_K,∞), marks through thinning of same PPP. For all sufficiently large K this is nonzero and finite by assumption. It satisfies source (Moment), since small marks now bounded away from zero and large exponential moment retained. Apply source Theorem1.6 to each ν^K for G=P or A^0. Write J_K(β,ζ), g_K(β) for its rate and LLN constant, and same J_K(0,ζ) for unanchored rate in source sense (one anchor at origin).

At any fixed anchor(s) and budget, path/animal admissibility is unchanged by thinning (vertices may be arbitrary, mass only changes). Hence pathwise

G_K≤G≤G_K+B_K(ℓ).  (6)

To see second inequality, take any admissible graph/path, split its collected mass into retained and removed; the removed mass is bounded by unconstrained A(ℓ) containing 0 (for paths use graph with same edges, no larger length and connected). Supremize. No maximizer is required.

As K increases, G_K increases, so J_K is pointwise nonincreasing for each β,ζ. Define J(β,ζ)=lim_K J_K(β,ζ), finite nonnegative since bounded by any one nontrivial truncation's finite rates. It remains jointly convex and coordinatewise nondecreasing by taking pointwise limits in their inequalities. Hence it is continuous on (0,1)×(0,∞). At β=0 it is continuous jointly too: for ζ in a compact small neighborhood of ζ0>0 and β∈[0,b] with b<1, convexity in β yields
0≤J(β,ζ)−J(0,ζ)≤(β/b)(J(b,ζ)−J(0,ζ))≤(β/b)J(b,ζ0+δ);
this tends uniformly to zero and J(0,·) is finite convex on (0,∞), hence continuous there.

For fixed β∈[0,1), ζ>0, lower bound G≥G_K gives
limsup_{ℓ→∞}−ℓ^−1 log P(G≥ζℓ)≤J_K(β,ζ),
hence ≤J(β,ζ).

Conversely fix 0<ε<ζ and H>0. Choose large K with approximation (4) (if desired use ε/2 rather than ε to ensure strict inequality). From (6),
P(G≥ζℓ)≤P(G_K≥(ζ−ε)ℓ)+P(B_K>εℓ).
Taking limiting lower exponent, sum of two nonnegative probabilities gives ≥min(J_K(β,ζ−ε),H)≥min(J(β,ζ−ε),H).
First send H→∞, then ε↓0; continuity proves lower exponent≥J(β,ζ). Exactly same argument for one anchor. Thus all asserted rates exist and are J.

To verify positivity threshold and divergence, use (6) directly with a chosen finite cutoff (not limiting). From source LLN and monotonicity g_K(β)≤g(β). At ζ>g(β) choose ε>0 with ζ−ε>g(β); choose K to make (4) positive exponent, say H=1. Then J(β,ζ)≥min(J_K(β,ζ−ε),1)>0 by source Theorem1.6(iii) for ν^K. At ζ<g(β), LLN gives probability→1, so J=0; at ζ=g(β)>0 continuity gives zero. If g(β)=0 the statement on domain ζ>0 already implies positivity; define J(β,0)=0, and continuity at zero follows by convexity/nonnegativity and J_K as upper bound (source J_K(β,ζ) vanishes below its positive LLN point if β<1; alternatively use source continuity extension). For divergence, fix arbitrary H, ε=1 and choose cutoff K large enough (4); as ζ→∞, J_K(β,ζ−1)→∞, so J(β,ζ)≥H eventually. Since H arbitrary J→∞. Strict increase on [g,∞) follows finite convexity and J(g)=0<J(v) for any v>g: if g<u<v, convexity gives J(u)≤(u−g)/(v−g) J(v)<J(v). At u=g obvious.

For completeness g(β)>0 for every β<1. Pick retained bin with positive finite intensity and mass lower bounded by t>0; select points inside disjoint small fixed balls centered on the segment from 0 to βℓe1, spaced far enough to avoid overlap; with β>0, number balls ∼ℓ, and detours at most 2 radius per selected point, choose radius small enough relative spacing and slack (1−β)ℓ. Independent occupation yields positive linear number of visits a.s. (or in probability, enough by LLN). For β=0 two-anchor cycle, go along segment of length ℓ/4 and return with similar small detours, or use such a cycle for one anchor. Path included in A^0 implies positivity for A^0. For A^q source equivalence below or original finite case applies. This also makes rate extension at ζ=0 automatic.

## 3. Remaining all penalty models A^q, including infinity

If ν finite then ∫_0^1tν(dt)≤ν((0,1])<∞, so source theorem already applies without change to every q; nothing further needed. Assume ν infinite. Then the spatial marked support N* is dense a.s.: for every rational ball U of positive volume, intensity Leb(U)ν((0,∞))=∞ so N(U×(0,∞))=∞ a.s.; countable intersection over balls. Use this event below.

For any fixed anchors, let A^q(L;a,b) and A^0(L;a,b) have source budgets including distances from anchors. If 0<L'<L and L'≥|a−b|, then

A^0(L';a,b) ≤ A^q(L;a,b) ≤ A^0(L;a,b).              (7)

Similarly for one anchor. Upper bound immediate. For lower bound, take arbitrary admissible finite A^0 graph at budget L', retain its already marked vertices and edges, and replace each unmarked vertex by a nearby distinct marked point different from all other chosen vertices. Such choices possible by dense support with infinitely many points in every ball. Its edge-length sum and distances to anchors vary continuously in the finitely many vertex coordinates; choose perturbation small enough total budget≤L. Original positive mass retained, unmarked vertices now positive, all vertices marked so no q penalty, even q=∞. Empty graph case trivial. Take sup. The source uses A^* budget as written here, hence anchors themselves need not be marked; no hidden penalty at anchors.

For fixed β<1 choose η>0 small with β/(1−η)<1. Apply (7) with L=ℓ, L'=(1−η)ℓ and same endpoints a=0,b=βℓe1. Therefore
J_A^0(β,ζ) ≤ liminf_{ℓ→∞} −ℓ^−1 log P(A^q≥ζℓ)
≤ limsup_{ℓ→∞} ... ≤ (1−η) J_A^0(β/(1−η),ζ/(1−η)).
As η↓0, continuity already established gives equality. One-anchor proof identical with β=0. In particular A^q shares full rate J_A^0, independent of q when ν infinite. Their LLN constants also coincide: from (7),
(1−η)g_A^0(β/(1−η))≤g_A^q(β)≤g_A^0(β)
by convergence in probability and rescaling of deterministic budget. Source Theorem1.4 gives continuity of g_A^0 on [0,1]; let η↓0. Thus all rate properties, including positivity and strict increase starting at correct same LLN constant, transfer. This avoids erroneous direct comparison of penalized truncated processes, where deletion of tiny marks creates huge added penalties at their formerly marked vertices.

## 4. Full LDP

The source Theorem1.5 already applies under full Greedy, giving superexponential-at-speed-ℓ lower tails for normalized X_ℓ=G/ℓ below g, both anchors (β>0) and one anchor. For β=0 two-anchor is closed path/animal variant; source Thm1.5 as printed states β∈(0,1) plus one anchor, not explicitly two anchor β=0. The needed β=0 two-anchor lower-tail statement follows directly for any small b>0: any two-anchor graph/path with endpoints 0,b·(1−b)ℓe1 and length budget (1−b)ℓ can be converted into one from 0 back to 0 by adding a return segment of length b(1−b)ℓ< bℓ. For paths concatenate the final return; for A^q use A^* budget and distance triangle inequality (the distance from 0 to V is ≤distance from endpoint to V+endpoint displacement), so same graph works. Hence G(0↔0,ℓ) ≥ G(0↔b(1−b)ℓe1,(1−b)ℓ). For z<g(0), choose small b with z/(1−b)<g(b) by continuity. Apply source lower-tail theorem for b>0 at length (1−b)ℓ. Thus lower tails of all models below g are superexponential at speed ℓ, as d≥2.

Upper-tail exponent J is continuous strictly increasing for z≥g and diverges; LLN gives concentration near g. These imply full LDP on [0,∞) with rate I(z)=∞ for z<g, J(z) for z≥g, including g=0 if ever needed. Explicitly: exponential tightness follows P(Xℓ≥R) exponent J(R)→∞. Local open neighborhood of z<g has lower bound −∞ automatic; at z=g, probability of open neighborhood tends to 1. At z>g, choose z−δ≥g, then probability Xℓ in neighborhood ≥P(Xℓ≥z−δ/2)−P(Xℓ≥z+δ/2), whose lower logarithmic exponent is −J(z−δ/2) by strict increase and exact rates. This gives local lower bound at z, even stronger; then supremum over open set. For upper bound local closed neighborhoods at z<g superexponential; at z≥g ≤tail at z−δ, exponent tends J(z) by continuity; finite subcover on compact sets and exponential tightness furnish upper bound for arbitrary closed sets. I is lower semicontinuous and good because J increasing to infinity with continuity on [g,∞). Thus source Corollary1.7 follows under new assumptions.

## 5. Example and nonnecessity of original (1.34)

ν(dt)=1_{(0,1)} t^(−1−α) dt, 1≤α<d. Locally finite, nonzero, no marks above 1. ν([t,∞))=(t^(−α)−1)/α for 0<t<1, so ∫_0^1ν([t,∞))^(1/d)dt finite as α/d<1. Large-mark (E) holds trivially. Yet ∫_0^1 tν(dt)=∞. In any cube U of volume V>0, total mass of all small marks is a.s. infinite: Laplace transform of total mass M is exp[−V∫_0^1(1−exp(−t))ν(dt)]=0 because 1−exp(−t)≥t/2; follows by monotone limit of finite mark truncations. Since e^(−M)>0 exactly when M<∞, M=∞ a.s. Despite that, all greedy upper-deviation rates and full LDP remain established.

## 6. What is not proved

No claim that Greedy integrability itself is necessary, no rate at β=1, no exact LDP rate numerical formula, no dependent field extension, no general changed metric or dimension d=1. Original source (1.33) exponential large-mark moment retained; theorem therefore answers precisely nonoptimality of (1.34) and extends all conclusions under standard Greedy near zero. Novelty provisional. No Lean or external peer review. 
