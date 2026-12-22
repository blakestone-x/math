> Private review queue, December 22, 2026. Independent internal audit passed for the scoped theorem. Chronological candidate/awaiting-audit wording below predates the final review; external acceptance and priority are not asserted. The files in this packet are not yet published to main.

# Exact unit-quadric diameter whenever the perpendicular complement is isotropic, over any infinite field

Theorem. Let K be an infinite field of characteristic≠2, Q a nondegenerate quadratic form of rank n≥4 representing1, B associated symmetric bilinear form, e a unit vector. Suppose W=e⊥ is isotropic. Split W=H⊥A with hyperbolic plane H and nondegenerate rank n−3≥1 form A. On X={x∈K^n:Q(x)=1} join distinct x,y iff B(x,y)=c, for any c∈K. The graph is always connected, and exact diameter is:
- c=1: 3;
- c=−1: 2;
- c=0: 2 if A represents1, otherwise 3;
- c≠0, c²≠1: 3 iff the rank n−2 form T_c=w_c⊥ in W, for any w_c∈W with Q(w_c)=1−c², represents (1+c)(1−2c)/(1−c), otherwise 4.
Choices of e, H and w_c do not affect answers, by Witt extension/cancellation. No arithmetic restrictions on K; universality of isotropic forms suffices. Over number fields all tests are effective via Hasse–Minkowski. This extends rank-five 1312 finite diameter bound to exact in globally isotropic complement case and solves rank-four isotropic-complement full metric diameter (not globally anisotropic rank4).

## Universal intermediate scalar

Every scalar t occurs as B(e,y) on X because W contains H, universally representing every scalar, so choose w norm1−t². For t≠±1, corresponding nondegenerate w vectors form one orbit under O(W), by Witt extension. Isometries fixing e thus act transitively on scalar slice. For t=±1 with nonzero null w, likewise null lines can be sent to a fixed null axis, though not needed for generic reachability.

Choose a nonzero scalar a represented by A. The rational conic s²+a u²=1 has infinitely many solutions with u≠0, s≠±1: s=(1−a r²)/(1+a r²), u=2r/(1+a r²) for r∈K avoiding finitely many values. In particular s may avoid any finitely prescribed constants (map r↦s has finite fibers). Put m=1−s²=a u²≠0. In H choose w_s with Q(w_s)=m; for null basis p,q with B(p,q)=1 take w_s=p+(m/2)q. Its orthogonal line in H has norm form <-m>, so T_s=w_s⊥ in W is <-m>⊥A, isotropic since A represents m. Hence T_s universally represents every scalar. Call such s a universal scalar.

Given unit z_s=s e+w_s, a neighbor y=t e+w_t of specified scalar t (any t) requires Q(w_t)=1−t² and B(w_s,w_t)=c−st. Write w_t=((c−st)/m)w_s+v, v∈T_s. This asks T_s to represent
  1−t²−(c−st)²/m = F(s,t)/(1−s²),
which is always possible by isotropy. If c≠1, y cannot coincide z_s, so this is an edge. Even for c=1, choosing distinct scalar t≠s guarantees distinctness.

## Nonendpoint c²≠1

The vertex e has neighbors exactly in slice c, which is generic. Choose a universal scalar s (avoid c). The vertex z_s has a neighbor of scalar c, so distance(e,z_s)≤2. It also has a neighbor in every generic scalar slice t≠±1. By stabilizer transitivity, every vertex y with t=B(e,y)≠±1 is therefore reached from e in at most three steps (apply an isometry fixing e to the path ending at representative of y's slice). This construction does not require a local-global bridge.

For independent degenerate t=±1, y=t e+w where w∈W nonzero null. Choose universal s different from ct (so c−st≠0). Split W with hyperbolic plane containing w, H'=span(w,v) for null v with B(w,v)≠0. Solve B(w,w')=c−st and Q(w')=1−s² within H': first determines nonzero coefficient of v, second freely determines coefficient of w. Then z=s e+w' adjacent y, and z is in universal scalar slice s, hence is within two edges of e by previous argument and Witt transitivity. Thus every such y has distance≤3.

For c≠0, e and −e are neither adjacent (c≠−1) nor have any common neighbor (would simultaneously give B(e,z)=c and B(−e,z)=c, impossible). A three-step walk between them is equivalent to an edge between c and −c slices: first neighbor x_c has scalar c, last neighbor z has scalar −c. Fix x_c=c e+w_c; for z=−c e+w_z of norm1, adjacency asks B(w_c,w_z)=c+c². Decompose along w_c plus T_c. Target norm to be represented by T_c equals
 1−c²−(c+c²)²/(1−c²)
 = (1−3c²−2c³)/(1−c²)
 = (1+c)(1−2c)/(1−c).
All w_c choices are isometric, so test intrinsic. If it succeeds, antipode distance3. Otherwise antipode has distance4: generic slice −c reaches in ≤3, then one edge to −e. All other vertices within3 as proved; orthogonal transitivity around any starting unit implies exact global diameter 3 or4.

For c=0, antipodes have common neighbor (unit vector in W), and prior argument all other vertices within3. If A represents1, every distinct pair has common neighbor: relative to e, move any nonzero nonisotropic w into H by Witt extension (H universally represents its norm), and any nonzero null w to a null axis of H by Witt extension on one-dimensional degenerate subspace. Pick unit a0∈A; it is perpendicular to e and w, so common neighbor after inverse isometry. For w=0 (antipode or same vertex) same unit works. Thus exact diameter2 since antipodes nonadjacent. If A does not represent1, choose nonzero null u∈H, y=e+u unit distinct. A common neighbor z must lie in W and satisfy B(u,z)=0. In W=H⊥A, u⊥=K u⊕A with restricted Q exactly Q_A, which cannot represent1. This nonadjacent pair has distance3 by above, proving exact3.

## Endpoints c=±1

The null cone of W spans W over K: in H⊥A both axes p,q are null and each vector a'∈A equals (a'+p−Q(a')q/2)−p+Q(a')q/2, combination of null vectors. Thus for any nonzero w∈W, some null u0 has B(u0,w)≠0, by nondegeneracy. Scaling realizes any prescribed nonzero value B(u,w).

For c=1, y=t e+w with t=1 distinct is adjacent. If t≠1 and w≠0, choose null u with B(u,w)=1−t≠0. Then z=e+u is unit, distinct from e, and B(z,y)=t+B(u,w)=1. Because B(e,y)=t≠1, z≠y. This proves two-step for every nonantipodal nonadjacent pair. Antipode −e has no common neighbor; choose independent neighbor x=e+u with u nonzero null, whose pairing with −e is −1 and independent; previous argument (with x as base, its perpendicular isometric W) gives two-step from x to −e. Thus exact diameter3.

For c=−1, antipodes and all scalar −1 distinct pairs adjacent. If t≠±1, choose null u with B(u,w)=t−1≠0; then z=−e+u has B(e,z)=−1 and B(z,y)=−t+(t−1)=−1. Distinct because t≠−1. If t=1 and y distinct, z=−e has B(e,z)=−1 and B(y,z)=−1, common neighbor. Thus diameter≤2; nonadjacent pair e,e+u with nonzero null u∈W has dot1, so exact2.

## Scope and prior

This is purely algebraic; it uses no topology, metric positivity, approximation or number-field arithmetic. For n≥6 and totally imaginary number fields W rank≥5 is automatically isotropic, and result recovers 1256. Also for ST rank5 all-signature theorem, whenever W globally isotropic it upgrades finite diameter to exact in every c, including c=±1. In rank4 with W isotropic, Q necessarily indefinite at every real embedding (if any), but K arbitrary infinite characteristic≠2 is allowed. Cases W anisotropic, rank n=3 (W rank2, no A factor to build universal scalar), finite fields or characteristic2 not claimed.

Prior gate Dec22: YLD arXiv2612.34316 rational standard positive sphere, which has anisotropic W in low dimension and unrelated restricted scope; search exact “isotropic quadratic form unit quadric fixed-distance graph diameter” and related number field graph metric not finding matching theorem to date. Classical Witt extension and hyperbolic plane universal representation credited; provisional novelty. Fresh cold audit requested.

