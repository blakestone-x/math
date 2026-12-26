# Exact Shannon and structural entropy of hard random geometric graphs on the cube and torus for all fixed radii

**Review status:** Two independent internal mathematical audits passed. Original frozen source SHA256 `951e1f00883d6157d011dd574edd5947abf85c71ac28a7dbfd4489a3babcae30`. No external peer review or settled priority.
Independently internally audited proof, 26 December 2026. Primary P. K. Vippathalla, J. P. Coon, M.-A. Badiu, *On the Entropy of a Random Geometric Graph*, arXiv2601.10778v1, https://arxiv.org/pdf/2601.10778, §III Theorems1–6 and Conclusion §V, PDF pp2–7. The authors explicitly conjecture that the leading upper bounds are sharp for all fixed connection ranges and both domains. Their torus upper bound is sharp throughout the full range, and their cube upper bound is sharp up to half the diameter; above half the diameter their stated conjectured leading coefficient is strictly too large in every dimension d≥2. We supply the exact geometrically corrected coefficient, plus exact leading structural/unlabelled entropy. This is about fixed radii, not their separate open problem of varying radius or explicit optimal compression schemes. No priority or external verification claim. Source-ID repo search 2601.10778 returned no result before analysis; direct arXiv and exact author/title/ID and aiXiv indexed searches returned the 2026 preprint and secondary records, no later exact solution located. Priority provisional. Prior source Warren sign-pattern upper bounds and source conditional-increment entropy approach credited explicitly.

## 1. Main theorem
Let d≥1 fixed, D=[0,1]^d with ordinary Euclidean metric or D=T^d=R^d/Z^d with Euclidean quotient metric. Let X_1,…,X_m be iid uniform normalized volume on D. The labelled graph G_m has edge ij iff distance(X_i,X_j)≤r, for fixed r strictly between 0 and diam(D)=√d on cube or √d/2 on torus. Let S_m be its unlabelled isomorphism class. Write μ for unit volume on D and
 B_x={y∈D:dist(x,y)≤r}, U={x: μ(B_x)=1}, a=1−μ(U).
Asymptotics using the same logarithm base as the entropy:
 H(G_m)= d a m log m+o(m log m),
 H(S_m)= (d−1)a m log m+o(m log m),
 H(G_m|S_m)=a m log m+o(m log m).
The universal region U on cube is exactly the intersection of all 2^d radius-r balls centered at cube corners, intersected with D. On torus U is empty for allowed r, so a=1. For cube r≤√d/2, μ(U)=0. For d=1 this gives the exact previously proved source formula (Theorem3) in all r, and the structural entropy leading coefficient zero (finer Θ(m) result earlier Badiu–Coon2023 credited). For d≥2 and √d/2<r<√d, let β(r)=μ(D∩B(c,r−√d/2)) with c=(1/2,…,1/2), as in source Thm1. Then μ(U)>β(r); thus source Conclusion's conjecture that upper-bound leading term [1−β(r)]d m log m is exact in this interval is false, and the corrected coefficient is above. Their bounds themselves remain true; no accepted erratum claim.

## 2. Local distinguishing volume
Define δ(x,y)=μ(B_x△B_y). We prove for every x in the interior of cube outside U, or every x on torus, that there is a constant c_x>0 such that
 δ(x,y)≥c_x dist(x,y) for every y∈D.             (1)
Constants need not be uniform near cube's universal region or boundary. No statement for x∈U is required. This is the key global geometry replacing the source torus radius≤1/4 restriction and cube boundary difficulties.

Cube: for x interior outside U there exists y0 in the cube interior at distance strictly greater than r. Indeed dist from x to some corner exceeds r, and the strict inequality persists in an interior neighborhood; or equivalently complement B_x has positive volume. Segment from x to y0 lies inside interior and crosses the radius-r sphere in the interior, so there is a nonempty relatively open patch of unit normals n such that x+rn is strictly in the interior. For d≥2 select d linearly independent normals n_1,…,n_d inside this open patch; they exist as a proper linear subspace cannot contain any relatively open part of the sphere. Select small relatively open neighborhoods P_i with closures inside patch, each of positive surface measure, and uniform ε_x>0 so every x+(r+s)n with n∈P_i and |s|≤ε_x stays inside D. By linear independence and compactness of the unit sphere, there is c0>0 such that every unit e has max_i |n_i·e|≥2c0. Shrink P_i so that |n−n_i|≤c0 there. Then for every e choose i with n·e≥c0 for all n∈P_i or n·e≤−c0 for all n∈P_i. For displacement h=y−x with |h| small, set e=h/|h|.

If n·e≥c0, use s in [c0|h|/8,c0|h|/4]. Points z=x+(r+s)n lie strictly outside B_x, but
 |z−y|²−r²=2rs+s²−2(r+s)n·h+|h|²<0
for sufficiently small |h|, uniformly on patch and s interval, because leading term 2r(s−n·h)≤−3r c0|h|/2. They belong to B_y. If n·e≤−c0 take s in [−c0|h|/4,−c0|h|/8]. Now z is inside B_x and squared deviation from B_y positive, since 2r(s−n·h)≥3r c0|h|/2 and quadratic errors uniformly smaller. In both cases polar volume of this strip is
 ∫_{P_i}∫_{s interval}(r+s)^{d−1}ds dσ(n)≥c1|h|
with c1>0 chosen from finite patches and |h| small. This proves (1) locally. In d=1 a sphere endpoint x±r strictly inside (0,1) exists, its normal ±1 alone gives same strip proof (zero-dimensional sphere counting measure). No need for two normals.

To extend globally, prove δ(x,y)>0 whenever y≠x. The smooth interior boundary patch of B_x cannot lie in the interior or exterior of B_y: if δ=0 and a patch point is strictly inside or outside the other ball, an open neighborhood contains a positive volume mismatch, because the first ball crosses its own sphere strictly there. Hence patch lies on sphere centered at y of radius r. In d≥2 two equal-radius spheres with different centers intersect in a hyperplane, unable to contain an open sphere patch. In d=1 the interior endpoint must be an endpoint of the other interval with same inside-side orientation (otherwise mismatch open), which forces center equality. Therefore δ>0 off diagonal. δ(x,·) continuous by dominated convergence because every ball boundary on cube has measure zero, so its minimum on compact dist(x,y)≥ε is positive. Divide by bounded diameter to obtain global (1).

Torus: choose lift of x and direction n such that every component of rn lies strictly inside (−1/2,1/2). For example all components r/√d satisfy this since r<√d/2. A relatively open patch of such vectors exists, and the sphere and its thin annular neighborhood lie in a single difference-lift coordinate chart for shortest torus displacement. For sufficiently small h in a local lift around x, this chart is also valid for reference y=x+h. Thus identical strip proof gives local (1); choose patch closures away from the coordinate wrap hyperplanes. For global uniqueness, a patch of this particular interior sphere lies in boundary of B_y if δ=0, by the same positive-volume mismatch argument. The boundary of any torus ball in a bounded Euclidean lift is contained in a finite union of ordinary spheres of radius r centered at lifts y+z, z∈Z^d, because torus distance is the minimum over finitely many such relevant translates. If y≠x mod lattice, all these centers differ from the chosen lift of x. In d≥2 each intersection with x-sphere is closed of empty relative interior, and a finite union cannot cover an open patch (or has zero surface measure). Contradiction. In d=1 the torus ball is an arc of length2r<1; equality a.e. of arcs implies equality of oriented endpoints, hence same center mod1. Continuity of δ follows since quotient sphere boundary contained in finite ordinary spheres on a fundamental cube, hence volume zero. Compactness gives global (1). By translation invariance c_x can be uniform on torus, though not needed for main theorem.

## 3. Profile collision and conditional entropy lower
Given k fixed landmarks X_1,…,X_k and query x, define its profile C_k(x)=(1_{dist(x,X_i)≤r})_{i≤k}. Its profile class mass is
 p_k(x)=μ{y: C_k(y)=C_k(x)}.
For fixed x, Fubini and independence of landmarks yield the exact identity
 E p_k(x)=∫_D (1−δ(x,y))^k μ(dy).
Using (1), for active x (cube interior outside U, all torus) this is ≤C_x k^−d for k≥1. On cube integrate e^(−k c_x|x−y|) over R^d and rescale; on torus use shortest displacement fundamental box [−1/2,1/2]^d and the identical bound. The constant is finite for each active x. No geometrically uniform lower bound across points near U is being presumed.
Conditional entropy of a random query profile given landmarks equals
 H(C_k(X_{k+1}) | X_1,…,X_k)=∫ E[−log p_k(x)]μ(dx).
This is simply partition entropy of finite profile cells; zero-mass cells contribute zero, and for random uniform x its own cell has positive mass almost surely. Jensen gives for active x
 E[−log p_k(x)] ≥−log E p_k(x) ≥d log k−log C_x.
Nonnegative integrand for all x. Fatou as k→∞ gives
 liminf H(C_k(X_{k+1})|X_1,…,X_k)/log k≥d a.
No integration of the possibly unbounded log C_x needed. (For base2 all logs same base.)
The adjacency columns V_j=(1_{dist(X_j,X_i)≤r})_{i<j}, 2≤j≤m, uniquely encode G_m. Chain rule and conditioning reduce entropy:
 H(G_m)=Σ_{j=2}^m H(V_j|V_2,…,V_{j−1})
 ≥Σ_{j=2}^m H(V_j|X_1,…,X_{j−1}).
Previous adjacency columns deterministic given those earlier positions. For every ε>0, summands are ≥(d a−ε) log(j−1) for all sufficiently large j by previous liminf. Sum log k∼m log m proves lower coefficient d a. This uses source chain entropy idea and exact pairwise profile collision, but global geometric bound (1) handles all fixed radii and boundary effects.

## 4. Matching upper and exact coefficient
For N iid points, or arbitrary generic locations, the number of possible labelled graphs on N vertices on cube is at most exp(d N log N+O_d(N)) by Warren sign-pattern theorem on N(N−1)/2 squared-distance degree-two polynomials in dN variables, exactly source Thm1 proof; equality of distance with r is a zero-probability event. For torus use 3^d translates polynomials per pair, as source Thm4 proof, giving same leading coefficient (fixed d). For small N enlarge dimension-dependent constant. Thus torus upper d m log m.
Cube universal set U has all edges deterministically incident to any sampled x∈U, since μ(B_x)=1 and finite sample. In fact every point of D is in B_x for x∈U by continuity and full-support measure. Let I={i:X_i∉U}; record I using at most m bits (or m log2 nats). Conditional on I, graph fully determined by induced graph on these N=|I| labels, with arbitrary distribution but still at most Warren cardinality support. Then
 H(G_m)≤H(I)+E[dN log N+O_d(N)]
 ≤d E N log m+O_d(m)=d a m log m+O_d(m).
Upper matches lower.

For explicit cube U, farthest location from x in cube always a corner by coordinatewise convexity. Consequently U=D∩⋂_{corner v}B(v,r). Write c center. Its minimum possible farthest distance is √d/2, attained uniquely at c because farthest squared distance =Σ_i (1/2+|x_i−1/2|)^2≥d/4. Thus no universal volume for r≤√d/2, positive for r>√d/2 (contains centered radius r−√d/2 ball intersect D). If d≥2 and √d/2<r<√d set s=r−√d/2 strictly between 0 and √d/2. Choose unit u close enough to any diagonal corner direction that s||u||∞<1/2, but u not parallel to any corner direction (possible d≥2 and s<√d/2). Then x=c+su strictly inside D. For every corner v strict triangle inequality gives |x−v|<|x−c|+|c−v|=r, because u not aligned with c−v. By continuity extend x farther along u by a positive tiny amount, still interior D and strictly inside every corner radius-r ball. This point lies strictly outside centered ball B(c,s), and a small ambient open neighborhood shares those strict inequalities. Hence μ(U)>β(r) strictly. This disproves exactly the conjectured sharpness of source upper leading term for every such d,r while preserving their upper bound. In d=1 U=[1−r,r] for r≥1/2, yielding μ(U)=2r−1, agreeing source. On torus any allowed r<diam leaves positive volume beyond r from every x, so U empty.

## 5. Exact unlabelled/structural leading entropy
Exchangeability of labelled sampled graph implies that conditional on unlabelled structure S_m, its distinct labellings are equiprobable; their number is m!/|Aut(G_m)|. Therefore
 H(G_m|S_m)=log(m!)−E log|Aut(G_m)|.
We show E log|Aut(G_m)|=(1−a)m log m+o(m log m).
Lower: all sampled universal points (count U_m) are universal vertices and any permutation of them fixes graph up to automorphism. Thus log|Aut|≥log(U_m!). Since U_m/m→1−a in probability, bounded ratio 0≤log(U_m!)/(m log m)≤1 and Stirling imply expectation coefficient at least1−a (including a=1, lower trivial).

Upper: take k=⌊m/log m⌋ landmarks, using natural log for k and m large enough 1≤k<m. For any realized graph, automorphism group acts on ordered list of first k vertices with orbit size ≤m^k. Its stabilizer fixes all those landmarks individually. Every nonlandmark vertex then must map to a nonlandmark with identical adjacency profile to landmarks; partition remaining vertices into classes with sizes N_1,N_2,… . Stabilizer embeds in product symmetric groups on these classes (not necessarily equals). Hence
 log|Aut(G_m)|≤k log m+Σ_j log(N_j!)≤k log m+Σ_{i>k} log L_i,
where L_i is size of its profile class among nonlandmarks. Conditional on X_i=x and on landmarks, remaining nonlandmark iid locations, so
 E[L_i|X_i=x]=1+(m−k−1) E p_k(x)
 ≤1+C_x m k^−d for active x.
Conditional Jensen gives E[log L_i|X_i=x]≤log(1+C_x m k^−d)=o(log m) for each active x, since d≥1; for d=1 m/k=O(log m), for d≥2 m/k^d tends zero. All x have 0≤log L_i≤log m. Dominated convergence over active x shows integrated conditional normalized mean→0 there. Universal region contribution bounded by μ(U)=(1−a). Thus
 limsup E log|Aut|/(m log m)≤limsup k/m+1−a=1−a.
Matching lower proves exact. Subtract from Stirling log(m!)∼m log m to get H(G_m|S_m) coefficient a. Then subtract label conditional entropy from already established H(G_m) using H(S_m)=H(G_m)−H(G_m|S_m). This is exact all d and r and strengthens source Cor1 lower order bound to leading coefficient (d−1)a. No asymmetry claim; twin vertices and universal block allowed.

## 6. Limits and attribution
Source Theorems1,4 upper bounds via Warren and McDiarmid–Müller disk graph enumeration and source conditional entropy lower framework explicitly credited. Theorem3 interval exact already known, not a new result; Theorem6 small torus radius exact already known, not claimed first. Distinct results are the complete fixed-radius torus extension, corrected cube leading constant all dimensions (including strict failure of original large-r conjecture), and structural leading entropy using small landmark stabilizer. Radius varying with m remains open here; constants c_x may degenerate with r and source hypotheses may differ. No exact O(m) second-order lower on cube claimed, no automorphism triviality, no compression construction, no entropy theorem for arbitrary nonuniform domains. Conventional searches and internal ID checked before serious work, no exact external prior found but not a priority conclusion. No repo edits, independent audits required.
