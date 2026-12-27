# Barré (k,l) random count rigidity: exact common giant-block fraction, uniqueness, and closure density

Mathematical companion, December 27, 2026; two independent internal cold mathematical and source audits passed. Same program as Barré all-k,l threshold/rank-gap candidate, not a second named solve. The statements concern the count matroid, not actual Euclidean generic d-rigidity for d≥3. No external actions.

## 1. Sources and scope

Barré arXiv1109.0719v1, *Combinatorial models of rigidity and renormalization*, https://arxiv.org/pdf/1109.0719#page=5 §2 Question(3) asks whether random-graph (k,l)-percolation threshold is independent of l, entire integer range 0≤l≤2k−1. Parent exact candidate
the frozen manuscript
17543B SHA74af06b929a631ac8e6079a55d47ba802653915a2a8df5939a9dcb2c41e49dd4 proves common threshold and jump plus uniform additive rank gap. Its hereditary density-gap lemma is used below, but all required proof details repeated. Same source question; exact giant size is stronger.

Classical count matroid: Lee–Streinu, *Pebble game algorithms and sparse graphs*, Discrete Math 308 (2008),1425–1437, arXiv math/0702129 https://arxiv.org/pdf/math/0702129 Theorem 2 gives (k,l) sparsity matroid on sufficiently large complete multigraph, hence restriction to simple complete graph. Their standard constraints use max(0,k|S|−l) for singletons; in simple graphs equivalent to Barré's constraints for |S|≥2. We use matroid rank/closure properties and count inequalities; no novel matroid axiom claim.

Kasiviswanathan–Moore–Theran, *The Rigidity Transition in Random Graphs*, arXiv1010.3605v2, SODA2011 https://arxiv.org/pdf/1010.3605#page=8 Lemmas5.3–5.6 prove unique giant planar rigid component and asymptotic size as extended 3-core fraction, using process sprinkling and combinatorial merging. Barré–Lelarge–Mitsche arXiv1412.1004, RSA52 (2018)419–453, explicitly identifies extended (3+2)-core size. These planar results and sprinkling mechanism are prior. The present full (k,l) count-matroid statement extends them in different combinatorial parameter direction, not an actual d≥3 geometric result.

Essential recent prior Yuval Peled, *On the d-rigidity phase transition in random graphs*, arXiv2605.25711v3 (24 Aug 2026), https://arxiv.org/pdf/2605.25711#page=26 Corollary6.8 gives the exact leading actual Euclidean d-rigidity rank. Claim6.9 explicitly differentiates that formula and uses rank increments under sprinkling to bound Euclidean closure density from below; Claim6.10 bounds it above, and Theorem1.2 gives clique in closure of size p̂n. We credit both the rank formula and the rank-to-closure derivative mechanism, not claim either new. Their §7 still asks whether actual d≥3 extended core induces a rigid subgraph, which is NOT answered by our count-matroid proof. The new distinction is exact transfer to the induced count-spanning block, uniqueness all allowed l, and two-sided closure density without actual embedding arguments. Our proof uses simple two-fixed-density sprinkling, avoiding delicate random-process block-birth arguments.

Conventional exact author/title, count matroid giant rigid component all-l, general ER sparsity threshold searches found KMT, slider and Peled literature above but no direct all-(k,l) true spanning-block size theorem. Live GitHub exact before freeze 1109.0719, Barré, Barre, 2605.25711 zero. Direct specialist archive coverage incomplete; priority provisional. No first priority claim.

## 2. Statements

Fix integers k≥2, 0≤l≤2k−1. Let G~G(n,c/n) simple, c>c_k fixed, where c_k is the known k-orientability threshold. Put
    Q_j(x)=P(Poi(x)≥j).
Let p̂=p̂_k(c) be the largest solution of p=Q_k(cp) on [0,1], positive for c>c_k and continuous/smooth on this interval by classical core theory. For reference c_k=λ_k/Q_k(λ_k), λ_k positive solves λ_k Q_k(λ_k)/Q_(k+1)(λ_k)=2k. No threshold formula novelty.

A vertex set S of at least two vertices is spanning if G[S] contains a (k,l)-tight subgraph spanning all its vertices: ks−l edges, each subset W of size≥2 spans at most k|W|−l. A maximal spanning set is inclusion-maximal; we use 'giant' for size >δn, where δ=δ(k,C)>0 comes from density gap for any fixed cap C>c. Denote L_(k,l)(G) largest spanning size. Closure cl_(k,l)(G) is matroid closure in ground edge set of K_n, so includes all present edges.

Then with probability tending to one / in probability as indicated:
1. There is exactly one maximal spanning set of size ≥4, and it has size (p̂_k(c)+o_P(1))n. All other spanning sets not contained in it are of size two or three (the permitted small equality types).
2. Closure size satisfies
    |cl_(k,l)(G)| / binom(n,2) → p̂_k(c)^2
and all closure pairs except O(n) are the pairs inside the unique giant block, whp (on the event of uniqueness, bound O(n) is deterministic).
3. These statements hold simultaneously for all finitely many l. The exact common jump in normalized largest block at threshold, approached from above over fixed c, is p̂_k(c_k)>0; below threshold limit is zero by parent theorem. No critical-window law at c=c_k. The formula is not a claim that all l have exactly the same giant vertex set, and not a claim of Euclidean rigidity.
4. For G(n,m) with m/n→c/2, the normalized closure and largest spanning size converge to the same values. We also prove uniqueness there via the same two-density sprinkling argument with exact fixed edge counts, not by incorrectly treating uniqueness as monotone.

## 3. Uniform deterministic density-gap and closure-to-block lemma

For fixed C>c, with probability tending to one G(n,C/n) has no sufficiently small dense vertex set of cardinality 4≤s≤δn with ≥ks−(2k−1) edges, for δ>0 depending only k,C. Repeat parent proof: t_s=ks−(2k−1) satisfies s+t_s−s≥s and t_s−s≥s/4 for s≥4,k≥2. The union bound is
    (en/s)^s (e C s²/(2nt_s))^t_s ≤ [A(s/n)^(1/4)]^s,
where impossible t_s>binom(s,2) omitted, s≤t_s≤ks and finite A=e max(1,eC/2)^k. Summing s≤sqrt n gives o(1); choose δ sufficiently small to make A δ^(1/4)≤1/2 and sum above sqrt n. This is hereditary over all edge deletions and covers all l. Also Δ(G(n,C/n))=o(n) whp, e.g. binomial tail union bound P(Δ≥sqrt n)≤n(eC/sqrt n)^sqrt n→0. Both properties hold for all nested subgraphs on this one event. Original theorem A ensures existence of giant spanning sets at fixed c>c_k, but it will also follow from closure density below.

Fix now any simple graph G satisfying those hereditary properties and one l. Let J be a maximal-cardinality sparse subgraph (a basis of G in the count matroid). Then cl(G)=cl(J) by the matroid basis property. Every pair e outside J in closure has J+e dependent, so its endpoints lie in a J-tight vertex set: since J is sparse and one edge added, some formerly saturated induced count involving both endpoints is violated. Conversely any pair in a J-tight set is in closure (if not already present, count increases by one). Extend each tight set to inclusion-maximal J-tight set, by finiteness.

Two distinct maximal J-tight sets overlap in at most one vertex: if overlap I≥2 then sparsity of I and supermodularity of edge counts gives
    e_J(B∪B') ≥ e_J(B)+e_J(B')−e_J(I) ≥ k|B∪B'|−l,
hence union tight. Do not apply this inequality to a singleton I. When l≤k even a one-vertex intersection is impossible for distinct maximal sets, since e_J(I)=0 gives lower bound k|union|+k−2l ≥ k|union|−l, with strict violation for l<k and tight union if l=k. For l>k one-vertex overlap allowed.

Tiny tight sets size2 or3 are complete graphs in J, whenever exist, as checked in parent: size2 only l=2k−1, size3 only (k,l)=(2,3). Thus no non-J closure edge is covered solely by a tiny tight set. Every other tight set has size>δn, by density gap. Let B_1,...,B_s be the large maximal J-tight sets. The pair sets of these blocks are disjoint, so s≤2/δ² for all sufficiently large n. Consequently the closure is exactly
    cl(G) = E(J) ∪ ⋃_(j=1)^s binom(B_j,2).                       (1)
Here |E(J)|≤kn. This is standard closure edge test plus density gap; importantly we do not assume every actual G-spanning set is already induced tight in an arbitrary basis.

We next upgrade (1) to true spanning sets in G. If S is any actual spanning set, a sparse tight subgraph T on S is independent in the count matroid, and every pair within S belongs to cl(T)⊂cl(G), by the same saturation count. If |S|>δn, (1) gives
    binom(|S|,2) ≤ kn+Σ_(j=1)^s binom(|S∩B_j|,2).
Since s bounded, at least one B=B_j satisfies |S∩B|≥η n for a constant η(k,δ)>0 (if no large blocks this bound is impossible). For any hypothetical v∈S outside B, every pair {v,w}, w∈S∩B, is in cl(G). No such pair is in binom(B,2), and each other maximal block B_j meets B in at most one vertex, so covers at most one such pair. All remaining pairs must be in J by (1). Therefore deg_G(v)≥deg_J(v)≥η n−s, contradicting Δ(G)=o(n) for n large. It follows that S⊂B exactly. As B is J-tight it is actual spanning in G; two distinct big B cannot be contained in one another. Hence the inclusion-maximal actual spanning sets of size≥4 are exactly the big maximal J-tight sets, independent of the chosen basis. This yields
    |cl(G)| = Σ_j binom(|B_j|,2)+O(n)                           (2)
where pair sets disjoint and error ≤kn. In particular, maximum actual giant blocks have pairwise intersection at most one, or none if l≤k. This deterministic step is specific to sparse host and count constraints, not applicable to general Euclidean rigidity closure.

## 4. Two-sided closure derivative limit

Let r_l denote count rank and ρ(c) the asymptotic normalized rank for c>c_k. From Peled Corollary 6.8 and standard core count upper, credited exactly as in parent,

    ρ(c)= c/2 − c p̂(c)^2/2 + k Q_(k+1)(c p̂(c)),
    r_l(G(n,c/n))/n → ρ(c) in probability.                      (3)

For completeness actual generic k-rigidity independent edge sets satisfy all these count constraints: for s≥k+1 Euclidean rank bound ks−k(k+1)/2≤ks−(2k−1), and for 2≤s≤k+1 complete graph edge count is below ks−(2k−1) by concavity and endpoint checks. Hence Euclidean rank≤r_l≤r_0≤m−[edges_core−k vertices_core]_+; Peled and core law yield identical leading terms. Could instead transfer from parent rank comparison once r_0 limit known. No additive Euclidean rank claim.

On supercritical interval p̂ largest smooth branch. Differentiating p̂=Q_k(cp̂) and using k P(Poi(λ)=k)=λ P(Poi(λ)=k−1) cancels derivative of p̂ in (3). Therefore
    ρ'(c) = (1−p̂(c)^2)/2.                                      (4)
This is exactly Peled Claim6.9 derivative, credited.

We transfer leading rank to closure size in the actual count matroid; proof below gives both inequalities by monotone closure. Let N=binom(n,2) and expose uniform random permutation of all N edges; G_m the first m edges, K_m=|cl(G_m)|. R_m=r_l(G_m). For m/n→c/2, (3) holds for G_m by binomial sandwich at fixed c±ε (rank monotone; continuity of ρ) or Lipschitz rank and binomial count concentration. Conditional on past, ΔR_(i+1)=R_(i+1)−R_i is 0 or1 with mean
    a_i=(N−K_i)/(N−i),
since next edge uniform among remaining and present edges all in closure. K_i nondecreasing by matroid closure monotonicity. For i=O(n),
    a_i=1−K_i/N+O(1/n)
uniformly. For any interval of t=Θ(n) steps, the centered sum Σ(ΔR−a_i) has variance ≤t by martingale orthogonality, hence divided by t tends to zero in probability even without independence.

Fix c>c_k and ε>0 sufficiently small c−ε>c_k. m=floor(cn/2), t=floor(ε n/2). On backward interval [m−t,m), K_i≤K_m, so
    (R_m−R_(m−t))/t ≥ 1−K_m/N+o_P(1).
On forward interval [m,m+t), K_i≥K_m, so
    (R_(m+t)−R_m)/t ≤ 1−K_m/N+o_P(1).
Using (3) at c−ε,c,c+ε, this yields lower and upper probabilistic brackets
    1−2[ρ(c)−ρ(c−ε)]/ε−o_P(1) ≤ K_m/N
       ≤ 1−2[ρ(c+ε)−ρ(c)]/ε+o_P(1).
Send ε↓0 after n→∞, apply (4), deduce K_m/N→p̂(c)^2. Same for every m/n→c/2 (or sandwich with deterministic c±ε using monotonicity). For G(n,c/n) put independent binomial M in uniform edge permutation; M/n→c/2 and K_M bracketed by K_{floor((c±ε)n/2)} whp. Continuity p̂ gives same limit. Thus for all fixed c>c_k both models have closure density converging p̂^2. This proves count closure law by two-sided rank increment argument rather than claiming actual Euclidean embedding. The same reasoning below threshold gives zero normalized closure but parent stronger sparsity/size theorem suffices.

## 5. Deterministic merge by bounded cross matching

Suppose A,B are distinct maximal actual spanning sets of size>δn in a host as in §3; then A∩B contains zero or one vertex, none if l≤k. Choose tight sparse witnesses T_A,T_B on them.

If disjoint, add l independent pair edges crossing A to B, no shared endpoints, present or sprinkled in the host. Their union with the witnesses has precisely k(|A|+|B|)−2l+l=k|A∪B|−l edges. Verify sparsity for subset W size≥2: if both intersections with A,B have size≥2, counts ≤k|W|−2l plus ≤l crossing. If one intersection is singleton and other≥2, witness count≤k(|W|−1)−l and at most one crossing≤k. If both singleton, ≤1≤2k−l. If one empty, no crossing and internal sparsity. Thus union is tight. Case l=0 requires no cross edges at all.

If overlap consists of one w (only possible l>k), choose l−k crossing matching edges between A\{w} and B\{w}. Witness edge sets disjoint and total k(|A|+|B|)−2l=k|A∪B|+k−2l. Adding l−k yields exact target. For W containing w and both intersections≥2, sum bound k(|W|+1)−2l plus ≤l−k crossing yields k|W|−l. If one intersection size1, it equals {w} and no cross edge contributes, so remaining internal count valid; both size1 means |W|=1 excluded. If w not in W, disjoint-count estimates as previous use ≤l−k≤l, and singleton crossing bound ≤1≤k. Thus tight. Matching edges chosen between exclusive portions cannot already be among witnesses; if host has enough existing cross edges, choose them, otherwise sprinkle. No generic geometric merging assertion.

## 6. Two-fixed-density sprinkling gives uniqueness and giant size

Fix c>c_k and C>c, with δ from §3. By continuity p̂ choose fixed c'∈(c_k,c) so close to c that
    p̂(c)^2−p̂(c')^2 < δ²/4.                                   (5)
Sample G'~G(n,c'/n), then sprinkle independent missing edges probability q=(c−c')/(n−c') to produce G~G(n,c/n). Both satisfy common hereditary gap/degree event whp. Their closure sizes satisfy §4 limits. At G' let A_1,...,A_s be actual maximal large spanning sets, equal to large basis blocks by §3 and s≤2/δ². Formula (2) gives
    Σ_i (|A_i|/n)^2 → p̂(c')²                                    (6)
in probability, where s variable but bounded. In particular at least one large block whp. Total m' of G' is O(n) whp. Condition on G' and its blocks, selected measurably; for every pair A_i,A_j, exclusive parts each size≥δn−1. If l>0 partition each exclusive part into l disjoint groups of almost equal size, and use corresponding cross rectangles. Each rectangle contains Θ(n²) pairs and only O(n) present edges from G'. Thus probability no new edge in a given rectangle ≤exp(−a n), uniformly over such graphs; choose one per rectangle. These give l cross edges with pairwise distinct endpoints. There are bounded pairs of blocks and bounded l; union bound gives success whp. For l=0 none required. Select l or l−k of the l edges as needed in §5, so every pair A_i,A_j has union spanning in final G.

At final G, actual maximal large blocks again pairwise intersection≤1 and every large spanning set lies in a unique such block by §3. Since every pair of lower-density A_i,A_j has a tight union, their final containers must coincide: two different maximal final blocks cannot both contain the same large A_i. Thus one final giant B contains all A_i. Their pair sets disjoint; hence
    binom(|B|,2) ≥ Σ_i binom(|A_i|,2),
so (6) implies (|B|/n)^2≥p̂(c')²−o_P(1). If there is another final giant B' distinct from B, its pairs disjoint from B and size>δn, hence by (2)
    |cl(G)|/N ≥ p̂(c')²+δ²−o_P(1),
which contradicts closure limit p̂(c)^2 and (5) with probability tending to one. Therefore unique giant whp. This uses no random-process birth bound or spurious monotonicity of uniqueness.

When unique, (2) gives |cl(G)|=binom(|B|,2)+O(n); combine §4 to obtain |B|/n→p̂(c) (positive). Every actual spanning S size≥4 lies inside unique B by §3, and density gap has already ruled out intermediate sizes. All finitely many l simultaneously by finite union. p̂(c_k)>0 because orientability threshold for k≥2 lies strictly on positive stable core branch (known core theory as parent); exact one-sided giant fraction jump follows by continuity there and subcritical parent result, not a statement of behavior at equality.

For uniform fixed-size G(n,m), m/n→c/2, choose same c' satisfying (5), and m'=floor(c'n/2)<m. Sample uniform G_{m'} then add exactly m−m'=Θ(n) edges uniformly without replacement from missing pairs. Marginal exactly G(n,m). Each cross rectangle above contains Ω(n²) missing pairs; probability none among sample of Θ(n) draws ≤(1−a)^{Θ(n)} even with without-replacement conditioning, uniformly over G_{m'} and rectangle. Union bound over finitely many rectangles suffices; no independence needed. All density-gap/max-degree, rank/closure convergence transfer via earlier sandwich. Thus same uniqueness proof works in fixed-size model, not merely normalized size monotonicity.

## 7. Scope and comparison

The exact count-block size p̂(c)n and uniqueness hold for all l with k≥2, strengthening threshold/jump statement. For k=2,l=3 this is already classical KMT and Barré–Lelarge–Mitsche; for general count constraints the source priority remains provisional. Closure rank derivative and asymptotic fraction p̂(c) are already Peled's Euclidean rigidity concepts, explicitly credited; our induced tight block proof uses count complement property, unavailable for arbitrary Euclidean d-rigidity. We do not claim the unique giant vertex set equals the extended core exactly, or equals the Euclidean closure clique, or coincides across l beyond common normalized size. No fixed-c critical probability, multigraph configuration analogue, or lattice universality. 