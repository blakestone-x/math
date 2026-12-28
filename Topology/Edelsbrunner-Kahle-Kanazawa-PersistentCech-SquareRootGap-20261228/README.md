# All-dimensional persistent Čech upper bound by square-root-scale complement convexification

**Internally audited mathematical theorem; external priority and review provisional.** Source Edelsbrunner–Kahle–Kanazawa, Maximum persistent Betti numbers of Čech complexes, arXiv:2409.05241; published J Applied Computational Topology 10:5 (2026), DOI 10.1007/s41468-026-00233-3, §5 first question pp11–12, https://pmc.ncbi.nlm.nih.gov/articles/PMC12950030/pdf/ . The source proves linear n upper bound for fixed ε>0 and asks how far the ε-dependence can improve as ε→0. Its Theorem6 cubic snap bound gives O_d,p(n ε^(-dp)) for p≥1 and 0<ε<1. This manuscript supplies a different degree-independent exponent (d−1)/2. No claim that the exponent is sharp for all degrees, or that the source's separate strip-bound Eq(5) is settled. Vietoris–Rips complexes not included.

## Theorem

For every fixed dimension d≥1 there is C_d<∞ such that every finite nonempty A⊂R^d, |A|=n, every field of coefficients, every 0≤p<d and every 0<s<t, satisfies
```
rank[H_p(Cech_s(A)) → H_p(Cech_t(A))]
 <= C_d n max(1, (s/(t-s))^((d-1)/2)).
```
Here the Čech complex uses closed balls, and arrows are inclusion. The same statement holds for alpha complexes by natural nerve equivalences. For p=0 simply rank≤n, but the proof below controls reduced rank uniformly across all degrees. For d=2 it does not improve the trivial linear planar zero-persistence upper bound established elsewhere; the numerical gain is most meaningful d≥3. Combine with known finite-radius polynomial bound to get the minimum of the two bounds, not a claimed optimal crossover.

## Proof

Scale s=1 and write ε=t−1. Put η=min(ε,1), r=1+η/2. Let U_a = union_{z∈A} closed ball B(z,a) in R^d, and V_a = S^d\U_a, where S^d is one-point compactification of R^d. The added infinity belongs to every V_a. By natural finite convex-cover nerve theorem, persistent Čech rank equals the rank H_p(U_1)→H_p(U_t). Alexander duality for compact locally contractible subsets of S^d (these are finite semialgebraic unions) identifies reduced cohomology of U with reduced homology of its complement, naturally with reversed inclusions. By field duality, rank of reduced H_p(U_1)→H_p(U_t) equals rank of reduced H_{d-p-1}(V_t)→H_{d-p-1}(V_1). This is valid at exact endpoints for closed unions / open complements, no generic radii assumption. Thus it suffices to factor V_t⊂V_1 through an intermediate compact semialgebraic space X whose every reduced Betti number is O_d(n η^(-(d-1)/2)).

### Complement convexification at quadratic mesh

Choose axis parallel lattice cubes of side a=√η/(4√d), with Euclidean diameter δ=√η/4. Choose a large finite enclosing cube R aligned with the lattice, containing U_r strictly in its interior and separated from its boundary by several grid cells. For each closed lattice d-cube C inside R, let
```
P_C = conv(C ∩ {x : dist(x,A)≥r}),
```
with empty hull allowed. The set under the hull is compact and semialgebraic; the hull is compact and semialgebraic by Carathéodory and Tarski–Seidenberg. Define X as the union of all P_C together with S^d\int R.

For each site z∈A and any convex combination x=Σ λ_i x_i of points in C with dist(x_i,A)≥r, one has exact variance identity
```
|x-z|² = Σ λ_i |x_i-z|² - Σ λ_i|x_i-x|²
       ≥ r²-δ² > 1.
```
Every x_i and x is in C so variance ≤δ², and r²−δ²≥1+η+η²/4−η/16>1. Strict inclusion in V_1 therefore holds on entire closed hull. Outside R it holds by choice of R. Since t>r, every finite point with distance>t belongs either to its cell's input set or to exterior, and infinity belongs to X. Thus V_t⊂X⊂V_1 exactly. No discretization of primal union or linear mesh shift is used: squared-distance convexity is the quadratic improvement enabling δ~√ε. For t much larger than1 we only use η=1.

### Number of partial cells

Call C full if C⊂{dist≥r}, empty if C∩{dist≥r}=∅, partial otherwise. Let M be number of partial cells. Each partial closed cube has one point with dist≥r, another with dist<r, hence by continuity contains x with dist=r. For some site z, |x-z|=r, so every point of the cube is in the spherical shell {y: r−δ≤|y-z|≤r+δ}. Assign such a site to each partial cube. For each site the assigned cubes have disjoint interiors, volume a^d each, all lying in the indicated shell. Since r∈[1,3/2], δ≤1/4, shell volume ≤C_d δ. Thus M ≤ C_d n δ/a^d = C'_d n η^(-(d-1)/2). Touching or tangent cube/sphere intersections do not affect this counting argument; no generic grid shift required.

### Homology controlled by partial cells only

Let F be the union of full closed grid cubes with exterior S^d\int R. This is a finite polyhedral subcomplex of a cell structure of S^d obtained by adjoining the exterior closed d-cell to subdivision of R. R is a cube; its one-point-compactified exterior is a topological closed d-ball, glued along subdivided boundary. Because all boundary cells of R and their neighbors are full, the topology of ∂F is contained strictly inside R. Set G=closure(S^d\F); both F and G are unions of cells (G is union of the nonfull closed cubes), cover S^d, and intersect in ∂F. Any boundary point of F belongs to some full cell and some nonfull cell. The latter cannot be empty because the shared point is in the closed set {dist≥r}. It is therefore partial. Conversely it is unnecessary that each partial cell meet ∂F. At each grid vertex at most 2^d incident d-cubes, and each cube has at most 3^d faces. Hence ∂F, which is a subcomplex of grid faces, has O_d(M) cells (each boundary face lies in the closure of a partial cube). The reduced Mayer–Vietoris sequence for S^d=F∪G and H̃_j(S^d)=0 for 0≤j<d yields surjection H̃_j(∂F)→H̃_j(F)⊕H̃_j(G). Thus β̃_j(F) ≤C_d M in every such degree. If M=0, the same exact sequence gives zero in these degrees; no exceptional constant needed for reduced ranks. F contains exterior so nonempty.

Now attach nonempty P_C for partial cubes one at a time. Each P_C is compact convex and hence contractible. Its intersection with the union of all earlier pieces and F is a union of intersections with full cubes and earlier partial hulls, each compact convex (ignore empties). Only cubes with nonempty intersection with C can contribute: at most 3^d−1 distinct grid cubes meet C, counting all shared faces/edges/vertices. Exterior does not meet a partial cube by buffer choice of R. Thus the attachment intersection is a union of at most 3^d−1 compact convex sets. Its total reduced Betti number is bounded by a constant of d alone, e.g. 2^(3^d), from the finite convex-cover nerve theorem; alternatively repeated Mayer–Vietoris gives an exponential-in-#sets bound. All sets in this finite construction are semialgebraic, including exterior in the compactification (use stereographic coordinates), so a finite common triangulation ensures Mayer–Vietoris applies to the closed unions. If intersection empty, attaching increases β̃_0 by 1 and does not increase higher Betti numbers. Otherwise the exact sequence gives β̃_j increase at most dimension H̃_{j−1}(intersection) for j≥1 and no increase in β̃_0, with safe common O_d(1). Attaching all M partial hulls proves β̃_j(X) ≤C_d M for every 0≤j<d.

It follows that reduced persistent rank ≤C_d n η^(-(d-1)/2). Unreduced H_0 differs by one because all input sets nonempty; absorb in C_d n. For d=1 p=0 the direct bound n suffices. Undo scaling and obtain claimed estimate. The argument covers any finite A including repeated-coordinate degeneracies and arbitrary field; exact positive gap essential.

### Simpler independent top-degree verification

For p=d−1 and d≥2, Alexander dual identifies reduced persistent rank with number of bounded components of V_1 containing a point of V_t. (The unbounded component always has infinity and survives, and is removed by reduction.) In each such component select a point of distance exactly r=1+η/2 to A; existence follows by a path from a V_t survivor toward component boundary at distance1, or a segment to a nearest site until first boundary crossing. Any pair x,y thus chosen in distinct components must be separated by >c√η: for every z∈A and u∈[0,1], |(1-u)x+uy-z|²≥r²-u(1-u)|x-y|², so if |x-y|²<4(r²−1) the entire segment lies in V_1, contradiction. Each chosen point lies on radius-r sphere around some site, and separation ≥2√(r²−1) bounds count on each sphere by C_d η^(-(d−1)/2) through disjoint spherical caps or ambient shell packing. This verifies exactly the same bound top degree without convexification attachment. It also illustrates why linear rather than quadratic mesh loses a factor of two in scale exponent.

## Scope and priority

Direct §5 first question asks whether persistence of source lower constructions (even d ε~n^-2, smaller odd d) can be sharp or improved and notes much larger upper constant growth ε^{-d(d−1)} in top degree, Theorem6 proof yields ε^{-dp}. Our exponent (d−1)/2 improves every positive degree p, gives no exact matching lower in general, and does not claim order optimal for d≥3. Ordinary Čech maximum exponent min(p+1,ceil(d/2)) is established by Edelsbrunner–Pach, Discrete Comput Geom 2026 DOI 10.1007/s00454-025-00796-5 and credited; source fixed-gap linear bound and standard natural nerve/Alexander duality credited. The new feature is the quadratic convexification of complementary distance-superlevel cells and boundary-only counting, not a new duality principle. The equivalent alpha statement uses natural inclusions of alpha nerves through their geometric union, not VR. No general Rips extension, strip localization, exact optimal exponents or external endorsement.

Live repo code search for exact 2409.05241 no matches at time of investigation; direct published source and current author listing checked. Searches for persistent Čech epsilon square-root complement convexification/Alexander duality, Diderot exact title, and source-specific sharpening found no exact overlap, but do not certify absolute priority. Independent cold proof review passed; external acceptance not claimed.
