# Graph likelihood at every dense graph limit: exact order-coupling entropy functional and quantitative cut stability

Two independent internal mathematical audits passed; external novelty and acceptance remain provisional. Source latest Simone Severini and Eric W. Weisstein, *The minimum of the graph likelihood*, arXiv:2608.19467v2, October 29, 2026, https://arxiv.org/html/2608.19467v2, §11 Problem 25, lines464–466, asks for minimizing graphs at all orders n≥19, whether minimizers are blow-ups and whether the base orders remain bounded or must grow. Source v1 Problem23 is superseded; the authors' exact searches now settle n≤18, as also recorded in https://mathworld.wolfram.com/GraphLikelihood.html and OEIS A234234/A234235. We do not claim new finite minimizers or the exact structural solution for all n.

MANDATORY directly verified prior by Prior lane: He, *Maximum probability and block dispersion in chronological graph growth*, World Research State WRS-P008800-v1, December 13, 2026, https://worldresearchstate.com/research/papers/WRS-P008800/v/1/ . Their result already solves the base-order growth question quantitatively: every homogeneous partition of every exact minimizer has sum of squared class sizes ≤48 log(n!)+1 (their logarithm convention), hence Ω(n/log n) classes; also proves the unrelated maximum Problem26 bound. Our rederivation of this order is NOT a new result; only the global graphon variational law, continuity and full quasirandom equivalence are proposed as distinct. Root confirmed this prior correction before freeze. Classical graphon cut convergence/quasirandomness and entropy are prior. Janson–Severini, *An example of graph limits of growing sequences of random graphs*, J. Comb. 4 (2013) 67–80, DOI10.4310/JOC.2013.v4.n1.a3, studies distributional limits of the sequential attachment process itself; our statement concerns deterministic arbitrary graph sequences and their exact likelihood exponents, not the graphon limit of a typical attachment sample. Source's prior Banerji–Mansour–Severini likelihood formula Eq(2) directly credited. Conventional exact title/keyword search found source, MathWorld/OEIS and no matching graphon variational law; direct internal repo ID 2608.19467 initially zero, but external He overlap is mandatory. Direct other specialty gates pending as of freeze; no priority certainty.

## 1 Exact theorem and notation
All graphs simple undirected, n≥1. Uniform sequential attachment as in source: choose integer back-degree uniformly in {0,...,i−1}, then subset uniformly of that size. Let L(G) be probability of unlabeled isomorphism class G, and I(G)=−log₂ L(G). Put N=binom(n,2). Let W_G be standard symmetric 0/1 step graphon on n equal cells with zero diagonal cells. For arbitrary graphon W:[0,1]²→[0,1] symmetric measurable, define binary entropy h(p)=−p log₂ p−(1−p)log₂(1−p) (0log0=0), perspective Φ(t,z)=t h(z/t) for 0<t≤1, 0≤z≤t, Φ(0,0)=0. Let Γ be the set of probability couplings γ on [0,1] coordinate x and [0,1] coordinate t, both marginals Lebesgue, not necessarily deterministic. For γ∈Γ define
  r_W^γ(x,t)=∫_{[0,1]²} 1_{s<t} W(x,y) dγ(y,s),
  F_W(γ)=∫ Φ(t,r_W^γ(x,t)) dγ(x,t),
  J(W)=inf_{γ∈Γ} F_W(γ).
This is an explicit variational exponent, not a structural exact min finite graph classification. Measurable representatives/disintegrations suffice; x and y marginals uniform guarantee invariance under null changes. The possible value at t ties is irrelevant: time marginal continuous, and 0≤r≤t.

Theorem A. There is absolute C such that for every G with n≥2,
  |I(G)/n² − J(W_G)| ≤ C log(en)/√n.
For graphons U,W of cut distance δ=δ_□(U,W)∈[0,1],
  |J(U)−J(W)| ≤ C δ [log(e/δ)]²
(with right side 0 at δ=0; log may be natural here since constants absolute). Consequently whenever W_{G_n} converges in cut distance to W as n→∞,
  L(G_n)=2^{−(J(W)+o(1)) n²}.
In particular any graph sequence has the sharp leading exponent along each cut-convergent subsequence. This rates all graph limits, not merely random inputs or finite blow-up graph families. J lies in [0,1/2], and for constant W≡p, J(W)=h(p)/2. Complementation J(1−W)=J(W) exactly. The use of arbitrary couplings, not just a fixed vertex ordering or deterministic ordering of graphon types, is essential to avoid an unjustified orderability hypothesis. We do not assert existence of a specific minimizing coupling or uniqueness of one.

Theorem B. Let δ_G=||W_G−1/2||_□, normalized discrete cut norm. There are absolute constants c,C>0 such that for all n≥2,
  c δ_G² n² − C n log(en) ≤ N−I(G) ≤ C η_G log(e/η_G)n² + C n log(en),
where η_G=max(δ_G,1/n). Thus for ANY sequence |V(G_n)|=n→∞,
  I(G_n)/n²→1/2 iff δ_{G_n}→0
iff it is quasirandom of density1/2. By continuity and approximation, the unique maximizer of the graphon exponent J up to cut equivalence (indeed almost everywhere) is W≡1/2, with the corresponding quantitative deficit
  c ||W−1/2||_□² ≤ 1/2−J(W) ≤ C ||W−1/2||_□ log(e/||W−1/2||_□).
This implies every exact minimizing likelihood sequence is quasirandom, since source Theorem6 gives optimal exponent 1/2+O(log n/n); likewise every sequence optimal at the n² logarithmic scale. The stronger finite O(δ log(1/δ)) upper deficit near the constant graphon improves the general modulus in Theorem A. This is the proposed main new conclusion, distinct from prior He base-growth. No finite exact argmin or second-order entropy claim.

## 2 Exact reduction to a finite ordered entropy minimum
By source Eq(2), prior Banerji–Mansour–Severini 2014 Theorem16,
  L(G)=1/(n! |Aut(G)|) ∑_{σ∈S_n} ∏_{i=1}^n binom(i−1,d_i(σ))^{−1},
where d_i counts neighbors among predecessors. At i=1 factor1.
For integers 0≤d≤t, t≥1, 
  t h(d/t)−log₂(t+1) ≤ log₂ binom(t,d) ≤ t h(d/t).
For completeness, at p=d/t the dth term of Bin(t,p) is a mode (including endpoint trivial); its probability in [1/(t+1),1]. Rearrange. Thus with
  E_σ=∑_{i=1}^n (i−1)h(d_i/(i−1)), first term0,
  E_*=min_σ E_σ,
every product lies between 2^{−E_σ} and n!*2^{−E_σ}. One term attains minimum E_*; n! terms upper. Therefore
  E_*+log₂|Aut(G)|−log₂(n!) ≤ I(G) ≤ E_*+log₂|Aut(G)|+log₂(n!).
Since |Aut(G)|≤n!, we have |I(G)−E_*|≤2log₂(n!)≤C n log(en). This controls automorphism entropy on both sides, no assumption of asymmetric or generic graphs. Also E_*=N−D_*, where
  D_*=max_σ ∑_i (i−1)[1−h(d_i/(i−1))].
Consequently N−I(G)=D_*+O(n log(en)), uniform. All subsequent finite deficit statements concern D_* and transfer via this explicit error.

## 3 Perspective modulus
Set ψ(a)=−a log₂ a for a∈[0,1], ψ(0)=0. Then Φ(t,z)=ψ(z)+ψ(t−z)−ψ(t). For |a−b|≤ε≤1, |ψ(a)−ψ(b)|≤C ε log(e/ε), including a=0 by continuity (integrate |ψ'| over interval; derivative bounded away from0 apart from integrable log singularity). Hence on closed triangle T the perspective has uniform modulus
  |Φ(t,z)−Φ(t',z')|≤C ω(|t−t'|+|z−z'|), 
where ω(u)=u log(e/u) for 0≤u≤1, ω(0)=0, extended constantly by1 for u≥1 (after adjusting C). This ω is concave nondecreasing, so Jensen applies to any random/weighted difference argument, including very first/very small time rank. We never divide by a small t in error estimates.

## 4 Exact graphon order limit via independent time coupling
Label equal cells I_i of W_G. Given γ∈Γ, let μ_i(B)=n γ(I_i×B) be the time distribution conditional on x in cell i. Then (1/n)∑ μ_i equals Lebesgue, so every μ_i is atomless (indeed μ_i≤n Lebesgue). W_G constant on each cell rectangle. For x∈I_i, r_W(x,t)=r_i(t)=(1/n)∑_{j} A_{ij} μ_j([0,t)), where A_ii=0. Draw independent T_i with laws μ_i. Almost surely no ties, giving actual permutation σ sorted by T_i; no need to prescribe counts in each time interval.

For i conditioned T_i=t, let
  P_i=(1/n)∑_{j≠i} 1_{T_j<t},
  Q_i=(1/n)∑_{j≠i} A_{ij} 1_{T_j<t}.
These are exactly the rank predecessor fraction and neighbor predecessor fraction. Thus n^{-2} E_σ=(1/n)∑ Φ(P_i,Q_i). By independence, conditional means
  E(P_i|t)=t−μ_i([0,t))/n, 
  E(Q_i|t)=r_i(t),
with conditional variances ≤1/(4n) for both, since Bernoulli independent and A_ij∈{0,1}. Hence E(|P_i−t|+|Q_i−r_i(t)| | t)≤1/n+1/√n. Both pairs in T. The modulus and conditional Jensen bound E of the absolute perspective difference by Cω(1/n+1/√n), uniformly in i,t and γ. Integrating over μ_i and averaging i, we obtain
  | E[n^{-2}E_σ]−F_{W_G}(γ)|≤C log(en)/√n,
as F averages exactly the μ_i integrals since r_i independent of x within I_i. Therefore n^{-2}E_*≤F_{W_G}(γ)+error for EVERY coupling, then ≤J(W_G)+error even if infimum not attained.

Conversely for any permutation σ, take coupling that maps x in cell I_{σ(i)} to a uniform time on [(i−1)/n,i/n), independently of x within cell. Both marginals uniform. For (x,t) in this rank bin, all earlier vertex time bins contribute fully, later zero, same cell adjacency A_ii=0 hence r_i(t)=d_i(σ)/n exactly. t is within 1/n of (i−1)/n. Modulus gives
  | F_{W_G}(γ_σ)−E_σ/n²|≤C log(en)/n.
Take minimizing permutation; J≤E_*/n²+error. Both directions plus §2 prove Theorem A finite approximation. This construction explicitly allows arbitrary time-cell splitting on continuum side and rigorously rounds it to genuine permutations; no unproven equal-bin balancing or compactness assumptions.

## 5 Uniform cut-continuity on all couplings
First fix graphons U,W defined on same [0,1]. B=U−W, δ=||B||_□=sup_{S,T}|∫_{S×T}B|. For any measurable real f,g with |f|,|g|≤1, 
  |∫ B(x,y) f(x)g(y) dxdy|≤4δ
by splitting positive and negative parts and layer cake. This equally applies to f or g taking zero.

For fixed γ define Δr(x,t)=∫1_{s<t} B(x,y)dγ(y,s), and q(x,t)=sgn Δr, measurable |q|≤1. Then
  ∫ |Δr| dγ = ∫_{s<t} q(x,t) B(x,y) dγ(x,t)dγ(y,s).
Dyadic decomposition of the strict order region s<t: split [0,1] in two, take right-half t times left-half s, then recurse in each half, giving at level l a family of disjoint parent time blocks with right halves R_j and left halves L_j. Boundaries null under marginal time; every pair s<t belongs to exactly one such cross rectangle except possibly null binary endpoint issues. At a fixed level define row function f_j(x)=∫_{t∈R_j} q(x,t) γ(dt|x), col function g_j(y)=γ(L_j|y). Disintegrations exist on standard Borel spaces. Because the time blocks disjoint,
  ∑_j |f_j(x)|≤1 and ∑_j g_j(y)≤1.
That level contributes ∑_j ∫ B(x,y) f_j(x)g_j(y) dxdy. Introduce independent fair signs ξ_j. This sum is expectation of bilinear form with f=∑ ξ_j f_j, g=∑ ξ_j g_j, both bounded by1 in absolute value. Therefore each level's absolute contribution ≤4δ. Truncate after l levels: remaining s<t with both in same dyadic bin of mass2^{-l}, total (γ⊗γ) mass ≤2^{-l} by independent uniform time marginals, so absolute contribution ≤2^{-l} because |B|,|q|≤1. Thus
  ∫|Δr|dγ≤4lδ+2^{-l}. 
For δ∈(0,1], choose l=ceil(log₂(1/δ)); δ=0 follows by letting l→∞. Therefore ∫|Δr|≤C δ log(e/δ). Applying §3 (same time t), Jensen with concave ω yields
  |F_U(γ)−F_W(γ)|≤C ω(C δ log(e/δ))≤C' δ [log(e/δ)]²,
uniform over couplings. The last inequality follows by monotonic growth on small δ, and bounded constants for δ≥δ0. Infimum of two families indexed by same Γ differs by at most uniform supremum. Hence bound for J on same coordinate space. If one graphon is relabeled by a measure-preserving bijection, γ transports by that bijection in its x-coordinate, this preserves Γ and F, so J invariant. Standard cut distance is inf over such relabelings for graphons on atomless spaces; taking inf in bound (or an approximating sequence of bijections) gives stated continuity in cut distance and in particular weak-isomorphism invariance. This does not rely on minimizer existence. Standard graphon convergence W_{G_n}→W then yields exponent immediately from §4. Complement maps r→t−r so Φ unchanged; W constant p gives r=pt and F=h(p)∫t dt=h(p)/2.

## 6 Strong cut-deficit lower bound for finite graphs
Let B_ij=A_ij−1/2 for all i,j INCLUDING diagonal, B_ii=−1/2. Write M=max_{S,T⊂V}|∑_{u∈S,v∈T}B_uv|; discrete normalized δ=M/n² equals cut norm of W_G−1/2 (fractional subsets cannot exceed extreme 0/1 choices by bilinearity). Let D=max same over S∩T=∅. Then M≤7D+n/2. Indeed partition arbitrary S,T into S\T, T\S, Z=S∩T; three disjoint-set terms bounded D, fourth B(Z,Z). Randomly split Z into two parts Z1,Z2 independently fair per vertex; E B(Z1,Z2)=(B(Z,Z)+|Z|/2)/4, so |B(Z,Z)|≤4D+n/2. Summing proves claim.

Take disjoint S,T attaining D (absolute value), if D=0 trivial lower. Both nonempty. Order all S first, then uniformly random order of T, then remaining arbitrary. For v∈T define a_v=∑_{u∈S}B_vu and b_v=∑_{u∈T\{v}}B_vu. Conditional on rank j among |T|=m (j∈0,...,m−1 predecessors inside T), mean back-degree imbalance d−(i−1)/2 equals a_v + j/(m−1) b_v for m≥2, since exactly j uniformly sampled other T vertices. For m=1 it equals a_v. Jensen gives E square ≥ square of this conditional mean. For uniform rank U=j/(m−1), EU=1/2, EU²=(2m−1)/(6(m−1))≥1/3, so for any a,b
  E(a+Ub)² ≥ a²(1−(EU)²/EU²) ≥ a²/4
by completing square in b; also holds m=1 with stronger coefficient1. Thus for random order T, each v's expected squared imbalance≥a_v²/4. Binary entropy deficit satisfies
  1−h(p)≥(2/ln2)(p−1/2)²,
via h''(p)=−1/(ln2 p(1−p))≤−4/ln2 and continuity endpoints. Every v∈T has i−1≥|S|≥1 and ≤n, hence its entropy deficit contribution ≥2/(n ln2) times squared imbalance. Other vertices contribute nonnegatively. Taking expectation over permutations of T and then maximum over all permutations,
  D_*≥(1/(2n ln2))∑_{v∈T} a_v² ≥ D²/(2 n m ln2) ≥ D²/(2n² ln2).
Here Cauchy uses |∑ a_v|=D. As D≥(M−n/2)_+/7, and (x−y)_+²≥x²/2−y² for x,y≥0, we get D_*≥c δ² n²−O(1). Combining §2 gives lower deficit. This argument is robust to within-T degree cancellation; averaging quadratic rank rather than assuming all T contributions share sign is essential.

## 7 Strong cut-deficit upper bound for finite graphs
Fix arbitrary permutation and define a_v=∑_{u predecessor v}B_vu =d_i−(i−1)/2 (no diagonal). Entropy concavity on each half gives h(p)≥2 min(p,1−p), so (i−1)(1−h)≤2 |a_v|. Thus D_σ≤2∑_v|a_v|.

Let η=max(δ,1/n). Choose ε_v=sgn a_v. Decompose all predecessor pairs dyadically by ordered vertex positions: split each interval into left and right halves of almost equal integer size, take cross pairs u left, v right, then recurse in each half. At level l parent blocks B_j, signed sum ∑_j∑_{u∈L_j,v∈R_j} ε_v B_vu. Choose independent signs ξ_j; row vector f_v=ε_v ξ_j on R_j, 0 otherwise, col vector g_u=ξ_j on L_j, 0 otherwise. Then level sum is expectation fᵀ B g, |f|,|g|≤1, so by signed cut ≤4M in absolute value (same proof as §5 discrete). Stop after L=ceil(log₂(1/η)) levels, using no split for singleton or empty intervals. Remaining within-bin pairs at most n times max block size /2, and max size≤ceil(n/2^L)≤η n+1≤2η n. Since |B_vu|=1/2, absolute remainder ≤η n²/2. Hence 
  ∑_v |a_v| ≤4M L+η n²/2,
  D_*≤8 δ n² L+η n²≤C η log(e/η)n².
This stronger rate is uniform over every ordering. The random-sign trick prevents exponential-in-level loss from individually estimating each rectangle. Finite small n handled since η≥1/n and all estimates valid. Combine §2. Thus finite FPT? No algorithmic complexity claim here; it is an exact asymptotic/statistical structural theorem.

For graphons, the finite inequalities transfer by approximating every graphon W by finite simple sampled graphs in cut distance (classical graphon sampling theorem, e.g. Lovász *Large Networks and Graph Limits*, AMS 2012). Indeed J continuity already established; norm to constant1/2 is relabeling-invariant and Lipschitz in cut distance. Divide finite bounds by n², let n→∞; η→δ. At δ=0 right side interpreted0. This yields Theorem B graphon inequalities. Alternatively direct graphon lower proof via fractional ordered partitions is possible but not needed. If ||W−1/2||□=0 then B has zero integral on all rectangles, so B=0 a.e. (product measure uniqueness or density simple rectangle functions), hence exact unique maximizer in cut space, not merely constant graphon a possible maximizer. Quasirandom equivalence is standard cut-norm definition; for other usual equivalences see Chung–Graham–Wilson, *Quasi-random graphs*, Combinatorica 9 (1989), 345–362.

## 8 Prior-derived corollary: large blow-up base and effective twin complexity
Source v2 Theorem6 already gives I_max(n)=n²/2+O(n log n). Thus any exact minimizer satisfies δ_G≤C sqrt(log(en)/n) by §6 and §2. This is stronger than merely δ→0. He exact WRS prior already proves homogeneous partition squared size bound and q≥Ω(n/log n) for all minimizers, so following is solely an independent consequence of graphon criterion, not new structural attribution.

For a homogeneous partition V=⊔_{i=1}^q V_i with complete/empty within each part and each between-pair bipartite relation, weights w_i=|V_i|/n>0. Let tilde B be block constant with entries C_ij/2, C_ij∈{−1,1} chosen by complete/empty relation; for singleton diagonal part choose either sign. It differs from B only on diagonal matrix entries, so |δ_tilde−δ_G|≤1/n. Independent Rademacher signs ε_j, for each row i X_i=∑ C_ij w_j ε_j has variance σ²=∑w_j² and fourth moment≤3σ⁴ (expand). Hölder E X²≤(E |X|)^{2/3}(E X⁴)^{1/3} hence E|X_i|≥σ/√3. Consequently some ε yields ∑w_i|X_i|≥σ/√3. Set row signs to match X_i. The normalized graphon signed bilinear form reaches ≥σ/(2√3), while absolute signed form ≤4δ_tilde. Thus 
  sqrt(∑w_i²) ≤ 8√3 (δ_G+1/n).
Since δ_G=O(sqrt(log n/n)) on optimal sequences, ∑ |V_i|²=O(n log n), and by Cauchy n²≤q ∑ |V_i|², q≥c n/log n. This handles arbitrary unequal sizes and mixtures of clique/independent classes, not just balanced independent blow-ups. It also implies max twin class O(sqrt(n logn)). He gives explicit sharper prior constants; no named-first claim. No assertion that all finite minimizers have nontrivial twins or exact base graph class. A stronger qualitative implication of graphon theorem: any sequence with bounded homogeneous partition complexity has likelihood exponentially larger on the n² scale than minimum, and even non-step nonquasirandom sequences fail. Any graph sequence asymptotically optimal in leading exponent must be quasirandom (not simply typical orderings balanced; extreme orderings control exponent).

## 9 Scope and next checks
This candidate answers a distinct asymptotic characterization stronger than a single bounded-base obstruction, and gives an exact functional for every graphon limit including constant densities other than 1/2. It does NOT determine finite argmin for n≥19, second-order exponents, maximum likelihood (He exact related result), exact likelihood #P question, or general kernel entropy in v2 Problem28. All new statements are mathematical, no empirical or implementation claims. Independent cold reviewers should verify (i) Eq2 and signs of likelihood bound; (ii) coupling atomlessness/independence and modulus; (iii) Cauchy rank cancellation coefficient; (iv) signed cut dyadic truncation on finite and graphon levels; (v) correct cut-distance equivalence and prior scope. No priority assertion absent external checks. 
