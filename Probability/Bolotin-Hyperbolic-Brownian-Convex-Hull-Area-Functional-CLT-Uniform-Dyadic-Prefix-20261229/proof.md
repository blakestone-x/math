# Hyperbolic Brownian convex-hull area: functional central limit theorem

Frozen mathematical candidate. Source Bolotin arXiv:2612.09768v1, expected area only; our established area strong law and scalar nondegenerate CLT are prerequisites, not new claims in this companion. The prior perimeter analogue of He WRS-P003071-v1 is distinct and credited; no new perimeter theorem. Exact area functional priority gate requested separately.

## Statement and prerequisites

Let (B_t) be hyperbolic-plane Brownian motion of curvature -1 with generator Δ/2, started at a fixed point. Let A_t denote area of the closed geodesic convex hull of B[0,t]. Let σ²>0 be the scalar asymptotic variance from our established area CLT. Then in the space C([0,1]), equipped with supremum norm,

    Z_T(s) = [A_{Ts} - (4/π)Ts]/√T  ⇒  σ W_s,   T→∞,

where W is standard real Brownian motion. The assertion holds equivalently with A_{Ts}-E A_{Ts} as numerator. In addition, for every q>0, E||Z_T||∞^q → E||σW||∞^q. More generally, for any continuous functional Φ:C([0,1])→R whose absolute value is bounded by C(1+||z||∞^q) for some finite q, its expectations converge. Thus both finite-dimensional and path-supremum moments converge. This is an annealed invariance principle, not an almost-sure coupling or explicit variance computation.

The scalar companion provides the following precise previously audited ingredients, independently of this proof:
1. For each deterministic interval I=[u,v], define F_I = Area(conv B[I])+2π, and centered \bar F_I=F_I-E F_I. For adjacent deterministic intervals I,J, define D(I,J)=F_I+F_J−F_{I∪J}. Then D≥0 and for each finite r>0 there is K_r<∞ with sup_{I,J}||D(I,J)||_r≤K_r, uniformly over positions and lengths. Consequently ||\bar D(I,J)||_r≤2K_r for r≥1.
2. Each F_I and all defects whose subintervals are within I are invariant under ambient isometries. In the upper-half-plane representation, affine normalization at the initial time of I shows these variables are functions only of the independent Brownian driving increments within I, whose laws depend only on interval lengths. Thus all such quantities from disjoint deterministic intervals (allowing shared endpoints) are independent.
3. Every fixed bounded interval length b has finite area moments of all orders, uniformly over location. This follows either from the unit-hull bound plus deterministic subadditivity of F, or direct fixed-time Brownian moment bounds.
4. Let s_b²=Var(F_[0,b])/b for integer b. As b→∞, s_b→σ>0. The source Bolotin mean formula implies E A_t - (4/π)t is bounded for all t≥0: it converges to a finite constant for t→∞, and is bounded on each compact time range by monotonicity and finite expected terminal area.
5. F is subadditive on adjacent intervals. Also area is monotone under chronological inclusion.

Only these inputs are used. In particular the nonlinear bridge resampling argument for σ>0 remains exactly as in the scalar companion.

## 1. Deterministic dyadic decomposition of equally sized blocks

Fix an integer b≥1. For a positive real horizon T, let N=floor(T/b), and set I_i=[(i−1)b,ib] for i=1,...,N. Define X_i=\bar F_{I_i}; the X_i are iid centered real variables.

For level j≥1 and integer h≥0 such that (h+1)2^j≤N, consider the aligned interval
M_{j,h}=[h2^j b,(h+1)2^j b]. Let Y_{j,h} be the centered D for its two equal halves. For each fixed j these Y_{j,h} form an independent centered sequence in h, with ||Y_{j,h}||_r≤2K_r uniformly, by items 1–2. No independence across levels is assumed.

For k between 1 and N, write its binary expansion and partition [0,kb] into the corresponding maximal aligned dyadic intervals, using the larger blocks first from the left. These are disjoint, in chronological order, and at most 1+floor(log₂ N) in number. Merge the b-blocks inside each dyadic interval by its canonical complete binary merging tree. For fixed level j, the included merges are exactly all aligned intervals M_{j,h} whose right endpoint is at most kb, namely h=0,...,floor(k/2^j)−1. Proof: every binary block is aligned and has endpoints multiples of its own length; if an aligned interval contained in [0,kb] were not wholly inside one of the maximal blocks, it would cross a boundary immediately preceding a smaller block. That boundary is a multiple of its length, unless the interval has larger length than the preceding block, in which case merger would contradict maximality of that block. Equivalently, among all complete aligned dyadic intervals in [0,kb] each is contained in a maximal one, and the maximal intervals are exactly the binary partition (elementary nesting/disjointness of dyadic intervals).

After internal merges, merge the remaining at most 1+floor(log₂ N) dyadic blocks in left-to-right order. Denote the sum of centered seam defects of these last joins by R_k (zero if there is only one block). The telescoping identity \bar F_{I∪J}=\bar F_I+\bar F_J−\bar D(I,J) gives
    \bar F_[0,kb] = Σ_{i=1}^k X_i − Σ_{j=1}^{floor(log₂ N)} Σ_{h=0}^{floor(k/2^j)−1} Y_{j,h} − R_k.
For k=0 the identity holds with empty sums, because F_[0,0]=2π deterministically so its centered value is zero. This identity uses only deterministic intervals.

## 2. Uniform moment approximation of the complete prefix process

Choose an even integer r≥4. If V_1,...,V_m are independent centered real variables with ||V_i||_r≤K, expansion of (ΣV_i)^r shows
    ||Σ V_i||_r≤C_r K√m
for m≥1: only monomials with all participating indices occurring at least twice have nonzero expectation and there are at most C_r m^{r/2} such monomials, each bounded by K^r by Hölder. Doob's L^r maximal inequality for the corresponding martingale, starting at zero, thus yields
    ||max_{0≤k≤m}|Σ_{i≤k} V_i|||_r ≤ C'_r K√m.
Apply this within every fixed level j, and then use Minkowski across levels. Since max_k of the absolute sum at a level is bounded by the max over all its prefixes,
    ||max_{k≤N}|Σ_j Σ_{h<floor(k/2^j)}Y_{j,h}|||_r
    ≤ Σ_j C_r√floor(N/2^j)
    ≤ C''_r√N.
All constants here are independent of b,T because uniform defect moments are.

For R_k, every prefix k has at most floor(log₂ N) final seams, all deterministic and each centered variable has bounded L^r uniformly. Across all k there are at most N floor(log₂ N) such seams (counting repetitions). If N≥2 denote by U_N the maximum absolute value of the centered seams in this list, or zero for an empty list. The elementary inequality max_i |v_i|^r ≤ Σ_i |v_i|^r gives
    ||max_{k≤N}|R_k|||_r
    ≤ floor(log₂ N)||U_N||_r
    ≤ 2K_r floor(log₂ N)[N floor(log₂ N)]^{1/r}
    = o(√N).
No independence is invoked between these boundary seams. The o term is independent of b at given N.
Therefore
    ||max_{k≤N}|\bar F_[0,kb] − Σ_{i≤k}X_i|||_r
    ≤ C_r√N + O_r(N^{1/r}(log(2+N))^{1+1/r}).
In particular for each fixed b,
    limsup_{T→∞} T^{-1/2} ||max_{k≤N}|\bar F_[0,kb] − Σ_{i≤k}X_i|||_r ≤ C_r/√b,
with C_r independent of b.

Now extend the estimate to all real times t∈[0,T]. For k=floor(t/b), area monotonicity and subadditivity of F imply
    0≤F_[0,t]−F_[0,kb] ≤ F_[kb,t] ≤ F_[kb,(k+1)b].
The last interval may exceed T, but Brownian motion is defined for all positive times. E of the difference is likewise bounded by m_b=E F_[0,b]<∞. Thus the supremum of the absolute centered difference in time is at most max_{0≤k≤N}F_[kb,(k+1)b]+m_b. Its L^r norm is O_b,r((N+1)^{1/r}) by the same elementary max inequality and uniform fixed-length moments.

Define a continuous polygonally interpolated iid process P_T^{(b)} on [0,1]: at s=kb/T, 0≤k≤N, it has value T^-1/2 Σ_{i≤k}X_i; interpolate linearly across all complete intervals and the last truncated interval using the next iid increment X_{N+1}, defined on I_{N+1}. Its sup difference from the corresponding step-prefix iid process is at most T^-1/2 max_{i≤N+1}|X_i|, with L^r norm O_b,r(T^-1/2(N+1)^{1/r})→0. Combining preceding bounds proves the central uniform approximation
    limsup_{T→∞} || sup_{0≤s≤1}| \bar F_[0,Ts]/√T − P_T^{(b)}(s) | ||_r ≤ C_r/√b.   (U)
The constant depends only on r and the uniform seam bounds, not b. The order is first T→∞ for fixed b, then b→∞. For all T≥1, putting b=1 above yields finite uniform L^r norm of the approximation error (including small N), because N^(1/r-1/2) log(2+N)^(1+1/r) is bounded.

## 3. Continuity of the area path and functional convergence

Almost surely B is continuous. On each bounded time interval its image lies in a compact subset of the Klein disk. For two times approaching each other, uniform continuity of B ensures their trace sets converge in Euclidean Hausdorff metric. Taking Euclidean convex hull is 1-Lipschitz in Hausdorff distance for compact sets; in Klein coordinates these are exactly geodesic convex hulls. Such compact convex hulls stay in a fixed compact subset strictly inside the disk. Euclidean planar convex sets converge in area under Hausdorff convergence, including degenerate sets, and their indicator functions converge Lebesgue-a.e. outside the boundary of the limit convex set (boundary has zero Euclidean area). The hyperbolic area density is smooth and bounded on the fixed compact subset. Dominated convergence therefore gives continuity of A_t including t=0. For expected area, local domination by A_M for t≤M and finiteness of E A_M give continuity by dominated convergence as well. Thus the expectation-centered process Q_T(s)=\bar F_[0,Ts]/√T is a random element of C([0,1]).

For fixed b, Donsker's theorem for the centered iid X_i with finite second moment gives P_T^(b) ⇒ s_b W in C([0,1]). To justify the normalizing factor and noninteger T/b explicitly, the iid polygon based on N increments at times k/N converges after normalization by √N. Here the time scaling is k b/T; the deterministic factor (Nb/T)→1 and the last fractional increment has normalized maximum tending to zero in probability, as proved above. Also √(N/T)→1/√b, giving s_b²=Var(X_i)/b as stated.

For every bounded Lipschitz test Φ on the metric space C([0,1]), the difference of expectations between Q_T and P_T^(b) is bounded by Lip(Φ)||Q_T−P_T^(b)||_{L^1(sup)}. By (U) its limsup is at most C_r Lip(Φ)/√b. The iid limit is s_b W; since s_b→σ, the laws of s_b W converge to σW (indeed coupling with the same W gives sup convergence almost surely). Taking T→∞ and then b→∞ proves that the bounded Lipschitz test expectations of Q_T converge to those of σW. The bounded Lipschitz metric metrizes weak convergence on the separable complete metric space C([0,1]), so this establishes functional convergence and tightness. There is no need to invoke a separate tightness criterion for dependent area increments.

The centered F process equals A_{Ts}−E A_{Ts} divided by √T. The deterministic uniform difference between it and the linear-mean centered process Z_T is
    sup_{s∈[0,1]}|E A_{Ts}−(4/π)Ts|/√T = O(T^-1/2)
by item 4, valid near zero as well. Thus both processes have the claimed weak limit.

## 4. Convergence of moments

For any even integer r≥4, take b=1 in (U) and its uniform all-T estimate. The polygonal iid process has bounded L^r supremum norm for T≥1: Doob and the even-moment expansion bound its maximum over the first floor(T)+1 centered increments by C_r√(floor(T)+1), after dividing by √T. Linear interpolation does not increase the maximum beyond the vertex max. Hence sup_{T≥1} E||Q_T||∞^r<∞, and the same holds for Z_T by the bounded mean error. Given any finite q, choose even r>max(q,2). Uniform integrability then follows for every continuous Φ of growth ≤C(1+||z||∞^q). Truncation and weak convergence give expectation convergence. The Brownian limit has finite moments of all orders by standard reflection/Doob inequalities. This proves the full statement, including absolute sup moment convergence.

## 5. Curvature scaling and limits of claim

For curvature −κ², κ>0, Brownian motion is obtained by radius scaling κ^-1 and time scaling κ² from curvature −1. Its area process A_t^(κ)=κ^-2 A_(κ²t) in law (as a process). Thus deterministic slope stays 4/π and normalized functional limit is (σ/κ)W. No explicit value of σ, no almost-sure strong invariance principle, no assertion about higher-dimensional hull volume, and no first perimeter claim. The full area proof is a new uniform-prefix consequence of previously proved uniform seam moments, with classical iid Donsker, martingale maximal inequality, and compact convex Hausdorff-area continuity explicitly credited.
