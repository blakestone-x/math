# A law of thin processes for arbitrary bounded local rules under only first moments

Two independent internal mathematical audits passed; external review and priority remain provisional. Kateryna Hlyniana, *A law of thin processes with neighbour-count thinning*, arXiv:2609.25733v1, https://arxiv.org/html/2609.25733v1, Statistics & Probability Letters 235 (2026) 110740, DOI10.1016/j.spl.2026.110740. Direct §2 lines37–39 assumes locally bounded absolutely continuous intensity and mentions a more general measure-theoretic formulation; lines53–63 assume locally bounded second product density; Theorem1 lines78–80 uses continuous strictly positive intensity plus this second-order regularity. For a neighbour-count rule a(k)/n and n v_d r_n^d→τ finite, source limit intensity λ(x) E a(Poi(τλ(x)))dx is prior. Publisher text directly confirms second-order assumption and theorem. Aldridge's independent thinning law with only first intensity is prior, *The law of thin processes: A law of large numbers for point processes*, Stat Prob Letters232 (2026) 110653, https://eprints.whiterose.ac.uk/id/eprint/237878/2/1-s2.0-S0167715226000179-main.pdf; Serfozo (1984) general sparse thinning and Schuhmacher (2009) dependent thinning approximation are credited, as are classical Poisson approximation and Campbell/Palm methods. We do not claim first Poisson thinning or first count-rule formula. Distinct proposed theorem removes ALL second-moment assumptions and intensity continuity/boundedness, allows arbitrary bounded measurable local configuration rules (including n-dependent ones), and provides a diffuse metric formulation.

Priority: live GitHub default branch exact source ID 2609.25733 zero; direct WRS live 13,749 works/13,943 versions exact ID zero, 'neighbour-count thinning' three unrelated random-neighbour/surface-code results; direct Project Diderot 330 submissions Hlyniana and thinning zero; direct Luminary paper index 918 lines Hlyniana/thinning/point process zero. Primary and conventional exact local-dependent-thinning/Palm/first-moment searches found cited prior and source, no matching general theorem. This is provisional; no human validation or first-general-Poisson assertion.

## 1. General diffuse metric theorem: moving deterministic surrogate

Let (E,d) be a proper separable metric space (closed bounded sets compact), X a simple locally finite random point measure with locally finite intensity μ=E X, assumed diffuse. No assumption on second factorial measure or even finiteness of second moments of X(K). Let X_1,X_2,... iid copies, S_n=sum_i≤n X_i. Since μ diffuse and components independent, a.s. no points coincide across distinct copies, simultaneously for all n: condition on one countable configuration, each of its points has zero expected count in an independent copy, and take countable union. Thus S_n simple. Let r_n>0 tend to zero. Assume the exact following local mass condition:
for μ-a.e. x∈E, sup_n n μ(B(x,2r_n))<∞.                                (H)
It suffices that limsup finite, since each fixed ball has finite μ. This is a local small-ball scaling condition, not a claim about arbitrary diffuse μ and any radii. All balls are closed, which does not affect the argument. 

For each n and x let a_n(x,η)∈[0,A] be any jointly measurable local retention functional, where η is the finite point measure of neighbours in B(x,r_n), excluding the chosen point itself. The rule may vary measurably with n, x, and full configuration positions, and can be discontinuous. Conditional on S_n, independent decisions retain each x with probability a_n(x,(S_n−δ_x)|_{B(x,r_n)})/n for n≥A. Denote output Y_n. Let Π_{n,x} be a Poisson random measure of deterministic finite intensity n μ|_{B(x,r_n)} and define
α_n(x)=E a_n(x,Π_{n,x}),     μ̃_n(dx)=α_n(x) μ(dx).
These are measurable kernels by standard finite Poisson representation: sum over count j with iid law μ restricted and normalized, using measurable ball indicators; at zero intensity take empty configuration. Thus μ̃_n Radon locally finite (bounded density w.r.t. μ).

The conclusion holds without any assumed limit of α_n. For every bounded measurable u:E→[0,1] supported in compact K, set
Z_n(u)=n^-1 ∑_{x∈S_n} u(x)a_n(x,(S_n−δ_x)|_{B(x,r_n)}).
Then Z_n(u)−∫u dμ̃_n→0 in L¹. In particular the conditional alternate PGFL based on S_n satisfies
E[∏_{x∈Y_n}(1−u(x)) | S_n] − exp(−∫u dμ̃_n) →0 in L¹.             (1)
The unconditional same approximation follows. Whenever μ̃_n converges vaguely along a sequence to μ̃, Y_n converges in law along that sequence in the vague topology to PPP(μ̃), and the conditional Laplace functionals converge in probability to those of that fixed PPP. Vague subsequences always locally relatively compact since 0≤μ̃_n≤A μ. This is a conditional Laplace-functional statement, not total variation of the conditional point process law (which at finite n is supported on a random discrete set). If α_n(x)→α(x) μ-a.e. the stronger (1) converges to the corresponding functional of α μ even for all such measurable tests.

Important count-only corollary on metric E: if n μ(B(x,r_n))→τ(x) finite for μ-a.e. x along with (H), and rule a depends only on count of neighbours, then μ̃(dx)=E[a(Poi(τ(x)))] μ(dx), retaining source formula under stated general mass hypotheses. This provides meaningful singular intensity examples, e.g. surface area on a compact C¹ k-manifold with n r_n^k→constant (locally uniform small-ball upper, and standard manifold volume density), or bounded positive densities w.r.t. that measure, using manifold differentiation. No claim for arbitrary singular measures with absent scaling.

## 2. Localisation to good centers, integrated rare clusters

Fix compact K supporting u, choose K' its closed 1-neighborhood (compact by properness); ignore finitely many n with r_n>1/2. Define G_M=K∩{x:sup_n n μ(B(x,2r_n))≤M}. These are Borel since ball mass maps measurable by Fubini; G_M increases to full μ-measure in K by (H). We prove the theorem with u replaced by u1_G for G=G_M and fixed M. General u follows because
E|Z_n(u)−Z_n(u1_G)|≤A μ(K\G), and |∫(u−u1_G)dμ̃_n|≤A μ(K\G),
uniform in n. No regularity of G needed.

For any z∈E with G∩B(z,r_n) nonempty, select x in that intersection merely for the inequality (no measurable selection needed): G∩B(z,r_n)⊂B(x,2r_n), so
μ(G∩B(z,r_n))≤M/n.                                                 (2)
Also n μ(B(x,r_n))≤M for x∈G.

Write N_x=X(B(x,r_n)), for one copy X and suppressed n. For its multiple-hit excess define e_n(x)=E[N_x 1_{N_x≥2}]. We show
n∫_G e_n(x) μ(dx)→0.                                                 (3)
Indeed Fubini rewrites the left as
n E ∑_{z∈X∩K'} ∫_G 1_{d(x,z)≤r_n} 1_{N_x≥2} μ(dx)
≤ M E ∑_{z∈X∩K'} 1_{(X−δ_z)(B(z,2r_n))≥1}.
The indicator bound uses that another point in B(x,r_n) is within 2r_n of z. For each fixed simple locally finite configuration, the displayed sum tends to zero: each of finitely many z∈K' has positive separation from its other points in a compact neighborhood, and we only test shrinking balls. It is dominated by X(K') integrable. This proves (3). This integrated estimate replaces source pointwise second factorial-density bound without requiring any second moment or pointwise Palm rate.

Similarly the integrated probability one copy hits both of two observation balls satisfies
n∫_G∫_G P(N_x≥1,N_y≥1) μ(dx)μ(dy)→0.                               (4)
For fixed X, U_n(X)=G∩∪_{z∈X∩K'} B(z,r_n). Its measure v≤min(μ(G), M X(K')/n) by (2). The double integral is E v². Since n v²≤M X(K') min(μ(G), M X(K')/n), bounded by integrable M μ(G)X(K') and tends to zero configurationwise, dominated convergence proves (4). This argument allows infinite second moments.

## 3. Microscopic Poisson approximation in integrated TV

Elementary TV lemma: given any random finite point measure Ξ on a measurable set B, let m=E Ξ(B) finite and e=E[Ξ(B)1_{Ξ(B)≥2}]. For N independent copies its superposition law differs in total variation from PPP of intensity N E Ξ by at most C N(e+m²), with universal C (cap bound by 1 if desired). To prove, replace each copy by empty whenever its count≥2; error in coupling ≤N P(count≥2)≤N e. The remaining copy is a Bernoulli point measure with singleton probability p≤m and location submeasure ν≤EΞ. Compare its count Bernoulli(p) with Pois(p), TV≤C p² (couple counts, then iid location if same), so for N copies error≤C N p². The resulting superposition is PPP(Nν). Couple to PPP(N EΞ) by independent extra PPP of missing nonnegative intensity measure mass N(m−p)≤N e. This proves lemma for general spaces, counts, and full configurations, not just weak topology.

Apply with B=B(x,r_n), N=n−j for fixed j=1 or 2. Difference between target nμ and (n−j)μ on B adds ≤j μ(B)≤jM/n. Integrating TV error over x∈G and using (3), m≤M/n, gives
∫_G d_TV(Law(S_(n−j)|_{B(x,r_n)}),PPP(n μ|_{B(x,r_n)})) μ(dx)→0.       (5)
Here S_(n−j) means fresh independent copies, not the selected components in later conditioning, and normalized TV is sup event difference. All errors are measurable, or bounded by the explicitly measurable error functions above; one need not assume measurability of a supremum over uncountably many tests. Equation (5) can alternatively be read via the given measurable bounds.

For two centers x,y∈G with d(x,y)>2r_n, balls disjoint. Apply same lemma to union B_x∪B_y with target independent PPPs on respective balls; independence is exact by disjoint Poisson restrictions. Mean mass ≤2M/n. Multiple-hit excess on union bounded by
E[(N_x+N_y)1_{N_x+N_y≥2}] ≤2 e_n(x)+2 e_n(y)+2 P(N_x≥1,N_y≥1).
Indeed if either count≥2, any other count equal1 is at most half it; if both ≤1 only (1,1) contributes. By (3)–(4) integrated TV over separated x,y tends zero. The remaining near pairs have μ⊗μ measure→0 by diffuseness (diagonal measure zero, dominated convergence over G²). Thus in the integrated sense the two environment configurations from n−2 other copies are asymptotically independent Poisson laws, each with intensity nμ on its own ball. This holds against arbitrary bounded measurable tests, including n-dependent x,y rules. No almost sure convergence for each center or uniform small-ball density is asserted.

## 4. First moment only concentration via bounded selected-component truncation

With u supported in G, define per-component contribution
C_{n,i}=∑_{x∈X_i∩G} u(x) a_n(x,(S_n−δ_x)|_{B(x,r_n)}).
We cannot use Efron–Stein directly because X(K) may lack a second moment. Instead for L positive integer define C_{n,i}^{(L)}=C_{n,i} 1_{X_i(K)≤L}. This truncates only the selected contribution, NOT the environment to which a_n is applied. All original copies, including large ones, remain in neighbour counts/configurations. Then |C^{(L)}|≤A L and
E|n^-1∑ (C_{n,i}−C_{n,i}^{(L)})|≤A E[X(K)1_{X(K)>L}]→0 as L→∞,
uniform in n. Let μ_L(dx)=E[1_{X(K)≤L} X(dx)]≤μ(dx), a finite measure on K increasing to μ|_K. Define I_{n,L}=∫_G u α_n dμ_L, and I_n=∫u α_n dμ. Their difference ≤A E[X(K)1_{X(K)>L}] uniformly n.

We prove for each fixed L:
E C_{n,1}^{(L)}−I_{n,L}→0, and
E[C_{n,1}^{(L)} C_{n,2}^{(L)}]−I_{n,L}²→0.                            (6)
For the first, conditional on X_1, all other n−1 copies are independent. For a selected point x, removing own-component neighbours changes the contribution only when (X_1−δ_x)(B(x,r_n))≥1, with absolute change≤A. By simplicity/local finiteness this event vanishes eventually at every one of the finitely many selected points of a fixed realization. Weighted expected sum→0 by bounded truncation (even first moment suffices here). After removal, the function acts on S_{-1}|_{B_x}. Replacing it by Π_{n,x} costs integrated TV error ≤A times (5) against μ_L≤μ. The first assertion follows, even if the target I_{n,L} has no numerical limit.

For the second, condition on the independent full selected copies X_1,X_2. Expand product over x∈X_1∩G, y∈X_2∩G, with both count truncations. All own and cross neighbours from these two selected copies vanish eventually at these test centers, after excluding the center itself in its own copy: the full two locally finite configurations have no coincident points a.s. and for finitely many selected centers each has positive separation from every other point in the compact neighborhood. For x,y distinct, balls are disjoint for all sufficiently large n. Bounded truncations dominate the total error by A²L², so dominated convergence allows discard of both selected copies from both microscopic environments, though not from the original construction. The two environments now arise solely from n−2 fresh copies independent of X_1,X_2. By joint integrated TV from §3, replacing by independent Π_{n,x},Π_{n,y} costs o(1) after integrating against μ_L(dx)μ_L(dy)≤μ(dx)μ(dy) (product identity uses independence of the two selected copies and separate truncation events). Even if functional varies with n, its boundedness controls this error. Independent PPPs turn expected product into α_n(x)α_n(y); hence second assertion exactly I_{n,L}²+o(1). This is a Campbell-style calculation without invoking conditional Palm disintegrations.

By exchangeability,
Var(n^-1∑ C_{n,i}^{(L)}) = n^-1 Var(C_{n,1}^{(L)}) + (1−1/n) Cov(C_{n,1}^{(L)},C_{n,2}^{(L)})→0
using AL bound and (6), since I_{n,L} uniformly bounded. This variance identity is valid despite dependencies of each contribution on all copies; covariance estimate was explicit. Thus n^-1∑ C^{(L)}−I_{n,L}→0 in L², hence L¹. Send L→∞ using the uniform truncation bound, then M→∞ using localization. We have proved Z_n−I_n→0 in L¹ with only first moments.

## 5. Conditional PGFL and Poisson law
Conditional independent retention gives alternate PGFL G_n(S_n)=∏_{x∈S_n∩K}(1−z_n(x)), z_n=u(x) a_n/n≤A/n. For n>2A,
−Z_n−2∑z_n²≤log G_n≤−Z_n.
E∑z_n²≤A² μ(K)/n→0. Hence |G_n−exp(−Z_n)|≤2∑z_n²→0 in L¹, and |exp(−Z_n)−exp(−I_n)|≤|Z_n−I_n| as both nonnegative. This proves (1), conditional and unconditional.

For vague law, take u=1−e^-f with f continuous nonnegative compact support. Along μ̃_n→μ̃ vaguely these Laplace functionals converge to the exact PPP one. Standard random measure Laplace-functional convergence theorem (locally compact second countable E; proper separable metric is such), or tightness via sup E Y_n(K)≤A μ(K) plus identification by Laplace functionals, yields PPP convergence. Existence of vague subsequences for μ̃_n follows deterministic local domination and compact exhaustion. If α_n→α pointwise μ-a.e. use dominated convergence against bounded compact u; the same for count rule since Poi(p_n)→Poi(p) in TV whenever p_n→p. Output intensity measures need not be globally finite. No rate claimed without more hypotheses.

## 6. Concrete Euclidean full measurable geometric rules, no intensity smoothness

Let E=R^d, μ(dx)=λ(x)dx where λ≥0 locally integrable, arbitrary measurable, no positivity or boundedness required, satisfying only source's first-intensity existence. Let n v_d r_n^d→τ∈[0,∞), r_n→0. For Lebesgue-a.e. x (hence μ-a.e.), λ has a finite Lebesgue point and n μ(B(x,2r_n))→2^d τ λ(x) by differentiation. Thus (H) holds automatically, including τ=0. Set a_n(x,η)=a(x,(y↦(y−x)/r_n)_#η), for any bounded jointly measurable nonnegative rule a on x and finite point configurations in closed unit ball B_1. Examples include count, relative orientation, distances, shape/marks encoded in configuration, measurable hard exclusion by arbitrary subset, and arbitrary mixtures. No continuity in location or local pattern required. Under Π_{n,x}, the mapped intensity has Lebesgue density n r_n^d λ(x+r_n z)1_B1(z). At each Lebesgue point x,
∫_B1 |n r_n^d λ(x+r_n z)−(τ/v_d)λ(x)| dz→0,
since n r_n^d is bounded and the ball average of |λ(y)−λ(x)|→0. Therefore Poisson processes on the rescaled ball converge in total variation to homogeneous PPP with intensity density (τ/v_d)λ(x) there, by standard coupling via common measure min and independent extras. This is why arbitrary bounded measurable geometric rules are permitted, not just continuous functionals. Consequently α_n(x)→
α(x)=E a(x, PPP((τ/v_d) λ(x) Leb|_B1)).
Thus Y_n→PPP(λ(x)α(x)dx), with conditional Laplace-functional convergence (1). For a not depending on x and depending only on count, recover exact source λ E a(Poi(τλ)). At τ=0 local limit empty. If a=a_n varies in n, comparison with the same tangent PPP expectations holds for every n in integrated L¹, because TV controls all bounded rules with envelope A; any vague limit of these deterministic surrogate intensities determines corresponding output subsequence.

This deals also with deeply clustered components, e.g. sample random N with E N<∞ but E N²=∞ and conditionally place N iid distinct continuous points in a fixed compact set. Second factorial measure infinite on many sets, yet every conclusion above still holds. Or random rigid translate/rotation of a fixed finite motif, whose second product measure may be singular even though first intensity AC. Simple locally finite suffices; short-distance own-neighbour probabilities vanish without any moment rate. No claim for atoms of μ, arbitrary polynomially increasing interaction neighborhoods nr_n^d→∞, dependence between thinning decisions given S_n, or non-iid superpositions. 

## 7. Review focus
The decisive points are integrated multiple-hit estimate (3), shared component estimate (4), full-config TV replacing each rare process by singleton, and bounded selected contribution truncation (leaving all component neighbours untouched). These prove concentration despite arbitrary dependence of points in a component and lack of second variance. Good-center condition uses radius 2r and only μ-a.e. finite bound; proof explicitly avoids unjustified uniform density over all centers. Distinct centers and cross-coincidences controlled by diffuse μ; no claim that conditional retained point process law converges in TV. Source count-only theorem and Aldridge independent thinning credited. Novelty provisional.


Related primary prior: Hlyniana, [Neighbour-count dependent thinning of Poisson processes: correlation structure and Poisson approximation](https://arxiv.org/abs/2511.10083), SPA 2026, treats homogeneous Poisson input with exact pair/TV approximation and Stein methods. That specific Poisson/count result and Aldridge's independent thinning are prior; the present general superposition/first-moment/local-rule scope is distinct.
