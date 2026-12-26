# The sharp vanishing algebraic connectivity of random semi-regular configuration graphs with degree-two vertices

## Abstract

Kolokolnikov's random semi-regular (RSR) configuration model is explicitly defined by uniform pairing of half-edges, with a fixed positive proportion of vertices of each of two degrees. For the case of smallest degree two, Main Result 2 of Entropy 26 (2024), 1014 predicts nonzero limiting algebraic connectivity from a formal spectral-density computation, and Challenge 1 asks for the distribution of this eigenvalue. We prove that the asserted positive limit is false for every fixed mixture of degree 2 and degree d≥3. The actual algebraic connectivity, conditioned on connectivity, has an exact leading asymptotic of order (log n)^−2. Unconditionally the same scaling has a two-point limiting law, with a zero atom whose weight is given by the prior configuration-model connectivity theorem. The normalized Laplacian has one half the leading constant. The approach combines the exact subdivision representation of the configuration model with pruning a random regular expander and a sharp Dirichlet bound on rare elongated tree regions.

## 1. Statements and source scope

Fix an integer d≥3 and a constant p∈(0,1). For each n take m_2 vertices of degree 2 and N vertices of degree d, where m_2+N=n, N/n→p, and dN is even. The exact RSR choice is m_2=floor((1−p)n), N=n−m_2, restricted to admissible even total degree subsequences. More generally the proof works under the stated proportion and parity assumptions. The configuration model G_n is the uniformly random pairing of all 2m_2+dN labelled half-edges. Parallel edges and loops are allowed, and a loop counts twice in vertex degree. The combinatorial Laplacian is defined by its edge energy

    E(f) = Σ_{edges uv} (f(u)−f(v))²,

including multiplicities and zero contributions from loops, and its second-smallest eigenvalue λ_2 has the variational characterization E(f)/Σ_v f(v)² for nonzero f with Σ_v f(v)=0. The normalized Laplacian gap λ_2^norm is defined analogously with vertex-degree weights in the denominator and in the zero-mean constraint.

Write

    ρ = 2(1−p)/(2(1−p)+dp) ∈ (0,1),
    L_n = log n / log(1/ρ),
    C = π² [log(1/ρ)]².

Here log is natural. The following statements are simultaneous, with all probabilities referring to the pairing model unless indicated otherwise.

**Theorem 1.** Conditional on G_n being connected,

    L_n² λ_2(G_n) → π²    in probability,
    L_n² λ_2^norm(G_n) → π²/2    in probability.               (1)

Moreover, for H_n the largest component of the unconditioned graph, the same convergences hold in probability for H_n. In particular λ_2(G_n)→0 in probability even conditional on connectivity; it does not tend to a positive constant.

**Theorem 2.** Unconditionally,

    (log n)² λ_2(G_n) →_d
       { C with probability sqrt(1−ρ),
         0 otherwise }.                                     (2)

For the normalized gap the same conclusion holds with atom C/2 in place of C. If G_n is conditioned to be simple (equivalently uniform among simple graphs with the prescribed labelled degree sequence), replace the probability of the positive atom by

    w_simple = sqrt(1−ρ) exp(ρ/2+ρ²/4).                       (3)

The conditional-on-connected constants in (1) are unchanged if simplicity is also required. The atom weights use Federico–van der Hofstad's connectivity theorems, explicitly credited. No sharp finer fluctuation law on the positive atom is claimed.

**Source comparison.** T. Kolokolnikov, *It Is Better to Be Semi-Regular When You Have a Low Degree*, arXiv:2112.14289 and Entropy 26 (2024), 1014, DOI 10.3390/e26121014, defines RSR by drawing uniformly two half-edge labels without replacement from the same bag repeatedly. In §1, immediately after Table of Main Result 2, the paper explicitly states that the degree-(2,3) RSR model at average degree 2+p has algebraic connectivity bounded away from zero as n→∞. Equations (7)–(8) give the corresponding proposed nonzero limit. This assertion is false for the very model defined there, even after imposing connectivity and/or simplicity. Section 3, Challenge 1 asks for the distribution of RSR algebraic connectivity and an explanation of multiple peaks, with degree-(2,6) as its numerical example. Theorems 1–2 provide the exact first-order scaled asymptotic distribution for every degree-(2,d) mixture, including that example. They do not describe the full finer fluctuations or every finite-n peak and do not address the minimum-degree≥3 RSR family. The distinct bipartite RSRB model is not being refuted. The simple even-degree subsequences already refute the asserted positive-limit Main Result 2.

## 2. Exact kernel and subdivision representation

Call the vertices of degree d kernel vertices. In a pairing, follow from any kernel stub along degree-two vertices until the next kernel stub. The walk cannot close into an isolated degree-two cycle because it began at a kernel vertex: every intervening degree-two vertex has its two stubs used by the walk, so a first repeat of an intervening vertex would require a third stub. Thus these paths pair the dN kernel stubs into a d-regular kernel multigraph K on N vertices, with e=dN/2 edges. The degree-two vertices not traversed form isolated cycles, including a self-loop for length 1 and a parallel-edge pair for length 2. The paths from kernel stub to kernel stub may have their endpoints at the same kernel vertex, yielding a loop of K.

Condition on the complete set and pairing of the isolated degree-two cycles, and let M be the number of remaining degree-two vertices. For any kernel perfect pairing and any weak composition

    (X_e)_{e∈E(K)},  X_e≥0,   Σ_e X_e=M,

there are exactly M! 2^M compatible pairings of the remaining stubs. Indeed orient each kernel edge by a fixed ordering of its two distinct labelled stubs, order the kernel edges deterministically, distribute the M distinct degree-two vertex labels in ordered lists of the prescribed lengths in M! ways, then decide which of each such vertex's two stubs faces the earlier endpoint (2^M choices). The ordered lists and stub orientations determine and are uniquely recoverable from the full pairing. This also works for a kernel loop because its two stubs are distinct. Consequently K is a uniformly random d-regular configuration-model multigraph, independent of the uniform weak composition of M into e boxes. Each kernel edge is replaced by a path of integer length

    ℓ_e=X_e+1.

In particular this representation holds conditional on the absence of isolated degree-two cycles, with M=m_2. In the unconditioned model, M=m_2−O_P(1) because Federico–van der Hofstad (arXiv:1603.03254v2, Theorem 2.2 and its proof) show that the complement of the largest component is tight in this degree regime and consists of isolated degree-two cycles with probability tending to one. Their hypotheses hold here: no zero or degree-one vertices, limiting degree-two fraction 1−p<1, bounded limiting mean and second moment. Alternatively, tightness of the isolated cycle vertices follows from their cycle counting argument. The kernel is connected with probability tending to one by its expansion property below. Thus with probability tending to one the giant is precisely the subdivided kernel.

All estimates below apply to every deterministic sequence M with M/n→1−p and N/n→p, and so also to the original conditional representations with random M=m_2−O_P(1). For explicit uniformity, they use only e,M proportional to n and the ratios below converging to ρ; convergence is uniform over M differing from m_2 by a fixed tight bound. If one conditions on connected G_n, no cycles occur and K is connected; any unconditional high-probability event for K and the composition then remains high-probability after conditioning on K connected, since the latter event has probability tending to one.

### Composition tail estimates

Put q_n=M/(M+e−1), so q_n→ρ. For distinct prescribed kernel edges and prescribed nonnegative integers a_i with total A, uniform weak composition gives

    P(X_{i}≥a_i for all i)
       = binom(M−A+e−1,e−1)/binom(M+e−1,e−1)
       = ∏_{j=0}^{A−1} (M−j)/(M+e−1−j) ≤ q_n^A.            (4)

When A>M the probability is zero, and for A=0 the product is one. The ratio is found by subtracting the prescribed amounts from the corresponding boxes. It follows for any prescribed k≥1 distinct edges, any integer s≥0, that

    P(Σ_{i=1}^k X_i ≥ s) ≤ binom(s+k−1,k−1) q_n^s.         (5)

Indeed if the sum is ≥s there are nonnegative integers a_i≤X_i summing to s, and the number of weak compositions of s into k boxes gives the union bound. For A=O(log n), the product in (4) equals q_n^A exp(O(A²/n)) by expanding the logarithms, since M,e both linear in n. This proves

    max_e ℓ_e / L_n →1    in probability.                     (6)

For the upper bound, use e q_n^{floor((1+δ)L_n)}→0 at fixed δ>0. For the lower bound count edges with X_e≥floor((1−δ)L_n); their mean is n^{δ+o(1)}→∞, and the two-edge joint probability equals the product of single-edge probabilities times 1+O(log² n/n) by (4) at A and 2A. The variance divided by the squared mean tends to zero. Using ℓ=X+1 makes no asymptotic difference. This argument uses the exact composition distribution, not an independence assumption for the lengths.

## 3. Constant edge expansion of the random kernel

We use the usual fact that for fixed d≥3 there is h0>0 such that the random d-regular pairing multigraph K satisfies, with probability tending to one,

    |∂_K U| ≥ h0 |U|    for 0<|U|≤N/2,                      (7)

where the edge boundary counts edges with one endpoint in U and one outside, with multiplicity. This is the classical random-regular expander property; we include a direct pairing proof to ensure the multigraph rather than just simple-graph claim.

Fix a subset of size m. If its boundary is less than h0 m then at least k=ceil((d−h0)m/2) disjoint pairs of its dm stubs are internal (choosing h0<d−2). If this k is infeasible the event is empty. For m≤δN with a sufficiently small fixed δ>0, the number of choices of k prescribed disjoint pairs is bounded by (dm)^{2k}/(2^k k!). A prescribed set of k pairs is present with probability 1/[(dN−1)(dN−3)…(dN−2k+1)]≤(dN−2k)^−k. As k≥(d−h0)m/2 and k≤dm/2, Stirling's lower bound k!≥(k/exp(1))^k gives a union bound for all subsets of size m,

    binom(N,m) (dm)^{2k}/(2^k k!) · (dN−2k)^−k
       ≤ [A (m/N)^η]^m,

for constants A depending only on d and an upper bound h0≤(d−2)/2, and η=(d−h0)/2−1≥(d−2)/4>0. To see this, for δ≤1/2 the factor preceding binom(N,m) is at most (B m/N)^k for B depending only on d, and for Bδ<1 use k≥(1+η)m, then binom(N,m)≤(exp(1)N/m)^m. Choose δ independent of h0 within the above range so Aδ^η≤1/2. Summing m≤δN tends to zero by splitting at m=√N: below this threshold the geometric factor base tends to zero, and above it the 1/2 bound gives an exponentially small sum.

For δN≤m≤N/2 we use the exact probability of precisely c cross pairs, including the parity feasibility restriction:

    P(|∂U|=c) =
      binom(dm,c) binom(d(N−m),c) c!
      (dm−c−1)!! (d(N−m)−c−1)!! / (dN−1)!!.               (8)

(The empty pairing count is (−1)!!=1.) This chooses the cross stubs, matches the two cross collections, then independently pairs each internal side. After multiplying by binom(N,m), the logarithm divided by N is a continuous function of α=m/N and β=c/N up to uniform O(log N/N), by Stirling's approximation and the convention 0log0=0. More explicitly use log j! = j log j−j+O(log(N+1)) for j≤dN, and log((j−1)!!)= (j/2)log j−j/2+O(log(N+1)) for even j≤dN (from j!/[2^{j/2}(j/2)!]). All coefficients of log N cancel because (8) counts a probability; the resulting expression is a linear combination of continuous functions xlog x in α,β and linear functions. At β=0 it equals (1−d/2)H(α), with H(α)=−α logα−(1−α)log(1−α), which is strictly negative bounded away from zero for α∈[δ,1/2]. Uniform continuity on the compact feasible domain implies it remains bounded above by a negative constant for 0≤β≤h0α if h0 is sufficiently small. This holds uniformly for parity-admissible terms even if c=0 itself is inadmissible, since the continuous expression is well-defined at β=0. Summing the O(N²) candidate m,c pairs yields o(1). This proves (7).

In particular K is connected with probability tending to one. We also use the elementary consequence of edge expansion that a bounded-degree graph F with |∂F U|≥h |U| for |U|≤|V(F)|/2 has a combinatorial Laplacian spectral gap at least h²/(2d) when its maximum degree is ≤d. This follows from the usual discrete Cheeger inequality, or by applying coarea and Cauchy–Schwarz to positive and negative parts after subtracting a median; no lower degree assumption needed. Loops contribute no energy or boundary. This classical inequality is used only up to a fixed positive constant.

## 4. Pruning a short-edge expander and isolating rare regions

Choose R=floor((log n)^{2/3}) and call a kernel edge long if ℓ_e>R, equivalently X_e≥R. Let K_short be K with the long edges deleted. By (4), the expected number of long edges is at most e q_n^R=o(n); Markov's inequality gives o_P(n). We now prove deterministic and probabilistic claims on events of probability tending to one.

### 4.1 Deterministic pruning

Starting with all kernel vertices, if the induced remaining short-edge graph contains a nonempty subset U of size at most half its vertex count with short-edge boundary less than (h0/4)|U|, remove such a subset. We may choose it connected in the induced short-edge graph: a disconnected subset decomposes into components with additive boundary and size, and at least one component violates the same inequality. Repeat until no such subset exists. Let W be the set of removed vertices and S its complement.

At any time the short-edge boundary in the original kernel of the accumulated removed set is at most (h0/4)|W|: each short edge crossing the boundary at that time was counted exactly once, when its removed endpoint's subset was deleted. Let b be the number of long edges in the full kernel. Hence

    |∂_K W| ≤ (h0/4)|W| + b.                                (9)

As long as |W|≤N/2, (7) implies |W|≤4b/(3h0)=o(N). If the process first crosses N/2, the previous removed set W_old is o(N) and the new deleted subset is at most (N−|W_old|)/2, so the new removed size is at most (N+|W_old|)/2=N/2+o(N). Applying (7) to its complement then gives boundary ≥h0(N/2−o(N)), contradicting (9), whose upper bound is h0 N/8+o(N). Thus the process never crosses N/2, terminates with |W|=o(N), and K_short[S] has edge expansion at least h0/4 by the stopping rule. Its combinatorial spectral gap is bounded below by a positive constant c0 depending only on h0,d. It is connected.

Let D be any connected component of the original kernel induced by W (not merely of its short-edge subgraph), and write m=|D|. Every deleted connected subset lies wholly in a final such component: it was connected by original kernel edges among its own vertices. Consequently the short-edge boundary of D to S is at most h0 m/4 by summing the recorded short cuts for the deleted subsets belonging to D. There are no edges to other components of K[W]. As m≤|W|<N/2, (7) implies that D has at least (3h0/4)m distinct long boundary edges and hence that many long edges incident to it.

### 4.2 All exceptional components are small trees

In any graph of maximum degree d, the number of connected vertex subsets of size m is at most N d^{2m} (a rooted traversal of a spanning tree takes 2m−2 steps, with at most d choices at each step). Given K, a set of m vertices is incident to at most dm distinct kernel edges. For a fixed set of size m, the probability that at least a m of these edges are long, with a=3h0/4, is bounded by 2^{dm} q_n^{R ceil(a m)} from (4) and a union bound over subsets of incident edges. This bound remains valid if there are fewer incident edges. Because q_n→ρ<1 and R→∞, summing over all connected sets of size m≥s with the above property gives, for some positive constant c and all large n,

    Σ_{m≥s} N d^{2m} 2^{dm} q_n^{R ceil(a m)}
       ≤ Σ_{m≥s} N exp(−c R m).                             (10)

For a sufficiently large fixed C_1, take s=ceil(C_1 log n/R). The last quantity tends to zero. All components D from the pruning thus have size at most s=O((log n)^{1/3}) with probability tending to one.

We further show that none of these components contains a cycle (loops and double edges count as cycles). For random K the expected number of cycles of any length j≤s is at most (2d)^j when n is large. Indeed enumerate j distinct vertices in order, choose two distinct incident stubs per vertex, and prescribe their consecutive matching along the cycle. There are at most N^j d^{2j} such choices, with probability at most (dN−2j)^−j for the j prescribed pairs. The bound includes j=1 and j=2, using a loop pair or two pairs between the two vertices respectively. This overcounts but suffices. A cyclic connected set of ≤s vertices contains such a cycle of length ≤s. For each given cycle, the number of connected vertex sets of size ≤s containing it is at most Σ_{m≤s} d^{2m}, since they contain one fixed chosen cycle vertex and can be encoded by a rooted spanning-tree traversal. Therefore the expected number of cyclic connected sets of size ≤s is exp(O(s)). Independently of K, for each such set the conditional probability that ANY incident kernel edge is long is at most ds q_n^R by (4). The expectation of the number of cyclic sets with a long incident edge is thus at most exp(O(s)) ds q_n^R=o(1), using R≫s. Each exceptional component has at least one long incident edge (as a positive multiple of its size is required). Hence every exceptional D is a tree with probability tending to one.

### 4.3 A sharp total-length bound for every exceptional region

For every connected set U of ≤s vertices, consider all kernel edges incident to U. Let their number be k≤ds. The total length of the subdivided paths for these edges is k+Σ X_i. Fix δ>0. If that length exceeds (1+δ)L_n, then Σ X_i≥floor((1+δ)L_n)−k, which is ≥(1+δ/2)L_n for large n. By (5) the probability of this for a prescribed connected set is at most

    binom(ceil((1+δ)L_n)+k,k) q_n^{floor((1+δ)L_n)−k}.

Uniformly over k≤ds=O((log n)^{1/3}), the binomial factor is exp(o(log n)), for instance by bounding it by (O(log n))^k. Also the exponential tail factor is n^{−1−δ+o(1)} as q_n→ρ and k=o(log n). There are at most N Σ_{m≤s} d^{2m}=n exp(o(log n)) connected sets of size ≤s. A union bound therefore proves that every such connected set has incident path total length at most (1+δ)L_n with probability tending to one. Together with (6), for each fixed δ>0 the following regions have total length at most (1+δ)L_n, simultaneously:
- for each exceptional component D, the subdivision of all edges in D and from D to S, with their endpoints in S treated as separate boundary copies if necessary;
- each long edge with both endpoints in S, treated as a single path with its two boundary endpoints (even when the endpoints are the same core vertex).

The regions share no edges and no interior vertices; they may share boundary vertices only. Each region of the first type is a tree because D is a tree and each edge to S is terminated at a separate boundary leaf. Every original kernel vertex in D has full degree d within that region, and every inserted degree-two vertex has degree 2. Its leaves are precisely the boundary endpoints. Indeed a finite tree with internal degree d≥3 has at least two leaves, and each kernel vertex in D retains all its incident kernel edges. A region of the second type is an interval, with two boundary endpoint copies and interior degree 2. All remaining subdivided edges are those of the short-edge graph with both endpoints in S. We refer to this remaining subgraph as the main core. This precise decomposition is the purpose of the pruning and total-length estimates.

## 5. Sharp Dirichlet estimate on a two-ended tree region

We state and prove the simple bound needed to infer a global sharp asymptotic from the total lengths, including the discrete/metric conversion.

**Lemma 3.** Consider a finite tree whose edges have unit length (including degree-two subdivisions), interpreted as a metric graph of total length L, with all leaves prescribed to have value zero. Suppose every nonboundary vertex has degree at least two. For any real vertex function f vanishing on all leaves,

    Σ_v f(v)² ≤ (L²/π²+1/6) E(f).                            (11)

Here E sums over all its edges. Also

    Σ_v deg(v) f(v)² ≤ (2L²/π²+1/3) E(f).                   (12)

The same statements hold for an interval with Dirichlet endpoints, including an interval with endpoints named as copies of the same external vertex.

**Proof.** Interpolate f linearly on each unit edge to u. The metric energy equals E(f). The exact integral of u² over one edge joining values a,b is (a²+ab+b²)/3 = (a²+b²)/2−(a−b)²/6. Consequently

    ∫ u² = (1/2) Σ_v deg(v) f(v)² − E(f)/6.                 (13)

We now prove the metric Dirichlet bound ∫u²≤(L²/π²)∫|u'|². It is enough to consider |u|; absolute value preserves its L² norm, and its Sobolev energy is unchanged. First suppose no edge has constant positive value. For almost every level 0<t<max|u|, there are at least two distinct level preimages: choose a point with value >t, and two paths from it in different directions to distinct tree leaves (this is possible in a finite tree with no nonboundary leaves; if the point lies in an edge, use its two directions). Both leaf values are zero, so by continuity each path crosses level t. The two paths meet only at their start. Let μ(t) be the length of {|u|>t}; for regular levels, −μ'(t)=Σ_{crossings} 1/|u'| by elementary linear change of variable on edges. Correspondingly ∫|u'|²=∫_0^∞ Σ_{crossings} |u'| dt. Cauchy–Schwarz and the at-least-two-crossings property imply

    Σ_{crossings} |u'| ≥ 4/(−μ'(t)).

Let u* on [0,L] be the symmetric decreasing rearrangement of |u|, chosen so that {|u*|>t} is the centered interval of length μ(t), with zero endpoint values. If μ(0)<L, it is zero on the two outer intervals. The rearrangement has the same distribution of values and therefore the same L² norm. For the assumed piecewise-linear nonflat positive sections, its energy is exactly ∫ 4/(−μ'(t))dt, by the inverse-function formula on each regular range of t. Thus its energy is no greater than the tree energy. The standard one-dimensional Dirichlet Poincare inequality ∫(u*)²≤(L²/π²)∫|(u*)'|² gives the desired estimate. For constant positive edges or ties, approximate the interior vertex values by arbitrarily small generic perturbations fixing boundary leaves, avoiding flat positive edges. Both energy and L² integral converge, and the established inequality passes to the limit. The zero function is immediate. Finally combine the metric bound with (13) and the fact that every nonboundary degree is at least 2, while f vanishes on boundary leaves. This gives both (11) and (12). ∎

## 6. Lower spectral bounds on the subdivided graph

Work on the connected subdivided kernel, on the simultaneous high-probability event from §§3–4, with fixed δ>0 and every exceptional region total length ≤L_*=(1+δ)L_n. Its vertex count is N+M≤n. Let f be any real vertex function. Subtract its arithmetic mean on the good kernel vertices S; denote the shifted function again by f. This does not change its edge energy. The original global variance min_c Σ_v(f(v)−c)² is no larger than the sum Σ_v f(v)² with this centering, and the analogous weighted variance min_c Σ_v deg(v)(f(v)−c)² is no larger than the weighted centered sum. Thus it suffices to bound these centered sums in terms of E=E(f).

By the constant spectral gap c0 of K_short[S] for its unweighted vertex measure, and the Cauchy–Schwarz inequality along each short-subdivided path of length ≤R,

    Σ_{u∈S} f(u)²
      ≤ c0^−1 Σ_{short kernel edges uv in S}(f(u)−f(v))²
      ≤ c0^−1 R E.                                         (14)

On each path of length at most R, an interior f value differs from its chosen endpoint value by a sum of at most R increments, so f(v)²≤2 f(endpoint)²+2R E_path. Summing over its interior vertices and over the short paths of the main core, and using maximum kernel degree d, bounds the total squared norm on the main core by O(R² E), including (14). This is o(L_n² E) since R=o(L_n). The degree-weighted version is bounded by d times that bound, and is also o(L_n² E).

For an exceptional region T, let h_T be the discrete harmonic extension into its interior of the prescribed boundary f values. It uniquely minimizes the region's Dirichlet energy (the tree is finite, connected, and has a nonempty boundary), and its absolute value is bounded by the largest absolute boundary value by the elementary maximum principle. Define g_T=f−h_T there; it vanishes on the boundary. Energy orthogonality yields E_T(f)=E_T(h_T)+E_T(g_T), since the mixed term Σ_edges (h(u)−h(v))(g(u)−g(v)) equals Σ_interior g(v)(Lh)_v=0 (and g=0 on boundary). In particular Σ_T E_T(g_T)≤E because the exceptional edge sets are disjoint. By (11),

    Σ_T Σ_{v interior T} g_T(v)² ≤ (L_*²/π²+1/6) E.         (15)

By (12), the degree-weighted version is bounded by (2L_*²/π²+1/3) E; interior vertices have the same degrees here as in the full graph. Boundary copies need not be counted, since g_T vanishes there.

The number of interior vertices in a region is at most its total edge length (it is a tree including its boundary leaves). Therefore the maximum principle gives

    Σ_{v interior T} h_T(v)²
       ≤ L_* Σ_{boundary copies u of T} f(u)².

Every boundary vertex is a member of S, and each core vertex appears as a boundary copy at most d times across all regions, since each copy corresponds to a distinct incident kernel stub. Summing and using (14),

    Σ_T Σ_{v interior T} h_T(v)²
       ≤ d L_* Σ_{u∈S} f(u)² = O(L_* R E) = o(L_n² E).      (16)

The same estimate with factor d bounds the weighted sum. Since the interior sets of all exceptional regions are disjoint, we can apply the triangle inequality in the direct sum ℓ² to g_T+h_T. Combining (15)–(16) with the negligible main-core norm gives

    [Σ_v f(v)²]^(1/2) ≤ [L_*/π+o(L_n)] E^(1/2),

and in the degree-weighted norm

    [Σ_v deg(v) f(v)²]^(1/2)
                         ≤ [sqrt(2)L_*/π+o(L_n)] E^(1/2).   (17)

Constants in the little-o terms may depend on p,d and fixed δ, but not on f. This proves by the variational characterization and the initial centering observation,

    λ_2 ≥ (1−o(1)) π²/L_*²,
    λ_2^norm ≥ (1−o(1)) π²/(2L_*²).                          (18)

Since δ>0 is arbitrary and all events used have probability tending to one for each δ, these are the desired sharp lower limits in probability.

## 7. Upper bounds and limiting distributions

Take a kernel edge with maximal subdivided length ℓ=L_n(1+o_P(1)), given by (6). On its interior vertices j=1,…,ℓ−1 put f(j)=sin(π j/ℓ); put f=0 at its two endpoints and at all other vertices. This is well-defined even for a kernel loop, as the two ends have the same prescribed zero value. All interior vertices are degree two and have no other edges, so the edge energy on this function satisfies exactly

    E(f) = [2−2cos(π/ℓ)] Σ_v f(v)².

This follows by direct substitution of the sine into the one-dimensional Dirichlet difference equation. The function is supported on at most ℓ−1 vertices, with squared norm ℓ/2 (for ℓ≥2). Upon centering by the global arithmetic mean, its squared norm is reduced by (Σ f)²/(N+M)≤ (ℓ−1)Σf²/(N+M)=o_P(Σf²), by Cauchy–Schwarz and ℓ=O_P(log n), while the energy is unchanged. Hence λ_2≤(1+o_P(1))π²/L_n². Similarly, centering by the degree-weighted mean reduces the weighted squared norm by at most the weighted support proportion times its original weighted squared norm; that support has total degree 2(ℓ−1)=O_P(log n) and the whole component has total degree linear in n. All nonzero f values have degree 2, so the weighted denominator is twice the unweighted one before centering. This gives λ_2^norm≤(1+o_P(1))π²/(2L_n²). These upper bounds, together with (18), prove (1), both in the conditional connected model and on the giant unconditionally, by the kernel representation and tightness discussed in §2.

For the full graph λ_2 and λ_2^norm are exactly zero on nonconnectivity, because there are at least two connected components and all vertices have positive degree. Conditional connectivity is no rare event here. Federico–van der Hofstad, arXiv:1603.03254v2 Theorem 2.2, Eq. (2.1), gives

    P(G_n connected) → sqrt(1−ρ),

by taking zero degree-one count, degree-two proportion 1−p, limiting mean degree 2(1−p)+dp. This is also the probability of no isolated cycle in the independent Poisson limit of their cycle counts, whose length-k mean is ρ^k/(2k). Conditional on connectivity, (1) gives convergence in probability of (log n)²λ_2 to C, and the normalized version to C/2. Splitting the expectation of every bounded continuous test function according to connectivity proves (2).

The same source's Theorem 2.4, Eq. (2.7), applies (bounded degrees ensure the finite second-factorial-moment condition) and gives

    P(G_n connected | G_n simple)
       → sqrt(1−ρ) exp(ρ/2+ρ²/4).

The source Eq. (2.9) also gives a strictly positive limiting simplicity probability, so every unconditional high-probability statement about the largest component transfers under conditioning on simplicity. The connected-and-simple event likewise has positive limiting probability by Eq. (2.7). Hence conditional connectivity constants and giant constants are unchanged, and the two-point limit holds with (3). Equivalently, the factor exp(ρ/2+ρ²/4) removes the two isolated-cycle Poisson means for loops and double edges among the degree-two vertices. These connectivity probabilities and tightness are prior results, fully credited; the new conclusion is the exact positive-atom eigenvalue scaling and constant.

## 8. Interpretation, limitations and references

The formal spectral-density calculation in the RSR paper does not control the lowest nontrivial eigenvalue in the presence of rare very long degree-two paths. Even a vanishing fraction of vertices in such paths creates eigenfunctions localized at arbitrarily low energies. The sharp Dirichlet lower bound proves that no other rare configuration can push the leading scale below π²/L_n² in the connected model. Thus the true asymptotic first-order scaled distribution in the degree-(2,d) RSR family is a mixture due to disconnected degree-two cycles; not a nonzero unscaled deterministic spectral gap. Finer fluctuations around the positive atom, and other visible finite-size peaks, remain unaddressed. This does not constitute a resolution of Challenge 1 for all RSR degree pairs.

Prior sources:

1. T. Kolokolnikov, *It Is Better to Be Semi-Regular When You Have a Low Degree*, arXiv:2112.14289, Entropy 26 (2024), 1014, DOI 10.3390/e26121014. RSR Main Result 2 / Eq. (7)–(8), section 3 Challenge 1 and Fig. 4 exact model and claims. See also the Appendix A MATLAB pairing code.
2. L. Federico and R. van der Hofstad, *Critical window for connectivity in the configuration model*, arXiv:1603.03254v2, Combinatorics, Probability and Computing 26 (2017), Theorems 2.2 and 2.4. Exact connectivity probabilities, isolated cycle laws, tight complement, positive simplicity probability credited.
3. R. Durrett, *Random Graph Dynamics* / author lecture text Chapter 6, section on effect of degree 2 vertices: the logarithmic-length degree-two paths and consequent lower bound of order log² n for mixing times are known, as is the geometric subdivision viewpoint. These qualitative phenomena are not new claims. Earlier random graph diameter literature likewise treats long degree-two chains.
4. Classical random regular graph expansion, e.g. B. Bollobás, *The Isoperimetric Number of Random Regular Graphs*, European Journal of Combinatorics 9 (1988), 241–244. We included a direct pairing proof for the needed multigraph constant expansion instead of depending on any stronger spectral theorem. Classical Cheeger and interval Poincare inequalities are also credited.

Conventional primary-source and indexed searches conducted on 26 December 2026 for degree-two configuration spectral gap, sharp longest-chain constant and the exact Kolokolnikov title/source retrieved the known connectivity and order-scale mixing results above, but no exact matching sharp combinatorial or normalized spectral-gap asymptotic for this fixed-proportion model. Novelty remains provisional, and this is not an accepted erratum to the original paper. The exact argument has passed two separate internal mathematical audits. This is not a Lean-formalized proof or external human peer review; neither priority nor an accepted correction by the original authors is claimed.
