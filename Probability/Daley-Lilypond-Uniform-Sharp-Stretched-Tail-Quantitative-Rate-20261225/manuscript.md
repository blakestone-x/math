# A sharp uniform stretched-exponential tail for Poisson lilypond grains and a quantitative spherical high-dimensional rate

Internally reviewed candidate companion, December 25, 2026. Two independent mathematical cold audits passed: `Daley-Lilypond-Sharp-Uniform-Tail-Quantitative-Rate-Director-Independent-Cold-Audit-20261225.md` and `Daley-Lilypond-Uniform-Stretched-Exponential-Tail-Quantitative-Wasserstein-Independent-Recovery4-Cold-Audit-20261225.md`. No human expert review, peer review, or Lean certificate is asserted. **The limiting high-dimensional law, ODE constant and all positive moment convergence were already obtained in our December 24 research manuscript** [1], and the aligned-cube extension in [2]. The current result strengthens their dimension-uniform arbitrary polynomial tail bound to a stretched-exponential one (in fact for all common norm-ball shapes), proves the exponent is best possible for a dimension-uniform bound, and obtains a rate for the already-known spherical limit. No duplicate claim to resolving Daley's qualitative question. The earlier independent rediscovery is archived separately, not to be published as new.

## 1. Exact statements and setup

Let K be the closed unit ball of an arbitrary norm ||·|| on R^d, with b=vol(K)>0. At the points x of a unit-intensity homogeneous Poisson process grow common homothetic grains x+R_x K at equal speed until touch, then keep each stopped. For the Palm process (adjoin origin 0), define T_{d,K}=2^d b R_0^d. The radius characterization is

    R_x+R_y≤||x−y|| (x≠y), and
    each x touches a y with R_y≤R_x.                       (1)

For Euclidean balls these are classical lilypond properties [3]. They extend to any common norm because x+rK and y+sK have disjoint interiors exactly when ||x−y||≥r+s: this follows from convexity and symmetry of K giving rK+sK=(r+s)K and the triangle inequality, including equality by the segment between centers. We give below a direct existence/uniqueness argument under the usual Poisson no-descending-chain condition for all common norm balls.

**Theorem 1 (uniform sharp tail order).** There are absolute constants C,c>0, independent of d and norm, such that

    P(T_{d,K}>t)≤C exp(−c √t),  all d≥1,t≥0.              (2)

The exponent 1/2 is **optimal uniformly in dimension and norm**: for any β>1/2 there cannot be absolute positive c,C with P(T_{d,K}>t)≤C exp(−c t^β) for every d,K,t. This latter assertion is not a lower-tail claim for every fixed dimension or every norm.

Let T be the spherical high-dimensional limit from [1], with survival S(t)=exp(−√t A(√t)), A(0)=0, A'(x)=exp(−xA(x)). Let T_{d,2}=T_{d,B_2^d}. For each fixed p≥1, let W_p be the ordinary Wasserstein distance for real-valued variables.

**Theorem 2 (quantitative spherical limit).** For each fixed p≥1,

    W_p(Law(T_{d,2}),Law(T)) = O_p((log d)^6/d).

For each fixed real p>0, E T_{d,2}^p = E T^p+O_p((log d)^6/d). In particular the already established occupied fraction asymptotic admits the quantitative version

    2^d ω_d = C_* + O((log d)^6/d), C_*=E T,

where C_*≈1.98091 was obtained in [1] (exploratory numerical constant). No claim of an optimal rate or a high-dimensional limit for arbitrary norms. The aligned-cube limit is prior [2], but Theorem 2 as stated uses the exact Euclidean coupling [4] and concerns spheres only.

## 2. Norm-ball deterministic recursion

Let z_{xy}=b||x−y||^d. As in classical lilypond, (1) implies

    R_x=inf_{y≠x}max(||x−y||/2, ||x−y||−R_y).

Every term is at least R_x by hard core; smaller touching neighbor attains equality. In T variables and for v>0 define

    Ψ_d(v,u)=(2v^{1/d}−min(u,v)^{1/d})^d.
    T_x∧t=min(t,min_{y:z_xy<t} Ψ_d(z_xy,T_y∧z_xy)).       (3)

An empty minimum is ignored. Only strictly smaller weights are needed at each recursive step and all cutoffs are positive.

Conversely this recursion defines positive finite values on a Poisson norm metric configuration, giving the standard characterization. Indeed under the Palm process the expected number of simple descending k-edge paths starting below t is at most t^k/k!: apply multivariate Mecke and sequential displacements; normalized radial Lebesgue volume coordinate b||h||^d has exact measure dv for v>0 by norm homogeneity. Therefore there are almost surely no arbitrarily long simple descending paths below fixed t. For simultaneous all vertices and rational t this follows under the Palm distribution and Mecke on countable bounded windows; in the Palm configuration with added origin the same event holds: descending paths not through the added origin are from original points, and any infinite strict decreasing path containing it would have a suffix in the original configuration. Alternatively for each fixed vertex the path recursion is finite from local finiteness, no infinite descending path; any repeated vertex can be loop-erased preserving strict descent as its adjacent retained edges have the original decreasing order. Reachable set lies in a bounded-depth finite-branching graph, and strict descent never repeats an edge. Thus recursive computation finite for all fixed cutoffs. For any vertex of the infinite configuration, consistency upon enlarging a cutoff follows from (3) because terms v≥t cannot reduce threshold t. This defines T_x as increasing limit over rational cutoffs, positive since bounded below by minimum positive neighboring edge weight when t exceeds that weight. It is finite because any nearest neighbor y has a positive clipped T_y∧z_xy, giving finite Ψ_d bound (and at most 2^d z_xy). The exact untruncated recurrence follows from consistent cutoffs. Its radius version implies (1): if R_x≥R_y and their sum exceeded distance ℓ, then R_x>ℓ/2 and R_x>ℓ−R_y, contradicting recurrence. Minimum is attained in a finite local set since all candidate edges of length≤2R_x+1 are finite; a minimizing y has max(ℓ/2,ℓ−R_y)=R_x. If ℓ−R_y attains maximum, contact holds and R_y≤R_x; if ℓ/2 attains maximum then hard core and ℓ−R_y≤R_x force R_y=R_x. Thus characteristic conditions hold. Uniqueness follows directly since any solution obeys clipped recursion, whose dependencies terminate. This produces the common-norm lilypond radius model, including non-strictly-convex norm balls (symmetric convex K). It is stationary by uniqueness and equivariant construction. For the Palm origin tail proof below only (1) is needed.

## 3. Uniform isolation tail (new bound)

Fix a∈(0,1/4), let r_a=(a/b)^{1/d}. Use the connection graph on the ordinary PPP, joining iff ||x−y||≤r_a. This graph has connection-ball volume a. For t≥a define the bounded annulus U_t={y:a<b||y||^d≤√(at)}, of Lebesgue volume V=√(at)−a. If a point y in this annulus is isolated in that graph, then even upon adjoining the Palm origin its nearest-neighbor norm distance is ≥r_a. Its grain radius therefore at least r_a/2 (by contacting a smaller grain). By nonoverlap with origin, R_0≤||y||−r_a/2. For v=b||y||^d≤√(at), AM–GM gives

    2v^{1/d}−t^{1/d}≤(v²/t)^{1/d}≤a^{1/d},

so R_0≤t^{1/d}/(2b^{1/d}), i.e. T_{d,K}≤t. Hence no isolated points in U_t whenever T_{d,K}>t.

We claim for any bounded deterministic Borel U with volume V and unit-intensity PPP, its connection graph with ball volume a has

    P(no isolated point in U)≤C_a exp(−c_a V).            (4)

The constants depend only on a, not dimension, norm or region. Explore components in full, choosing successive seeds from PPP points of U not already discovered. The sequence is constructed by revealing previously unqueried PPP regions only. After every complete component, the neighbor ball of every discovered point has been fully queried. To choose the next seed, scan the unqueried portion of U in increasing first coordinate, revealing the empty scanned region up to first point if any, or declaring exhaustion otherwise. Independent increments at the first-arrival stopping point preserve the PPP law in the remaining unqueried portion: conditional on previous queries, the scan is a first arrival of a Poisson process with cumulative-volume parameter (there are almost surely no tied point coordinates). The same property applies to successive ball exposures, whose regions are measurable from previously observed points and not from their unrevealed contents. More explicitly at each finite step, conditional on the history the remaining process is PPP restricted to the unqueried region; reading the contents of a history-measurable subset preserves that assertion on its complement. Scan step follows from the one-dimensional Poisson independent-increments property under cumulative volume and disintegration of the mark position. Induction and almost sure termination of each component then give the assertion at each next seed.

A new seed has no known point within r_a, since all neighborhoods of prior components were examined. Given history and existence of seed, its unqueried neighbor region has volume≤a and contains fresh PPP. Thus conditional isolation probability at least e^{-a}. Explore its entire component by repeatedly exposing each newly found point's unqueried neighbor ball. At every step conditional new discovered count is Poisson with mean ≤a. Couple by supplying an independent supplemental Poisson count of complementary mean to give iid Pois(a) children, creating dummy offspring independently for supplemented children. The size of each actual component, conditionally on its seed and past, is dominated by total progeny H of one-ancestor Galton–Watson with Pois(a) offspring. This also proves termination almost surely. There are fixed z>1,M>1 with E z^H≤M: choose M close enough to1 and z>1 so z exp(a(M−1))≤M (because derivative of log M−a(M−1) at1 is positive); the finite-generation total progeny pgf stays below M recursively, then monotone convergence. Constants depend only on a. No kissing number or geometric pair-correlation estimate.

Choose L=ceil(c_0 V) with c_0 sufficiently small. If at least L seeds and no isolated point in U, first L seeds are nonisolated, probability ≤(1−e^{-a})^L by iterative conditional bounds (counting exhaustion as failure to have L seeds). Otherwise if fewer L seeds and N(U)≥V/2, all U points must be in the discovered components; pad absent components of size0 and their total first-L size is ≥V/2. Conditional moment bound iterated gives probability ≤z^{-V/2} M^L≤C exp(−(log z)V/4) for c_0≤log z/(4 log M). Poisson count lower tail P(N(U)<V/2)≤exp(−c'V) by elementary Chernoff. This proves (4), also at small V after a constant enlargement. Applying to U_t with V∼√(at) proves (2). In fact (2) gives a dimension- and norm-uniform positive exponential moment for √T_{d,K}.

Uniform optimality follows immediately from the earlier spherical limiting law [1]: A'=exp(−xA), A(0)=0, A(1)>0, A(x) increasing, and A'(x)≤exp(−A(1)x) for x≥1, so A∞ exists in (0,∞). Thus S(t)≥exp(−A∞√t) for every t. If a universal upper bound with exponent β>1/2 held, passing to d→∞ at each fixed t (the limit law continuous) would give exp(−A∞√t)≤C exp(−c t^β) for all t, impossible as t→∞. This proves exact optimal exponent for a uniform family bound, not a pointwise lower bound in each d.

## 4. Quantitative coupling and log-coordinate recursion error

We use the earlier spherical PWIT limit [1], and the full weighted descending-path coupling of Holroyd–Martin–Peres [4], Prop4.1. For U≥1 and d>C U their Palm Euclidean process and PWIT descending neighborhood below U couple with identical paths and exact normalized-volume edge values, failure probability at most exp(−c U), with c,C absolute. The exact clipped rule (3) is evaluated on this same tree on the coupled event. A shorter continuation back to an ancestor would give two distinct simple descending paths to current vertex by taking shortcut directly from ancestor, impossible on this event. Thus no cyclic ambiguity. The corresponding limit computation uses Ψ∞(v,u)=v²/min(u,v). This is just the known PWIT limiting law [1]; our new task is control the error with U increasing.

For a fixed positive U, let N be the count of vertices in the PWIT descending subtree starting below U. By iterated rate-one Poisson intensity, mean count of length k paths is U^k/k!, hence E N=e^U. The probability of any path of length k is at most U^k/k!≤(eU/k)^k. Taking k=ceil(4eU) bounds the probability that the tree depth ≥k by e^{-c_1 U}. The expected number of paths whose final edge is <a_0 (0<a_0≤U) is at most sum_{k≥1} a_0 U^{k−1}/(k−1)!=a_0 e^U, by integrating final edge bound and dropping its constraint relative to previous edges. Thus with a_0=e^{-3U}, probability any descending-tree edge below a_0 at most e^{-2U}. Inherited cutoff at root U and all edges on the remaining good tree belong to [a_0,U]; every computed scalar clipped value likewise belongs to [a_0,U], being ≥min of inherited threshold and available edges and ≤threshold.

Put f(s)=log(2−e^{-s}), s≥0. Then f(0)=0,f'(0)=1, 0≤f'(s)≤1, |f''(s)|≤2. Consequently for positive u,v,

    log Ψ_d(v,u) = log v + d f((log v−log u)_+/d),
    log Ψ∞(v,u) = log v +(log v−log u)_+.

Both functions are 1-Lipschitz in log u for fixed v. Their difference at equal u is at most (log v−log u)_+²/d by Taylor with bounded second derivative. On the good tree this is O(U²/d) uniformly. Internal recursion takes minima, equivalently minima of logs, which are 1-Lipschitz in sup norm of input log values. Equal leaf thresholds have zero error. Induction up depth≤ceil(4eU) therefore bounds the root log difference between Ψ_d and Ψ∞ evaluations by ε_U=C U³/d. On the exact coupling and good tree,

    |log(T_{d,2}∧U) − log(T∧U)|≤ε_U.                    (5)

Bad probability at most C exp(−c U), for d>C U. The same coupling uses complete Euclidean model and PWIT; their untruncated variables can be regarded on that probability space, sampling any remaining information as in [4]. No claim about independent residual tails needed.

Take U=B_p (log d)², d large, where B_p constant sufficiently large depending on p and uniform tail constants. Then ε_U=O_p(log^6 d/d)→0, while bad probability is superpolynomial small. Both T_{d,2} and T satisfy the uniform stretched-exponential upper tail (for T also by its explicit law or passage to limit). For each p>0, E[Y^p 1_{Y>U}]≤C_p(1+U^{p+1})e^{-c'√U} for either Y=T_{d,2},T, by tail integration (any sufficient polynomial prefactor is harmless). Choose B_p large enough that these terms are O(d^{-2p-2}); all moments uniformly bounded by (2).

On the good event, the log bound gives
   |(T_{d,2}∧U)^p−(T∧U)^p| ≤ C_p ε_U (T∧U)^p,
and |(T_{d,2}∧U)−(T∧U)|^p ≤ C_p ε_U^p (T∧U)^p.
On the bad event each power difference is at most 2U^p. Taking expectations and adding the negligible clipping tails proves moment error O_p(ε_U). For p≥1 the same bounds on absolute difference to power p, and the L^p triangle inequality for clipping tails, give the stated W_p=O_p(ε_U) using this explicit coupling. This completes Theorem 2. The rate exponent and logarithmic power are only upper estimates; no sharp rate claim.

## 5. Priority and references

[1] Blake Stone (AI-assisted candidate), *The high-dimensional limit of the Poisson lilypond grain volume*, December 24, 2026, earlier internally dual-reviewed research, immutable source snapshot https://github.com/blakestone-x/math/tree/42f44393e48276fbd05bedd46d2bb99e338ea50c/Probability/Daley-2003-Poisson-Lilypond-High-Dimension-Exact-Standardized-Grain-Limit-20261224 . Exact prior theorem gives distribution and all positive moments via dimension-uniform arbitrary polynomial tail / finite witness forests, ODE and E T≈1.98091. We expressly do **not** re-claim that law, numerical value, Daley question resolution, or qualitative coverage asymptotic as new.

[2] *Daley's aligned-cube lilypond question: the same high-dimensional grain-volume law as for spheres*, December 24, 2026, immutable snapshot https://github.com/blakestone-x/math/tree/42f44393e48276fbd05bedd46d2bb99e338ea50c/Probability/Daley-2003-Aligned-Cube-Lilypond-High-Dimensional-PWIT-Universal-Law-20261224 . Prior aligned cubes and affine common parallelepiped limiting law and polynomial moment bound. Our tail-only norm extension does not assert limit universality for arbitrary shapes.

[3] G. Last and M. D. Penrose, *Percolation and limit theory for the Poisson lilypond model*, RSA 42 (2013),226–249, DOI10.1002/rsa.20410, arXiv:1008.0769. Hard-core/smaller neighbor characterization and descending-chain stopping sets prior. D. J. Daley and G. Last, *Descending chains, the lilypond model, and mutual-nearest-neighbour matching*, AAP37 (2005),604–628; D. J. Daley, D. Stoyan, H. Stoyan, *The volume fraction of a Poisson germ model with maximally non-overlapping spherical grains*, AAP31 (1999), DOI10.1239/aap/1029955194; Cotar–Volkov, *A note on the lilypond model*, AAP36(2004),325–339, DOI10.1239/aap/1086957574, regular-tree antecedent. All credited.

[4] A. E. Holroyd, J. B. Martin, Y. Peres, *Stable matchings in high dimensions via the Poisson-weighted infinite tree*, Annales IHP56 (2020), arXiv:1708.04519, https://arxiv.org/pdf/1708.04519 . Direct Prop4.1 lines942–964 states U≥1, d>cU and failure ≤e^{-αU}, exact volume weights and descending-path bijection. These quantitative constants are an existing dependency, not derived anew.

[5] Zixuan He, WRS-P002783-v1 Dec3 *The Lilypond coverage fraction for measurable sampling regions*, https://worldresearchstate.com/research/papers/WRS-P002783/v/1/ . Fixed-d region independence/window approximation. Earlier direct WRS lilypond gate identifies only this related work and targeted high-dimensional phrases found no matching law. Supplementary direct prior gate for exact stretched-exponential tail, dimension-uniform isolation method and quantitative log-power rate requested. Priority remains provisional and no formal or human review asserted.

The distinct results proposed are the new uniform tail with optimal uniform exponent, all common norm-ball applicability of this bound, and quantitative convergence of the previously known spherical law. No standalone duplication of [1] or [2].
