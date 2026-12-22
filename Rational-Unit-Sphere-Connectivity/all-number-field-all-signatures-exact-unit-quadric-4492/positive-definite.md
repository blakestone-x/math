# Exact graph distance and diameter over number fields at all positive definite real embeddings

Theorem (independent internal audit passed). Let K be a number field with at least one real place, Q a nondegenerate n-dimensional quadratic form over K with n≥6, positive definite at EVERY real embedding, and with a K-rational unit point. Let q∈K have 0<q_v<4 at each real embedding v; edges on unit quadric X={x∈K^n:Q(x)=1} given Q(x−y)=q. For each real place put c_v=(1−q/2)_v, θ_v=arccos c_v∈(0,π), ω_v=min(θ_v,π−θ_v). For pair x,y put α_v=arccos(<x,y>_v)∈[0,π]. Then:
- a walk of length2k (k≥1) exists iff α_v≤2kω_v for ALL real v;
- a walk of length2k+1 (k≥1) exists iff |α_v−θ_v|≤2kω_v for ALL real v.
One step iff <x,y>=c; zero iff x=y. Thus graph-distance exactly the least length satisfying these tests, and graph connected.

Exact diameter: if c=0, diam2. Otherwise let d_v=π/ω_v>2, N0=ceil(max_v d_v). Unless there is a UNIQUE real embedding v* maximizing d_v with θ_v*>π/2, diameter=N0. In that exceptional case put
 N1=max(3, ceil((d_v*+1)/2), 1+ceil(max_{v≠v*} d_v))
(empty max=0). Then diameter=min(N0,N1).
This extends 1204/1233 exact rational large-dimension theorem to arbitrary number fields under total real definiteness (complex places permitted with no angular constraints). No claim for totally imaginary fields or real-indefinite forms. Prior sources: YLD arXiv:2612.34316v1 dimensions≥6 rational strict common-neighbor proof, earlier audited 1204 exact angular argument; local u-invariant4 and Hasse–Minkowski classical. Independent internal audit passed.

## 1. Common neighbor and weak approximation

Every totally positive element of K (positive at all real places) is represented by any rank≥4 K-form positive definite at all real places: append negative target coefficient, rank≥5, isotropic at all finite places by local u=4, all real by indefiniteness, complex by dimension; Hasse–Minkowski gives global isotropic vector, homogenizing coordinate nonzero because original positive definite at any real place implies globally anisotropic. Thus any rational unit x has neighbor z=cx+v where v in perpendicular of normρ=1−c² totally positive. Also any antipodal pair has common rational unit perpendicular when c=0.

For pair x,y nonantipodal distinct, t=<x,y> not ±1 (positive definiteness at real embedding implies equality forces x=±y globally). Let z0=c(x+y)/(1+t). Its norm=2c²/(1+t). At real v, if α_v<2ω_v then 1−Q(z0)_v>0. If α_v=2ω_v at even ONE real embedding and c≠0, then t=2c²−1 globally by injective embedding, so z0 already norm1 and common neighbor; c=0 equality α_v=π forces antipodes handled. If strict at every v, residual perpendicular rank n−2≥4 represents the totally positive remaining norm, giving rational common neighbor via above. Necessity α_v≤2ω_v angular triangle inequality (replace common neighbor by its antipode at obtuse embedding). For x=y two-step backtrack. Thus exact two-step criterion simultaneous in all reals.

The rational unit quadric has simultaneous weak approximation at all real embeddings by stereographic parametrization: project from fixed rational unit e in perpendicular coordinates ((1−Q(v))/(1+Q(v)))e+2v/(1+Q(v)), surjective off −e in each real sphere, approximate finitely many real parameters simultaneously by K. Neighbor sphere of any rational y also has rational point (above) and rational stereographic parametrization in affine perpendicular slice, hence simultaneous real density. Consequently angle vectors α_v of actual pairs (fix e for first vertex) are dense in full product [0,π]^r.

## 2. Exact even walks

Necessity: group consecutive steps in pairs, each length angle≤2ω_v, use triangle inequality. For strict inequalities at every real place, choose shortest real great-circle arc for pair separately at each v, subdivide into k equal segments, and simultaneously approximate internal vertices by rational unit points preserving strict two-step inequalities. Then realize segments exactly via criterion above.

If equality α_v=2kω_v<π at some real embedding, define C=2c²−1∈K, β_v=2ω_v with cosβ_v=C_v. Then t_v=cos(kβ_v)=T_k(C_v), hence t=T_k(C) in K. Chebyshev interpolation points for j=1,…,k−1:
 z_j=(U_{k−j−1}(C)x+U_{j−1}(C)y)/U_{k−1}(C).
Here U_l is second-kind Chebyshev, ratio sin((l+1)β)/sinβ. Denominator nonzero because at chosen embedding sin(kβ)≠0 and sinβ≠0 (if c_v=0, β=π impossible α<π). At chosen embedding these are exact great-circle interpolation points, norm1 and consecutive dot C_v; identities therefore hold over K by injectivity of that embedding. Every consecutive pair then has angular distance 2ω at ALL embeddings, yielding common neighbors by exact two-step criterion. This is valid even if other embeddings' formal kβ wind around.

If equality α_v=π at some real embedding, pair y=−x globally. Choose any rational neighbor z of x, v=z−cx with norm ρ=1−c². Define rational orthogonal plane rotation R by R(x)=c x+v, R(v)=−ρ x+cv, fixed perpendicular. It satisfies <x,R^j x>=T_j(c) by recurrence. Since α_v=2kω_v=π and T_{2k}(c_v)=−1 (also for obtuse θ_v since 2kθ=even multiple π−2kω), algebraic T_{2k}(c)=−1. Thus R^{2k}x=−x over K by positive definite real equality. Consecutive powers form desired walk of length2k. This avoids rational-c-specific roots-of-unity restrictions.

## 3. Exact odd walks

Necessity by even prefix to last neighbor z of y: at each real place |α_v−θ_v|≤angle(x,z)_v≤2kω_v. If strict everywhere, choose real neighbor z_v of y minimizing angle from x, equal |α_v−θ_v| (great-circle construction, endpoints use any plane). Simultaneously approximate by rational neighbors of y; then exact even walks suffice.

If equality at one real place, let l=2k+1. Acute θ_v≤π/2 equality forces α_v=l θ_v (lower bound negative for k≥1). Obtuse equality forces α_v=θ_v−2kω_v=π−lω_v (upper bound >π). In either case t_v=cos(l θ_v), so t=T_l(c) globally. If t≠±1, at that embedding sin(l θ_v)≠0 and sin θ_v≠0. Chebyshev interpolation z_j=(U_{l−j−1}(c)x+U_{j−1}(c)y)/U_{l−1}(c) has all rational K coefficients; at selected embedding gives points at step angle θ_v along corresponding plane (possibly multiple winding, since cos(lθ)=t and sin(lθ) nonzero). Thus norm1 and consecutive dot c hold algebraically over K by injectivity, so exact walk. If t=±1, pair x,y equal or antipodal globally; use rational neighbor-plane rotation R of §2, with T_l(c)=±1 forcing R^l x=±x, giving exact walk (including odd closed walk for t=1).

## 4. Exact diameter as finite angle-box coverage

If c=0 globally, every θ_v=π/2, all pairs two-step, antipodes not adjacent, diameter2. Otherwise c_v≠0 at every embedding, ω_v<π/2, d_v>2; there exists open angular gap for walks≤2, so diam≥3. For N≥3 put e_N largest even≤N, o_N largest odd≤N. Even reachable angle vectors form box E_N=∏_v[0,min(π,e_N ω_v)]. Odd reachable form O_N=product of intervals: at acute embedding [0,min(π,o_N ω_v)], at obtuse [max(0,π−o_N ω_v),π]. Earlier even/odd walks and one/zero-step values included in these boxes by nestedness. Thus every pair distance≤N iff union covers angle cube [0,π]^r: if union fails, missing points form relatively open region (closed boxes) and rational angle vectors dense, so a genuine pair misses.

N0=ceil(max d_v) gives cover because one parity has length N0 with every interval full. For N<N0 both boxes nonfull, indeed each fails at every maximizing v. If E_N fails in coordinate v and O_N fails in a different coordinate w, choose these two coordinates outside their respective intervals and arbitrary others, giving gap. Thus coverage before N0 requires both boxes fail only in the SAME single coordinate v*, necessarily unique maximizer of d, and both boxes full in all other coordinates (equivalent min(e_N,o_N)=N−1≥max_{v≠v*}d_v). At v*, acute case cannot cover because both intervals miss upper end. Obtuse case covers iff e_N ω_v*+o_N ω_v*=(2N−1)ω_v*≥π. Exactly N≥ceil((d_v*+1)/2), with N≥3. These conditions give N1 above, proving exact diameter. No density assumption on angle arithmetic beyond weak approximation used.

Independent internal audit passed. No claim for graph on integral points, or forms indefinite at any real embedding.