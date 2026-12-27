# Unbiased cyclic imitation with strictly positive symmetric preferences: open nonconsensus basin and exact path bifurcation

Mathematical candidate, no public edits. Source Griffin–Rajtmajer–Squicciarini–Belmonte, *Consensus and Information Cascades in Game-Theoretic Imitation Dynamics with Static and Dynamic Network Topologies*, SIAM J. Appl. Dyn. Syst. 2019, DOI10.1137/16M109675X, arXiv:1903.11429v1, https://arxiv.org/html/1903.11429. Section 2 Eqs (2)–(7) explicitly allow symmetric preference weights w_ij≥0, with all-one a special case, and ordinary summed game payoffs. Section 3.6.2, p16 PDF, separately conjectures almost every initial strategy converges to consensus for arbitrary unbiased odd cyclic games on every connected graph. We disprove the full weighted-model assertion using all strictly positive weights on a simple connected three-vertex path, ordinary unbiased RPS, every learning rate α∈(0,1), and a nonempty open set of strictly interior initial strategies. No claim about the all-one-weight interpretation of the source's empirical conjecture. Prior distinct repository counterexample https://github.com/blakestone-x/math/tree/44f4f73cf6f5b8641855daa707da0b0fa43c6389/Game-Theory/Griffin-Rajtmajer-Imitation-Convergence-Period-Two-20261224 explicitly excludes unbiased RPS and concerns arbitrary-game convergence, not this specific open-basin consensus question. Direct source and searches for exact authors, unbiased cyclic consensus counterexample, weighted imitation, indexed specialist sites yielded original paper and unrelated opinion papers, no matching positive-weight theorem. Priority provisional, no first broad unweighted resolution claim.

## 1. Exact source model and theorem

For a fixed connected undirected graph, strategies x_i∈Δ_m. Payoffs P_i=Σ_{j adjacent i} x_i^T A x_j. Preference weights are symmetric w_ij=w_ji>0 on every edge. Let S_i=Σ_j w_ij(P_j−P_i)_+, and f_i=Σ_j w_ij(P_j−P_i)_+(x_j−x_i)/S_i when S_i>0, zero otherwise. Synchronous update x_i'=x_i+α f_i, with 0<α<1.

Take path vertices 1–2–3, A=[[0,−1,1],[1,0,−1],[−1,1,0]], exactly source zero-bias RPS. Let endpoints u=x_1, v=x_3, middle x=x_2. Use w_12=w_21=r, w_23=w_32=1, e.g. r=1/100, a fixed weight independent of α. More generally for any 0<r<r_c=7−4√3, there is a positive Lebesgue measure open set of strictly interior initial triples whose endpoints remain frozen forever while middle converges to a strict convex combination of the two distinct endpoints, not consensus. This works for every fixed α∈(0,1). Indeed basin may be chosen independent of α, as established below.

Exact stationary bifurcation in the sector where c=u^TAv>0 and both endpoints strictly outperform the middle: for 0<r<r_c there are exactly two possible stationary middles, at λ_-(r) and λ_+(r) in (0,1/3), relative to the endpoint segment x=λu+(1−λ)v. Lower is locally attracting and upper unstable in the segment; at r=r_c there is one double fixed fraction, and at r>r_c no stationary middle with both strict payoff gaps. No all-configurations global phase claim outside this sector. Same proof works for every real skew matrix having a pair of interior simplex points with nonzero payoff (swap signs/endpoints if needed); RPS explicit below.

## 2. Payoff reduction and critical r

Choose distinct interior u,v with c=u^T A v>0. For RPS take u=(1/2,1/4,1/4), v=(1/4,1/4,1/2), so Av=(1/4,−1/4,0), c=1/16. By skew symmetry, x=λu+(1−λ)v has
 P_1=(1−λ)c, P_3=−λc, P_2=(2λ−1)c.
Hence P_1−P_2=(2−3λ)c, P_3−P_2=(1−3λ)c. For λ∈(0,1/3) both endpoints have no better neighbor and remain exactly fixed. The middle update stays on segment, with fraction
 λ'=(1−α)λ+α T_r(λ),  T_r(λ)=r(2−3λ)/[r(2−3λ)+(1−3λ)].
Any stationary middle with both endpoints strictly better must be a strict convex combination because its own update is toward that combination with both weights positive. Thus all such solutions reduce to
 r=G(λ):=λ(1−3λ)/[(1−λ)(2−3λ)].
G positive on (0,1/3), zero at both endpoints. Its derivative has numerator 2−12λ+12λ² and positive squared denominator. Unique maximum occurs at λ_c=(3−√3)/6, with G(λ_c)=7−4√3. Therefore exactly two roots λ_-<λ_c<λ_+ for each 0<r<r_c, one at equality, none above. At a root, sign derivative of T_r−λ equals sign of −G'(λ), since
 T_r(λ)−λ = [(1−λ)(2−3λ)(r−G(λ))]/[r(2−3λ)+(1−3λ)].
Also T'_r=3r/[r(2−3λ)+(1−3λ)]²>0. Hence 0<T'_r(λ_-)<1 and T'_r(λ_+)>1. The segment derivative of actual update is 1−α+αT'_r; lower root locally contracting, upper unstable for every α∈(0,1). Both roots and gaps independent of α. At double root no strict contraction is claimed.

## 3. Full-dimensional open basin, not just a segment orbit

On a neighborhood of fixed reference endpoint pair u_0,v_0 just displayed, c=u^TAv uniformly positive, both stay strictly interior and distinct. Use coordinates for the middle
 x=v+λ(u−v)+z,
where λ=(u−v)^T(x−v)/||u−v||², z perpendicular to u−v in the simplex's affine tangent space. Define T(λ,z;u,v) as the normalized coefficient on u of the middle's imitation target when both endpoints strictly exceed its payoff. This is smooth in this region because payoff differences are continuous polynomials and denominator bounded away from zero. At z=0, T=T_r(λ) independently of u,v. The actual update, while both gaps positive, is exactly
 λ'=(1−α)λ+αT(λ,z;u,v),    z'=(1−α)z.
End strategies fixed because each has only middle neighbor.

Fix r∈(0,r_c) and lower root λ_-. Choose small closed interval I=[λ_-−δ,λ_-+δ]⊂(0,λ_c) so that sup_I T'_r≤q<1 and both payoff gaps have uniform positive lower bound on z=0 for all endpoint pairs in a sufficiently small compact neighborhood. Then |T_r(λ)−λ_-|≤q|λ−λ_-|. By smoothness on a common compact neighborhood, for small ||z||≤η, both gaps remain uniformly positive and |T(λ,z;u,v)−T_r(λ)|≤C||z||. Shrink η so that Cη<(1−q)δ. Then T maps all I×{||z||≤η} strictly inside I. Consequently each actual λ update stays in I by convex averaging for all α∈(0,1), z norm decreases, no endpoint ever imitates, and this domain is invariant. Shrinking neighborhoods also keeps all strategies interior by compactness.

From dynamics,
 |λ_t−λ_-| ≤ (1−α+αq)^t |λ_0−λ_-| + αC Σ_{j=0}^{t−1}(1−α+αq)^{t−1−j}(1−α)^j ||z_0||,
 tending to zero, while z_t=(1−α)^t z_0→0. Thus every interior initial condition with u,v in those open neighborhoods, λ_0 in interior I and ||z_0||<η converges to (u, λ_-u+(1−λ_-)v, v). This set is nonempty open relative to Δ_m³ and hence has positive Lebesgue measure. It is independent of α. The limit is not consensus since distinct endpoints frozen. Unlike merely a special equal-payoff equilibrium or a periodic exceptional trajectory, this directly contradicts almost-everywhere full positive-weight consensus. No degeneracy via zero preference weights or disconnected graph.

## 4. Why equal weights are genuinely different

For w_ij=1, any fixed point of this update with skew A satisfies P_i=0 for every vertex, on every undirected graph. Proof: multiply each update direction by S_i x_i^T A and sum. Since x_i^T A x_i=0,
 Σ_i S_i x_i^T A f_i
   = Σ_{unordered {i,j}} (P_j−P_i)x_i^T A x_j
   = −Σ_i P_i².
Choose either orientation for each bracketed edge; swapping i,j reverses both factors. Last equality follows by expanding the two terms and collecting P_iΣ_j x_i^TAx_j=P_i². If fixed then all f_i=0, hence all payoffs zero. This identity fails with arbitrary preferences because the payoff sum in source is unweighted whereas imitation is weighted. Therefore the strict-gap nonconsensus equilibrium above cannot be simply transferred to equal weights. Even for source exact model with all-one weights, zero-payoff configurations can be nonconsensus; this obstruction does not by itself prove their generic attraction or repulsion. Leave unweighted conjecture open.

## Status

Candidate awaiting independent source/math audits, no claim first unweighted disproof, no external priority settled. Strong positive-preference weighted reading of actual Eq3–4 affirmative counterexample, exact critical ratio and open stable basin. Same source program with existing arbitrary-game theorem but genuinely distinct conjecture scope.
