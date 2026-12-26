# Full high-premium two-sided flexibility dominance by a strict random-matching balancing theorem

Research manuscript, December 26, 2026. Independently internally audited; priority provisional. No empirical or commercial performance claim.

## 1. Exact source question and result

Taha Ameen, Flore Sentenac, Sophie H. Yu, *Flexibility allocation in random bipartite matching markets: exact matching rates and dominance regimes*, arXiv:2604.02295v2 (28 May 2026), https://arxiv.org/pdf/2604.02295v2. Direct source §1.1.2, printed p.6, Theorems 4–5: for fixed B∈(0,1), α>0 and sufficiently large flexibility rate α_f, they prove balanced beats one-sided for all α if B≥B*=2−2e/3, and for sufficiently small or large α if B<B*. They explicitly leave the intermediate α comparison open for B<B*. Their Theorem 1 and Corollary 1 give exact finite-parameter limit formulas for all allocations; their Propositions 3–4 give the high-α_f limiting formulas for the one-sided and balanced allocations, credited here. Their source model extends the original work *Two-Sided Flexibility in Platforms*, arXiv:2404.04709, whose printed p.34 explicitly asks whether either fully one-sided or balanced allocation is optimal at arbitrary parameters. We do not resolve that finite-parameter global question. We establish the complete high-flexibility-rate comparison and global balanced optimality in the high-premium limit.

The model has n left and n right nodes. Independently, each left node is flexible with probability b_L, each right with b_R, subject to fixed B=b_L+b_R∈(0,1). Edges independent conditional on types, with regular–regular probability 2α/n, regular–flexible (α+α_f)/n and flexible–flexible 2α_f/n. Write η(b_L,b_R;α,α_f)=lim_n E[ν(G_n)]/n, where ν is maximum matching size; existence for every fixed set of parameters is the credited Theorem 1 of Ameen–Sentenac–Yu (ASY).

Theorem. Let α>0 and B∈(0,1). Put c=2α, a=1−b_L, b=1−b_R. Define μ(a,b;c) as the n-normalized asymptotic matching rate of the homogeneous random bipartite graph with respective part sizes floor(an) and floor(bn) and edge probability c/n (existence shown below using ASY's Theorem 1). Then:

(i) For every fixed allocation,
   η_∞(b_L,b_R;α):=lim_(α_f→∞) η(b_L,b_R;α,α_f)
      = min{1,B+μ(a,b;c)}.                                      (1)
An explicit expression for μ is
   μ(a,b;c)=a+b−max_(0≤y≤1)[a exp(−c b y)+b y(1−ln y)],           (2)
using y(1−ln y)=0 at y=0. Thus formula (1) gives all-allocation high-premium limit, recovering credited ASY Propositions 3–4 in their two cases.

(ii) At fixed a+b∈(0,2], μ(a,b;c) increases under balancing the part sizes within [0,1]. Every strictly imbalanced fixed pair a≠b has strictly smaller μ than the balanced pair. Therefore the balanced allocation b_L=b_R=B/2 globally maximizes η_∞ at fixed B. The final cap at 1 can create ties, so strict uniqueness of the capped optimum is not asserted.

(iii) In particular
   η_∞(B/2,B/2;α)>η_∞(B,0;α)                                  (3)
for every B∈(0,1) and α>0, including the intermediate α regime left open by ASY. Accordingly for each such α,B there exists finite α_f^*(α,B) such that
   η(B/2,B/2;α,α_f)>η(B,0;α,α_f) for all α_f≥α_f^*(α,B).
A quantitative sufficient threshold is given in Section 5. Thus the missing high-premium dominance comparison is settled; no claim that balanced is globally optimal at finite α_f.

The proof relies on an independent structural result for homogeneous random bipartite matching, with a strict balancing bound from augmenting paths. Classical Berge augmentation is the deterministic ingredient. The original source already motivates flexible-to-regular two-stage matching; the new contribution is the rigorous all-allocation limiting reduction, strict balancing and full comparison without restricting α or B to special ranges.

## 2. A finite homogeneous random matching balancing theorem

Let H_(u,v,p) be the graph with u left and v right vertices, with each edge independently Bernoulli(p), 0<p<1, and T(u,v)=Eν(H_(u,v,p)). Consider integer u,v≥0 with v≥u+1. Then
  T(u+1,v−1)−T(u,v)
     ≥ (1−p)^u [1−(1−p(1−p)^u)^(v−u−1)].                      (4)
In particular this difference is nonnegative and strictly positive whenever v≥u+2. This yields an exact finite expectation monotonicity under balancing both sides; no asymptotic approximation.

We prove the deterministic facts first. For a bipartite graph H, call a vertex *exposable* if some maximum matching leaves it unmatched. Define L_0(H),R_0(H) to be the respective exposable sets. A vertex outside its exposable set is indispensable (matched in every maximum matching). Adding a single vertex z on the right with arbitrary incident edges has these effects:

(a) Every old exposable right vertex remains exposable. If the rank (maximum matching size) does not increase, an old maximum leaving that vertex unmatched is still maximum. If rank increases by one, an augmenting path relative to that old maximum exists in the enlarged graph. It must use z because the old maximum has no augmenting path in the old graph. The new vertex z is unmatched in the old maximum, so it is an endpoint of every such augmenting path, not an internal vertex. The other endpoint is a left vertex, so a specified old unmatched right vertex is neither endpoint and cannot occur internally (unmatched vertices cannot be interior to an alternating augmenting path). Augmentation thus leaves it unmatched in the new maximum.

(b) No previously indispensable left vertex becomes exposable. Suppose old rank m, and v indispensable. If enlarged rank is m+1 and a new maximum leaves v unmatched, it must use z; removing the new edge gives an old maximum still omitting v, contradiction. If rank stays m and a new maximum leaves v unmatched, it must use z, matched to w≠v (otherwise already an old maximum). Since rank stays m, every neighbor of z must be indispensable in H: if some neighbor were exposable, an old maximum leaving it free could be enlarged by that new edge. In particular w is indispensable. Remove the edge z–w from the new maximum; this leaves an old matching of size m−1 omitting both indispensable vertices v,w on the left. But Berge's augmenting-path theorem allows it to be augmented to size m, with every previously matched vertex still matched; only one additional left vertex can become matched in the augmentation, impossible since both v and w must be matched in any maximum. This proves (b).

(c) If z is isolated it is itself exposable, and every subsequently added right vertex preserves its exposability by (a).

Thus for a sequence of added right vertices, right exposable cardinality never decreases and gains at least the number of isolated additions, whereas left exposable cardinality never increases.

Another deterministic/probabilistic fact: from any fixed H, adding a new left vertex with independent Bernoulli(p) edges to existing right vertices increases maximum matching size by one if and only if it connects to at least one exposable right vertex. Sufficiency follows by using an old maximum omitting that neighbor. Conversely, if rank increases by one, a new maximum uses the new vertex, and removing its edge leaves an old maximum omitting that neighbor. The conditional mean increment therefore equals 1−(1−p)^|R_0(H)|. The analogous formula holds for adding a right vertex with |L_0(H)|.

Now couple the square H^(0)=H_(u,u,p) with base H=H_(u,v−1,p) by adding d=v−u−1≥0 right vertices with independently sampled Bernoulli(p) edges. The old square is symmetric under exchange of sides, so the random variables |R_0(H^(0))| and |L_0(H^(0))| have identical laws. Among the d added vertices let I count those isolated from all u left vertices. I~Bin(d,(1−p)^u), independent of H^(0). By (a)–(c),
   |R_0(H)|≥|R_0(H^(0))|+I,   |L_0(H)|≤|L_0(H^(0))|.
The expected matching size difference in (4) is the difference in expected increments from this common base, adding left versus right. Set f(j)=1−(1−p)^j increasing. Then this difference is
   E[f(|R_0(H)|)−f(|L_0(H)|)]
   ≥E[f(|R_0(H^(0))|+I)−f(|L_0(H^(0))|)]
   =E[(1−p)^|R_0(H^(0))|]·[1−E(1−p)^I]
   ≥(1−p)^u [1−(1−p(1−p)^u)^d].
Here we used symmetry for the equality, independence of I and the square, and |R_0(H^(0))|≤u. This proves (4), including u=0 and d=0.

## 3. Existence, expression, and strict asymptotic balancing of regular matching rate

For a,b∈[0,1], c>0 define μ(a,b;c) as above. Apply ASY's Theorem 1 to n×n graph with independent active/inert types, probabilities a,b of active on each side and connection matrix [[c,0],[0,0]]. Its active graph is the homogeneous regular graph with random Bin(n,a),Bin(n,b) part sizes; inert vertices have no edges. The theorem permits any 2×2 nonnegative connection matrix: its §2 explicitly handles zero mean degree by small positive perturbations and bounding expected normalized lost matches by normalized added edges. By using a common n×n i.i.d. Bernoulli(c/n) edge array and active sizes in initial labeled segments (valid conditional on sizes by exchangeability), the expected absolute difference in match counts between random and floor(an),floor(bn) part sizes is at most E|Bin(n,a)−floor(an)|+E|Bin(n,b)−floor(bn)|=O(√n). This follows because adding/deleting one vertex changes maximum matching size by at most one. Thus the ASY matching limit in probability and expectation transfers to deterministic-size graphs. In particular μ exists and the random-size regular subgraph matching size divided by n converges in probability to μ.

Plugging the degenerate matrix into ASY Eq2 gives their objective, after y=exp(−cat_1),
    F(y)=a exp(−c b y)+b y(1−ln y)+1−a−b, y∈[exp(−ca),1].
Their Eq1 gives μ=1−max F as claimed, initially over this interval. The derivative of the bracket at 0<y<exp(−ca) is
   −acb exp(−c b y)−b ln y ≥ −acb −b ln y >0
if b>0, so extending to [0,1] does not increase maximum. For b=0 the bracket is constant a and μ=0; for a=0 the formula directly gives μ=0 as well. This proves (2) and does not claim a new general variational theorem.

Let a≤b, Δ=b−a>0, with both ≤1. In H_(floor(an),floor(bn),c/n), balance until the respective sizes differ by at most one. For all sufficiently large n, during the first floor(Δn/4) balancing swaps, u≤n and d=v−u−1≥Δn/2−O(1). Inequality (4) applies with fixed p_n=c/n. Since (1−p_n)^u≥(1−p_n)^n, it bounds every such size increment below by
 (1−c/n)^n [1−(1−(c/n)(1−c/n)^n)^(Δ n/2−O(1))].
Taking the liminf after summing these swaps, normalizing by n, and using nonnegativity of all remaining swaps proves the strict quantitative gap
 μ((a+b)/2,(a+b)/2;c)−μ(a,b;c)
   ≥ K(c,Δ):=(Δ/4)e^(−c)[1−exp(−cΔ e^(−c)/2)]>0.              (5)
Rounding of the final balanced sizes affects at most two vertices, hence vanishes after normalization. The same balancing steps for any two fixed unequal imbalances at a common sum give monotonicity under balancing (the part labels are symmetric). This proves (ii) for μ and supplies the strict OS-vs-balanced gap with Δ=B. Note that p_n can exceed one for very small n if c large; only n>c is used for the limit.

## 4. Exact high-premium limit by two-stage matching

In the ASY graph, let F_L,F_R be the numbers of flexible left/right nodes and f=F_L+F_R. Since B<1, f≤n with probability tending to one, and f/n→B in probability. Let M be the matching number of the regular–regular subgraph; by Section 3, M/n→μ(a,b;c) in probability.

Deterministic upper bound: in any matching, edges incident to at least one flexible node number at most f, while remaining edges form a regular matching; total size at most n. Thus ν(G)≤min(n,M+f).

For lower bound work on f≤n. Fix a matching of size M in the regular graph by a deterministic tie rule based only on regular edges and types, and retain exactly M'=min(M,n−f) edges. The unmatched regular left cardinality n−F_L−M' is at least F_R; the unmatched regular right cardinality n−F_R−M' is at least F_L. Match the flexible right nodes to those residual regular left nodes, and flexible left to residual regular right, in two disjoint bipartite graphs. Conditional on types and regular graph, their edges remain independent Bernoulli((α+α_f)/n). For a fixed δ>0 and n large, either such mixed graph has a maximum matching missing fewer than ceil(δn) of its flexible vertices, or it contains an empty submatrix between ≥ceil(δn) unmatched flexible and ≥ceil(δn) unmatched regular vertices. This follows just from maximality and cardinality of its regular side at least flexible side. If either side is smaller than ceil(δn), the failure event is impossible.

For fixed parameters, a union bound over subsets in the two vertex sides (each at most n) bounds the empty-submatrix probability in each graph by
  4^n exp(−(α+α_f) δ² n).
Therefore if α+α_f>log(4)/δ², both mixed matchings together lose at most 2ceil(δn) flexible vertices with probability tending to one (uniform conditional bound). The union of all three matchings has size at least
   M'+f−2ceil(δn)
   = min(n,M+f)−2ceil(δn).
This constructs the promised lower bound directly; no flexible–flexible edges needed. On f>n we need only nonnegativity, since its probability tends to zero.

Since all normalized cardinalities lie in [0,1], expectations obey the limiting sandwich, for every δ>0 and sufficiently large fixed α_f,
   min(1,B+μ)−2δ ≤ η(b_L,b_R;α,α_f) ≤ min(1,B+μ).             (6)
For each δ, n→∞ precedes α_f→∞. Let δ→0 to obtain (1), including independent limit existence. Since bound in (6) depends on B and α_f only through generalized constants and holds for all fixed allocations, balanced global optimality for η_∞ follows from monotonicity of μ and the cutoff min(1,·). We do not infer balanced finite-premium global optimality from this uniform error or from strict μ for fixed positive imbalance.

In particular our formula (1) for all allocations reduces under (2) to
  η_∞=1−max(0,max_(0≤y≤1)[a e^(−c b y)+b y(1−ln y)−1]).
At OS take a=1−B,b=1; at TS take both a=b=1−B/2. These agree exactly with credited ASY Propositions 3–4 (OS maximum always positive). The new all-allocation formula is accompanied by explicit finite-premium approximation (6).

## 5. Strict dominance and quantitative threshold

Write μ_OS=μ(1−B,1;c), μ_TS=μ(1−B/2,1−B/2;c). By (5),
   μ_TS−μ_OS ≥ K(c,B)>0.
Also each isolated regular left node of the OS graph is necessarily unmatched in its regular matching. There are (1−B)n+O(1) such left vertices overall; each is isolated with probability (1−c/n)^n. Taking expectations and limits, μ_OS≤(1−B)(1−e^(−c)). Hence the one-sided capped rate is strictly below 1:
  η∞_OS=B+μ_OS≤1−(1−B)e^(−c)<1.
The balanced capped rate exceeds it by at least
   D(c,B):=min{K(c,B),(1−B)e^(−c)}>0.                          (7)
This follows simply by subtracting from min(1,B+μ_TS) the uncapped OS value B+μ_OS. Therefore (3) holds for every α>0, B∈(0,1).

Set δ=D/4. Any α_f≥α satisfying α+α_f>(log4)/δ² (e.g. α_f≥α+1+(log4)/δ²) ensures from (6)
   η_TS−η_OS ≥ η∞_TS−2δ−η∞_OS ≥ D/2>0.
This explicit finite threshold is merely sufficient and not intended sharp. It completes the exact missing high-rate comparison in ASY for all α,B; the full finite-premium phase diagram remains open. For α=0 regular matching is zero, η_∞=B for every allocation by the same high-premium construction, so no strict claim in that excluded regime. For B=1 the finite-premium endpoint theorem remains credited to ASY; our strict proof assumes B<1 and appropriately loses its positive margin as B→1.

## 6. Independent sanity checks and priority

Finite exact exhaustive checks performed in JavaScript: for every graph on part sizes a=1,…,3, b=0,…,3, enumerated every possible neighborhood of one added right vertex and computed maximum matching sizes by subset DP and exposability by vertex deletion; all 5,050 extensions satisfied both deterministic exposability inclusions and isolated-new-vertex condition. For every total number of vertices 2,…,8, all balancing transfers with imbalance≥2 and edge probability in {1/2,1/3,2/3}, enumerated complete labeled edge sets and accumulated exact integer probability numerators over common denominator, all 48 comparisons matched monotonic expected matching. These are only supplementary checks, not the universal proofs.

Direct source identity and open gap confirmed from arXiv:2604.02295v2 §§1.1.2, 3.2, Appendix C and arXiv:2404.04709 p34. ASY Theorem1 explicitly allows arbitrary C, and §2 addresses degenerate matrices. Original source's flexible-to-regular matching intuition and its results for special parameters, ASY's prior high-premium formulas and theorems, as well as classical Berge augmentation are credited. Conventional searches 26 December 2026 for exact source title/authors, high-premium balanced dominance with all budgets, random bipartite expected matching balancing sizes, and the explicit intermediate-α missing range yielded source, later seminar abstracts, and separate spatial allocation results but no exact matching theorem. Specialist prior art not exhaustively checked; priority provisional, no first proof claim. This result gives a mathematically complete answer to the high-premium parameter gap, not the harder original conjecture for all finite rates.