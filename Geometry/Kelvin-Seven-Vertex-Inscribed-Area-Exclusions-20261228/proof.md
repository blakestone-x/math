# Proof — concave edge-budget relaxation

Freeman–Hoehner–Ledford–Pack–Walters, [Surface areas of equifacetal polytopes inscribed in the unit sphere](https://arxiv.org/html/2212.12778v2), Conjecture 1.2, asks for the global regular-pentagonal-bipyramid maximum. Their Theorem 1.1 handles congruent triangular facets. Donahue–Hoehner–Li [arXiv:2005.13660v4](https://arxiv.org/html/2005.13660v4), §6, also states the seven-vertex target and proves the classical five-vertex result. The [nine-vertex result](https://arxiv.org/abs/2608.04392) concerns volume, not surface area.

## 1. Normalize the origin

Maximize the continuous surface-area functional over convex hulls of at most seven points in the closed unit ball. This is compact. A planar convex compact set in the ball has continuous surface-area functional at most $2\pi$ (twice its planar area); lower dimensions give zero, whereas the regular inscribed octahedron has area $4\sqrt3>2\pi$. Thus a maximizing hull is full-dimensional.

If a vertex is inside the ball, extend its ray from an interior point of the hull to the sphere, replacing the vertex by the farther point. The enlarged hull strictly contains the original and strictly increases surface area: by Cauchy's projection formula strict support increase on an open directional set gives strict projected-area increase on a positive-measure collection of planes. Having fewer than seven vertices also allows adding a sphere point outside the hull. Hence a global maximizer has seven distinct sphere vertices. If it does not contain the origin, a strict separating plane gives a direction $p$ and a constant $\delta>0$ with $p\cdot x\ge\delta$ for all hull points. Translate by a sufficiently small negative multiple of $p$: every vertex is now strictly inside the ball. A uniform dilation produces a strictly larger area, contradiction.

When the origin lies on the boundary, take $q=t e$ in the hull interior, $e$ unit, $0<t<1$, and write $x=s e+x_\perp$. The projective automorphism
$$F_q(x)=\frac{(s-t)e+\sqrt{1-t^2}x_\perp}{1-ts}$$
takes $q$ to 0; the denominator is positive throughout the unit ball, and
$$1-\|F_q(x)\|^2=\frac{(1-t^2)(1-\|x\|^2)}{(1-ts)^2}.$$
It has inverse with $t$ replaced by $-t$, and takes line segments to entire line segments with positive fractional-linear weights. Inverse images of supporting affine halfspaces follow by multiplying by the positive denominator. Thus the ball and sphere, hull face lattice, and each chosen facet triangulation are preserved. Choose interior $q\to0$; the maps tend uniformly to the identity, and surface area is continuous. Every fixed uniform strict gap proved with 0 interior for a given triangulation or face lattice extends to its boundary-origin case. This avoids the potentially invalid assumption that an ordinary radial perturbation preserves nonsimplicial facets.

## 2. Support integral and actual primal graph

Assume 0∈int P, vertices p_i on sphere. Support h(u)=max_i p_i·u>0 on S². Its normal cells C_i={u∈S²: p_i·u≥p_j·u all j}, equal spherical Voronoi cells for angular distance. Every C_i is in open hemisphere about p_i (since h≥positive constant) and p_i in interior of C_i (distinct unit vertices make p_i·p_i=1 strictly larger than p_i·p_j). Normal cell sides correspond to actual edges [p_i,p_j] and corner points to facet normals. For two distinct p_i,p_j creating edge, they are not antipodal: such a segment would contain origin and hence not on boundary. C_i,C_j shared side belongs to bisector p_i·u=p_j·u. Reflection across plane (p_i−p_j)^⊥ swaps p_i,p_j and fixes side pointwise, so the two triangular sectors obtained by joining sites to endpoints of that side are congruent. This requires no assumption about equal facet shapes or whether foot of perpendicular from sphere center is in facet. Every side has positive arc length, endpoints distinct, cells are convex in open hemisphere. Gnomonic projection from p_i identifies cell with a bounded convex Euclidean polygon containing 0 in interior. If two incident coplanar constraints refer to same facet normal, actual Voronoi vertices remain well-defined at higher-valence junction; do not invent positive sectors for missing edges.

Classical mixed-volume formula gives
    S(P) = ∫_{S²}(h²−(1/2)|∇_S h|²) dσ.
For smooth strictly convex bodies: S=3V(P,P,B), mixed area measure S(P,B) density (1/2)tr(∇²_S h+hI)=h+Δ_Sh/2; integrate by parts. For arbitrary polytope, smooth support by positive rotational convolution approximate identity + small ball (uniform h convergence, strong H¹ convergence for Lipschitz h by approximate-identity continuity, mixed volumes continuous). Thus formula holds. On C_i a.e., h=p_i·u and |∇ h|²=1−h² since p_i unit. Hence
    S(P)=(3/2)∑_i ∫_{C_i}(p_i·u)² dσ−2π. (1)

For each edge e=[p_i,p_j], take one sector from p_i to shared cell side, angular polar coordinates at p_i, radial distance R about p_i and azimuth ψ measured from normal direction to gnomonic line of side. Its line equation in tangent coordinates is x·n= tan δ, with δ=1/2 arccos(p_i·p_j) ∈ (0,π/2). Choose endpoints ψ_-<ψ_+ in (−π/2,π/2) (finite gnomonic side, line positive distance). This interval need not straddle 0; edge-foot-outside case gives both endpoints same sign. Boundary radius satisfies tan R(ψ)=tan δ / cos ψ, with all R∈(0,π/2). Set k=cos δ∈(0,1), t(ψ)=arcsin(k sin ψ)∈(−π/2,π/2); write ψ_±=c±θ and t_±=m±b. Map t strictly increasing with t'(ψ)=k cosψ/√(1−k²sin²ψ) ∈(0,1), so 0<b<θ<π/2. Sector area
    a=∫(1−cos R)dψ = 2θ−2b.
Sector moment integral of (p_i·u)² is (1/3)∫(1−cos³R)dψ. Substitution s=sinψ gives primitive
    ∫ cos³ψ /(tan²δ+cos²ψ)^{3/2} dψ
       = arcsin(k sinψ)−(1−k²) tan(arcsin(k sinψ)).
Therefore moment = (a+(1−k²)(tan t_+−tan t_-))/3. Every side contributes two congruent sectors, the sectors triangulate all cells without overlapping interiors, total ∑_e 2a_e=4π; incident azimuth sums at each p_i are ∑_e 2θ_e=2π. Substitution in (1) cancels area contribution:
    S(P)=∑_e (1−k_e²)(tan t_{e,+}−tan t_{e,-}).
For 7 vertices sum over vertex constraints gives ∑θ=7π/2; ∑a=2π implies ∑ b=5π/2. Even without simpliciality these statements hold for actual edge graph. Non-simplicial facets can be triangulated artificially if desired by inserting zero sectors θ=b=0 for false diagonals; g extends continuously there as 0. No positive contribution is associated with an artificial diagonal. Current numerical exclusions apply to genuine simplicial types (and any origin-inside polytope admitting their graph as an artificial triangulation).

## 3. exact isosceles envelope
Since sin(t_±)=k sin(ψ_±), sum/difference give
    sin m cos b = k sin c cos θ,
    cos m sin b = k cos c sin θ.
Let X=sin²m, K0=sin²b/sin²θ, K1=cos²b/cos²θ. Squaring and adding gives k²=K0+(K1−K0)X. Also tan t_+−tan t_-=sin(2b)/(cos²b−X); denominator positive because |m|+b<π/2. Thus the edge contribution is
    sin(2b) [(1−K0)−(K1−K0)X]/(cos²b−X).
Derivative wrt X has sign of (1−K0)−(K1−K0)cos²b. Since K1−K0=(1−K0)/cos²θ and b<θ, this is strictly negative. Consequently contribution ≤ 2(1−sin²b/sin²θ)tan b = 2g(θ,b), with equality exactly if m=0 (and c=0 by preceding identity). No assumption edge foot interior was used; it follows only in equality case. This is the exact edge-sector symmetrization, not the false claim that a planar triangular facet of fixed solid angle has maximal area when equilateral.

## 4. exact joint concavity
Write u=cot²θ>0, c=cos² b∈(0,1), D(b)=tan b−sin b cos b=sin³b/cos b. Then
    g=sin b cos b−uD,
    u'=-2cot θ(1+u), u''=2(1+u)(1+3u).
    g_θ=2cotθ(1+u) sin³b/cos b,
    g_b=−u sec²b+(1+u)cos2b.
Second derivatives:
    g_θθ=−2(1+u)(1+3u) D<0,
    g_θb=2sqrt(u)(1+u)(1−c)(1+2c)/c,
    g_bb=−2 sqrt(1−c)/c^{3/2} [u+2(1+u)c²].
A direct product-and-subtraction gives exactly
    det D²g = [8(1+u)(1−c)²/c²] [u−(1+u)c]².
Since b<θ, c>cos²θ=u/(1+u), determinant >0. Thus Hessian is negative definite on convex open domain; tangent hyperplanes are global upper bounds. Extend g continuously at origin (limit0), b=0, b=θ<π/2, and θ=π/2,b<π/2. Actual variables strictly interior. At boundary corner (π/2,π/2) g tends0 because 0≤g≤sin b cos b, so continuous on closed triangle. Origin-direction upper tangent: by concavity and limiting along ray b=rθ, g(θ,b)≤θ(r−r³), 0≤r≤1. Hence for any 0≤q≤1, concavity of r−r³ gives g≤2q³ θ+(1−3q²)b. This safely handles the zero-angle edges in relaxed optimizers without division by zero.

## 5. rigorous tangent certificate method
For a chosen weighted graph, select rational vertex potentials a_i and rational lambda, define s_e=a_i+a_j. At rational interior probe (t,z), set dθ=g_θ(t,z), db=g_b(t,z). By tangency, using 0≤θ,b≤π/2<1.571,
    g(θ,b)−s_e θ−lambda b ≤ g(t,z)−dθ t−db z+1.571(|dθ−s_e|+|db−lambda|)=C_e.
For near-zero probe, instead use origin tangent via q and bound
    C_e=1.571(max(0,2q³−s_e)+max(0,1−3q²−lambda)).
Summing gives
    S≤2[π∑_i a_i+(5π/2)lambda+∑ C_e],
valid globally for that graph, whether or not numerical primal optimizer is geometrically feasible.

### Exact graph representatives
All five triangulated types have the following face lists, in order T1,T2,T3,T4,T5:
[[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,3,5],[2,4,5],[3,4,6],[3,5,6],[4,5,6]],[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[1,3,4],[2,4,5],[3,4,5],[2,3,6],[2,5,6],[3,5,6]],[[0,1,2],[0,1,3],[0,2,3],[1,2,4],[2,3,5],[2,4,5],[3,4,5],[1,3,6],[1,4,6],[3,4,6]],[[0,1,4],[0,1,5],[1,2,4],[1,2,5],[2,3,4],[2,3,5],[3,0,4],[3,0,6],[3,5,6],[0,5,6]],[[0,1,5],[0,1,6],[1,2,5],[1,2,6],[2,3,5],[2,3,6],[3,4,5],[3,4,6],[4,0,5],[4,0,6]]]
Certificate checks use stable edge order: iterate faces in list order, emit sorted pairs [i,j] for first/second, first/third, second/third, retain first occurrence. Graph enumeration independently performed in JS from tetrahedron facet insertion, adding octahedral type at n=6 and bipyramid at n=7; canonical adjacency string minimum over all vertex permutations. Counts n4=1,n5=1,n6=2,n7=5. Reason completeness: source Freeman §4 cites exactly five seven-vertex simplicial types; every type except pentagonal bipyramid has degree-3 vertex, so deleting it produces a simplicial triangulation on six. Six-vertex degree≥4 implies every degree4 (Euler), complement a perfect matching hence octahedron; another type has degree3 and deletes to unique triangular bipyramid at five. Graph representatives distinguished by degree multisets, hence genuinely distinct.



## 6. Exact certificate results

The independent JavaScript interval certificate is in [check.js](check.js). It contains all three rational probe tables and uses outward rounding at scale $10^{18}$ for every interval operation, alternating Taylor intervals for trigonometric functions, and an exact Machin-identity rational bracket for $\pi$. The three certified upper endpoint integers (scaled $10^{18}$) are
7546332445329509906, 7460023724070359956, and 7496973756333302144. All are below the corresponding caps in the README. A rational square comparison verifies the regular pentagonal bipyramid area exceeds 7.5605. Probe selection is not part of the proof; only the interval-verified identities and inequalities are.

## 7. Low-edge and polygonal-face corollaries

Let $E$ now be the number of actual edges (not artificial diagonals). There are seven vertices of degrees $d_v\ge3$, and $\sum d_v=2E$. Define for a fixed real $\lambda$,
$$f_\lambda(\theta)=\max_{0\le b\le\theta}(g(\theta,b)-\lambda b).$$
Partial maximization over the convex triangular domain preserves concavity in $\theta$ (take convex combinations of maximizing pairs). Vertexwise Jensen applied to $g-\lambda b$ and $\sum_{e\ni v}\theta_e=\pi$, with edges counted twice, yields
$$S(P)\le \sum_v d_v f_\lambda(\pi/d_v)+5\pi\lambda.$$
The perspective $d\mapsto d f_\lambda(\pi/d)$ is concave for $d>0$. At fixed integer degree sum, repeated balancing of any two degrees differing by at least two can only increase the sum. For $E=11$ the balanced degrees are six 3s and one 4; for $E=12$, four 3s and three 4s. These are the only possible $E\le12$. Choose $\lambda=-0.5233221$ and tangent probes at $(1.0471976,0.7486938)$ and $(0.7853982,0.5603031)$ for the two degrees. For $\theta=\pi/d$, the tangent upper bound on $f_\lambda(\theta)$ is
$$g(t,z)-g_\theta(t,z)t-g_b(t,z)z
 +g_\theta(t,z)\pi/d +1.571\max\{0,g_b(t,z)-\lambda\}.$$
With exact outward-rounded arithmetic (included in the checker), the upper endpoint integers at scale $10^{18}$ for $E=11,12$ are 7489834042629515412 and 7537772330616824004. Both are below the target.

For a face with at least five vertices, triangulate every nontriangular facet by artificial diagonals, assigning zero angles to those extra edges. Its polygon is strictly convex because all vertices of the facet lie on a circle. A triangulated polygon with at least five vertices has two artificial diagonals sharing a triangle (its triangle dual is a tree with at least three nodes). Any artificial diagonal can be flipped inside its strictly convex quadrilateral to the opposite diagonal. The opposite diagonal cannot already be an edge elsewhere since it crosses the original diagonal in the facet interior.

If the triangulated type is T1, T2, or T3, the above certified bound applies. In T5, any artificial ring edge can flip to T2; otherwise flip an artificial spoke to obtain T4, which keeps the original face and hence the shared-triangle property. In T4 the only flippable edges leading to T5 are 05,35,03 in the given face labels, and no two of these share a triangle. All remaining flippable edges lead to T1 or T3. Therefore at least one of the two shared-triangle artificial diagonals yields an excluded triangulation. The exact edge lists and assertions are verified in [flips.js](flips.js). The zero-angle tangent proof applies unchanged, and §1 handles origin boundary.

## 8. Limitations and next question

T4 and T5 with genuine triangular faces, and nonsimplicial cases with 13 or 14 edges and only triangular/quadrilateral facets, are not fully eliminated. The present relaxation omits compatibility of shared physical facet heights, and it is not exact at the pentagonal bipyramid. Nothing here assumes that an arbitrary combinatorial pentagonal bipyramid has an equatorial planar belt, or that fixed-solid-angle planar triangles are globally area-maximized by equilateral triangles. The full seven-vertex conjecture remains open in this work.
