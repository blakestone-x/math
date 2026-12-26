# Low-energy eigenvalue counts for degree-two mixtures: a companion to the sharp spectral gap

## Scope and standing model

Use the configuration-model graphs and notation of the companion main proof, "The sharp vanishing algebraic connectivity of random semi-regular configuration graphs with degree-two vertices" (the accompanying main manuscript). In particular d>=3 is fixed, the fraction of degree-d vertices tends to p in (0,1), rho=2(1-p)/(2(1-p)+dp), and L_n=log(n)/log(1/rho). The model may have loops and parallel edges; these use the quadratic form and degree-volume convention of the main proof. Write H_n for the connected giant containing every degree-d vertex on the high-probability event established there. Off this event define H_n by the largest component with deterministic tie-breaking. This convention does not affect convergence in probability.

This result is a quantitative spectral consequence of the main proof's short-edge expander plus finite-tree decomposition. It is not a separate resolution of a named open problem, nor a claim about infinite-volume integrated density of states. Kolokolnikov (Entropy 26 (2024),1014, DOI 10.3390/e26121014; arXiv:2112.14289) posed questions about the RSR spectral distribution, but the precise counting scale below is our follow-up. Classical Lifshitz-tail results for Erdős–Rényi graphs (Khorunzhiy, Kirsch, Müller, Ann. Appl. Probab. 16 (2006), DOI 10.1214/1050516000000719) concern a distinct model and density-of-states limit; we make no priority claim for this spectral mechanism.

## Theorem

For a fixed a>1 let N_n(a) be the number, with multiplicity, of strictly positive combinatorial-Laplacian eigenvalues of H_n not exceeding a^2*pi^2/L_n^2. Then

    log(max(1,N_n(a)))/log n -> 1-1/a

in probability. For each fixed j>=2, sorting eigenvalues with the unique zero as lambda_1,

    L_n^2 lambda_j(H_n) -> pi^2

in probability.

The same assertions hold for the normalized Laplacian with the threshold divided by 2 and limiting eigenvalue constant pi^2/2. For 0<a<1, the corresponding count is zero with probability tending to one; at a=1 the logarithmic count tends to zero (no strictly positive count assertion at the boundary).

The counting result also holds for all strictly positive eigenvalues of the full configuration graph, irrespective of separate components, and conditional on simplicity, connectedness, or both, along the model's admissible degree subsequences. The fixed-index statement refers only to the connected giant (equivalently the whole graph when connected).

## Proof

The exact representation and high-probability events imported from the main proof are recalled here to identify every dependency:

1. Suppress two-valent vertices outside isolated degree-two cycles. Conditional on the number M of remaining two-valent vertices and the matching on isolated cycles, the d-regular kernel is uniform and independent of the uniform weak composition of M on e=dN/2 kernel edges, with each path length ell_i=1+X_i. We have M=m_2-O_P(1). For q=M/(M+e-1), the specified joint-tail inequality is P(X_i>=b_i for selected distinct edges)<=q^{sum b_i}, with ratio to q^{sum b_i} tending to one uniformly for total b_i=O(log n). Moreover q tends to rho in probability. For k specified edges, P(sum X_i>=s)<=binom(s+k-1,k-1)q^s. Consequently, for each fixed b in (0,1), the number of ell_i>=b L_n is n^{1-b+o_P(1)} by the first and second moments. For deterministic uniform estimates, restrict M to the event |M-m_2|<=log n, whose probability tends to one; then q=rho+o(1) uniformly. Thus deterministic o(1) exponents in the following bounds are justified.
2. With probability tending to one the short-edge pruning, with cutoff R=floor((log n)^(2/3)), yields a remaining kernel set S whose short-edge graph has uniform positive spectral gap. Removed kernel components D are trees of size <=s_n=O((log n)^(1/3)). The bad regions consist of each D subdivided with its incident edges to S (separate boundary copies if necessary), plus each individual long path with both endpoints in S. Region interiors and edges are disjoint, their total lengths are each <=2 L_n, and each vertex of S occurs as a boundary copy at most d times. Main core edges are short S-S paths. These facts are the simultaneous pruning and total-length events in the main proof.
3. For every real vertex function f with sum over S zero, writing E(f) for its graph energy, sum over S f^2 <= C R E(f). The total squared norm on the main core is <= C' R^2 E(f), also with degree weights. In every bad region the harmonic extension h of f's boundary values satisfies sum over interior h^2 <= (region length)*(sum over its boundary copies f^2); the degree-weighted version has factor d. The residual g=f-h vanishes at leaves, its energy is at most the energy of f on that region, and the metric-tree Dirichlet inequality gives
   sum interior g^2 <= (T^2/pi^2+1/6) E(g),
   sum interior deg(v) g(v)^2 <= (2T^2/pi^2+1/3) E(g),
   with T the region's total length. Here every original degree-d vertex inside a region has full degree d, every other interior vertex has degree two, and an interval is a special case. These are precisely the main proof's interpolation, coarea and energy-orthogonality steps.

All constants in these events are independent of f. We now apply min-max in two directions.

### Lower count

Fix delta>0 small enough that (1+delta)/a<1. There are n^{1-(1+delta)/a+o_P(1)} distinct kernel paths of length >=(1+delta)L_n/a, by item 1. On each of their interiors place the sine vector sin(pi*j/ell) at positions j=1,...,ell-1; give it value zero everywhere else, including endpoints. This is legitimate even if the kernel edge is a loop, since the shared endpoint has value zero. For all sufficiently large n these paths have nonempty interiors. Sine vectors on distinct paths are supported on disjoint interiors, and their bilinear energy cross terms vanish because there is no graph edge between distinct path interiors. Their Rayleigh quotients are 2-2cos(pi/ell)<=pi^2/ell^2 (normalized quotient exactly half, as every interior vertex has degree two). Therefore every nonzero vector in their span has quotient strictly smaller than the desired threshold. Min-max gives at least the dimension of this span eigenvalues below threshold, counting any zero; in H_n there is exactly one zero. This proves that for each epsilon>0, the positive count is at least n^{1-(1+delta)/a-epsilon} with probability tending to one (decreasing epsilon slightly absorbs subtraction of one).

### Upper count

Fix 0<delta<1 sufficiently small and put T_0=(1-delta)L_n/a. Call a bad region heavy if its total length exceeds T_0. Consider the linear subspace U defined by sum over S f=0 and f(v)=0 at every heavy-region interior vertex v. Its codimension is at most one plus the number of such vertices. For f in U, all heavy interior mass is zero. On the remaining light regions, apply item 3. Summing their harmonic extensions gives squared norm O(L_n R E(f)) using the uniform region cap 2L_n, boundary multiplicity at most d, and the S bound. Thus the harmonic mass plus the main-core mass has norm o(L_n sqrt(E(f))), also for the degree norm, since R=o(L_n). The sum of residual squared norms on these light regions is <=(T_0^2/pi^2+1/6)E(f), or <=(2T_0^2/pi^2+1/3)E(f) degree-weighted, because energy regions are disjoint and harmonic subtraction is orthogonal. Minkowski yields uniformly on U:

    ||f||_2 <= [T_0/pi+o(L_n)] sqrt(E(f)),
    ||f||_D <= [sqrt(2)*T_0/pi+o(L_n)] sqrt(E(f)).

The o(L_n) estimate is deterministic on the simultaneous high-probability events after fixing d,p,a,delta and the pruning constants; in particular it does not depend on the selected f. Since T_0 has fixed relative margin delta, every nonzero f in U has Rayleigh quotient strictly above the threshold for large n. Symmetric-matrix min-max, for the normalized form after the isometry f->D^(1/2)f, shows that the number of eigenvalues at or below threshold, even including zero, is at most codim U.

It remains to bound the number of heavy-region interiors. Conditional on the kernel and M, one can enumerate all connected kernel sets of size at most s_n, even those not selected by pruning. Their number is at most N sum_{j=1}^{s_n} d^(2j)=n exp(o(log n)): a connected set has a rooted spanning-tree traversal of length <=2(j-1), and bounded degree gives that count. Each such set is incident to k<=d s_n distinct edges. For T total length of these edges, the composition bound in item 1 at s=ceil(T_0)-k (or the adjacent integer for strictness) yields uniformly

    P(T>T_0 | kernel,M) <= n^{-(1-delta)/a+o(1)}.

Indeed k=O((log n)^(1/3)), s=Theta(log n), the binomial factor exp(O(k log log n)) is exp(o(log n)), and q^s=n^{-(1-delta)/a+o(1)}. If k=0, T=0 and there is nothing to bound. Restrict M to the indicated high-probability deterministic window. This bounds the expected count of all potentially heavy sets by n^{1-(1-delta)/a+o(1)}. The separate S-S long-edge regions are bounded by the identical first-moment argument over all kernel edges. Markov's inequality gives, for each epsilon>0, at most n^{1-(1-delta)/a+epsilon/2} such candidate regions with probability tending to one. This count does not condition on the success or output of the pruning itself; intersect the unconditional estimate with the high-probability pruning events only afterwards. Each actual heavy region has total length <=2 L_n and hence at most 2 L_n interior vertices, because it is a tree with leaves or an interval with endpoint copies. Thus codim U <= n^{1-(1-delta)/a+epsilon} with probability tending to one.

The lower and upper bounds hold for any sufficiently small fixed delta>0 and epsilon>0. Sending these arbitrarily small establishes the claimed logarithmic exponent. The normalized proof uses the same U and same dimension argument.

### Fixed indices, boundary and conditioning

For a<1, the gap theorem excludes any positive eigenvalue below its threshold with probability tending to one. For a=1, monotonicity and the counting law with arbitrary a>1 show that its logarithmic count has limsup in probability at most 1-1/a for each such a; its log(max(1,N))/log n is nonnegative, proving convergence to zero as a decreases to 1. For fixed j>=2, the gap theorem provides the lower bound and any a>1 gives N_n(a) tending to infinity in probability, hence the matching upper bound after taking a down to one.

The rest of the full graph consists only of isolated cycles with total number of vertices tight in probability, as in the main proof. On any event bounding that total by a fixed integer B there are finitely many such component graphs (including loops and double edges) and all their strictly positive eigenvalues, if any, have a positive lower bound depending only on B. Hence they contribute no strictly positive eigenvalues at the threshold that tends to zero, with probability tending to one by tightness. All high-probability statements transfer after conditioning on simplicity and/or connectedness since their respective probabilities, and their joint probability, have strictly positive limits, as identified in the main proof using Federico and van der Hofstad's connectivity-window theorem. This completes the proof.

## Prior and status

The same model's positive-gap assertion is addressed in the main manuscript, with exact source and prior connectivity/order-scale references there. General Lifshitz tails and rare path localization have extensive prior literature, including the cited 2006 Erdős–Rényi article; a conventional targeted search found no exact same finite-size count for this degree-two/degree-d mixture, but that does not establish novelty. This appendix makes no first-priority claim and no claim of a fine-scale fluctuation theorem. It depends on the exact main proof; the exact argument has passed two separate internal mathematical audits. No Lean formalization, external human peer review, or priority determination is claimed.
