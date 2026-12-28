# Inradius quasiconcavity for a single movable vertex in every convex polygon

Two independent internal mathematical audits passed (one reviewer authored the narrower quadrilateral theorem, not this extension); priority remains provisional. This extends the exact17731B quadrilateral inradius proof by Geometry lane, [Quadrilateral-Inradius.md](Quadrilateral-Inradius.md), independently cold-passed by this author. It answers an unrestricted number-of-sides extension of source conjecture; not a second first resolution of the quadrilateral question. Source Nina Amenta, Marshall Bern, David Eppstein, *Optimal Point Placement for Mesh Smoothing*, J Algorithms30(1999)302–322, DOI10.1006/jagm.1998.0984, arXiv:cs/9809081v1 (Sept24 1998), https://arxiv.org/pdf/cs/9809081, §4 physical p8 lines499–502 explicitly asks quadrilateral inradius feasible regions. Triangles prior source §3. Important modern adjacent direct prior René Brandenberg, Bernardo González Merino, Mia Runge, *A complete system of inequalities for the diameter, in-, and circumradius in the 3-dimensional Euclidean space*, arXiv:2509.05028v1, Sep5 2025, https://arxiv.org/html/2509.05028v1, Lemma3.3 lines166–169 and Theorem1.2: inradius quasiconcavity of n-simplices sharing a fixed facet for arbitrary full-dimensional gauge body C. Also recalled in arXiv2606.15823 Prop2.5. That proof relies on common facet tangency of optimal inballs and does not establish arbitrary fixed non-simplex planar chain. Our theorem is all planar convex polygons but Euclidean disks only, no arbitrary gauge or higher-dimensional non-simplex claim. Classical polyhedral Minkowski sums and Tietze–Nakajima local-to-global convexity credited. Direct conventional searches "inradius moving vertex convex polygon quasiconcave", "inradius convex feasible regions polygon" found source and BGR simplex prior, not arbitrary polygon theorem. Direct specialty wider aliases pending; original source and current repo gate handled by root and Prior for same-program quadrilateral, no first-discovery claim. Parent authorized this extension and Geometry explicitly agreed not duplicate; Geometry independent exploratory million random hulls, 181410 admissible pentagon+ midpoint pairs, no numerical violation, not needed for proof.

## Theorem
Let P be a fixed strictly convex planar polygon with at least three vertices, and A,C consecutive vertices on one edge AC. Let D range over points on the opposite open side of line AC from P such that inserting D between C and A into the boundary list of P yields a strictly convex polygon Q(D)=conv(P∪{D}). Then for every r≥0 the set of such D with Euclidean inradius R(Q(D))≥r is convex. Same holds on closure of admissible set, interpreting Q as convex hull even weak degeneracies. Equivalently the inradius is quasiconcave on the entire fixed cyclic-order domain for any number m≥4 of polygon vertices with one movable. Triangle case is known. Consequently mesh smoothing with fixed upper bound on polygon face complexity, on a compact convex admissible domain and source exact constant-complexity algebraic model, admits the same dimension≤5 quasiconvex GLP program for maximizing minimum inradius. We do not claim optimum attainment outside compact domains, exact bit-complexity, or a uniform primitive-count linear algorithm when individual face size is unbounded. No multiple independently moving vertices, arbitrary inner gauge, or 3D non-simplex assertion.

## 1. Normalization and feasible domain
Normalize A=(-1,0), C=(1,0), fixed P in y≤0, all its other vertices strictly below line AC (strict convexity). Boundary chain A,B_1,...,B_k,C, k≥1. Let B_1=(b_1,-h_1), B_k=(b_k,-h_k), h_i>0. Define α_A=(b_1+1)/h_1 and γ_C=(1-b_k)/h_k, with neither sign nor sum assumed positive (unlike triangle case). For D=(x,y), y>0, use projective coordinates u=(x+1)/y, v=(1-x)/y, inverse y=2/(u+v), x=(u−v)/(u+v).
Strict admissibility is exactly
 Ω={u>−α_A, v>−γ_C, u+v>0}.                                      (1)
Indeed endpoint convex turns at A,C give these inequalities by cross products of adjacent fixed and moving sides; turn at D positive since above AC; all fixed internal turns positive. Original polygon list is simple because P and triangle ACD lie on opposite sides of AC and meet along that diagonal. Hence positive local turns imply strictly convex polygon (standard simple polygon characterization). Conversely any admissible polygon forces signs. Therefore Ω open convex, possibly unbounded. Projective map and inverse take line segments to line segments in either direction, with positive reparameterization: at D_t=(1−t)D_1+tD_2, projective image weights ((1−t)y1/y_t,t y2/y_t), each reaches endpoints and varies continuously. It suffices to prove convexity in Ω. Also
 Q(D)=P∪triangle ACD.
For points in top triangle, inequalities Y≥0, X+1≥uY, 1−X≥vY; hence decreasing u,v componentwise while staying in Ω expands it and preserves disk feasibility (useful for connectedness).

The case r=0 is Ω. Fix r>0 henceforth.

## 2. Fixed offset polyhedron + moving offset wedge
For a disk center (X,Y), let F be the fixed closed polyhedron of centers satisfying signed distance ≥r to every supporting side of P except AC. F is fixed by P,r, independent of u,v. If F empty there is no feasible point. The defining normals span R² (chain has ≥2 nonparallel sides), so its recession cone has no line; standard finite-dimensional Minkowski–Weyl permits representation
 F=conv{P_1,...,P_l}+cone{R_1,...,R_j}
where finitely many vertices P_i (at least one), finitely many recession rays R_j (possibly none), even if F lower-dimensional. This standard elementary polyhedral representation is used rather than assuming F a two-sided wedge. Moving side inequalities
 X+1−uY≥r U,    1−X−vY≥r V,   U=sqrt(1+u²), V=sqrt(1+v²).
Their intersection is a downward wedge with apex O=(X_D,Y_D):
 Y_D=(2−r(U+V))/(u+v), X_D=1−rV−vY_D=−1+rU+uY_D.
Let C=C(u,v)={ (q z,z): z≥0, −v≤q≤u}, a closed upward pointed full-dimensional cone (since u+v>0), so moving wedge=O−C.
Feasible iff F intersects O−C, equivalently
 O∈Q:=F+C.                                                        (2)
Here Q is closed polyhedron by finite Minkowski–Weyl, nonempty full-dimensional including a translate of C. Inward normals of its supporting halfplanes must belong to dual C*={n:n·c≥0 ∀c∈C}; extremes of C* have normals n_+=(1,v), n_−=(−1,u). (Check n_+·(-v,1)=0, n_+·(u,1)>0, n_− opposite extreme.)

We need exact finite criterion for (2):
(A) For each given fixed offset halfplane n·z≥c of F whose inward normal n lies in C*, require n·O≥c.
(B) Require n_+·O≥inf_F n_+·z and n_−·O≥inf_F n_−·z (automatic when inf −∞).
Necessity: every point F+C satisfies. Sufficiency: every facet of full-dimensional Q has inward normal n∈C*, finite attained minimum over Q. If n on boundary of C*, it is positive multiple of n_+ or n_− and min_Q n·z=min_F (since cone min0), hence (B). If n interior C*, unique cone minimizer0; therefore the exposed face of Q consists of exactly the exposed face of F. For a Q facet this face is one-dimensional, segment/ray/line (line excluded by recession pointed, but unnecessary). Pick a relative interior point of this face. Any active fixed inequality of F there has normal parallel to n (since a nontrivial face segment through point in that line satisfies both local directions). If none has inward normal positive multiple of n, they all point opposite or are absent, so a sufficiently small movement in direction −n satisfies every active inequality and preserves positive slack of all inactive inequalities, contradicting minimality n·z. Thus at least one given fixed normal positive multiple n is active with same support bound, and (A) enforces that facet. Full-dimensional polyhedron is intersection of its facet halfplanes (or entire plane if no facets), so (A),(B) suffice. This covers bounded/unbounded F, and lower-dimensional F point/segment, without a full-dimensional assumption on F.

## 3. The two moving-normal tests are always locally convex individually
For n_+, n_+·O=1−rV, so (B) is one-variable test
 inf_{(X,Y)∈F}(X+vY)+r sqrt(1+v²)≤1.                              (3)
Using finite vertex/ray representation of F, this holds iff at least one ray R_j=(a_j,b_j) satisfies a_j+v b_j<0 (unbounded below), OR some vertex P_i=(x_i,y_i) satisfies x_i+v y_i+r sqrt(1+v²)≤1. If no negative ray then the min is attained by a vertex; if negative then inf−∞. Each ray condition is an open halfline/all/empty interval, each vertex condition convex one-variable sublevel hence closed interval/all/empty. Thus allowed v-set is finite union of intervals. ANY finite union of intervals is locally convex at each point it contains: discard intervals whose closure misses the point and choose sufficiently small neighborhood avoiding them; intervals whose closure contains the point occupy one or both sides without holes; together with the point itself their local union is an interval (possibly half-open). Consequently (3) defines locally convex strip in (u,v) at every feasible point. Right moving-normal test identical by exchanging A,C and x↔−x (u↔v). No claim either union globally convex; relative full feasibility is addressed later. Including exact support-domain switches and unbounded F essential here.

## 4. Fixed normals vertical or with nonzero horizontal component
A fixed normal n=(0,n_y) belongs to C* only if n_y>0 (nonzero); its constraint is Y≥y0 for some fixed offset y0. Condition at O is r(U+V)+y0(u+v)≤2, convex sublevel. It is always relevant if n_y>0, never otherwise.

For n_x>0, normalize fixed original supporting line as X+αY≥c0, so offset constraint is X+αY≥c0+r A0, A0=sqrt(1+α²). Since A=(-1,0) belongs to P, c0≤−1, equality if side through A. Its normal lies in C* iff α≥v (since min slope −v; automatic u+α>0 then). Thus fixed test (A) reads:
 if v≤α, X_D+αY_D≥c0+r A0; if v>α, no restriction.
If v>α it is absent on neighborhood. If v<α and inequality strict, likewise locally satisfied. Need only active feasible boundary with v≤α. (n_x<0 symmetric by reflection; applies regardless of original side location.)

## 5. Hard fixed-normal active boundary, strict interior of dual cone
Let v<α, s=u+α, t=α−v so 0<t<s. Let
 g(z)=sqrt(1+(z−α)²), A0=g(0),
 β=(−1−c0)/r≥0,   C_*=(1−c0)/r−A0=2/r+β−A0,
 F_β(s)=[g(s)−A0+β]/s for s>0, F_0(s) same β=0.
Then U=g(s), V=g(t). Substituting O formula into fixed constraint:
 1−c0−r[g(t)+A0]+tY_D≥0.
Multiplying by s−t>0, simplifying 
 s[1−c0−r(g(t)+A0)] + t(2−(1−c0))−r t[g(s)−A0]≥0,
equivalently
 g(t)+t F_β(s)≤C_*.                                               (4)
Check β term: 2−(1−c0)=1+c0=−rβ; sign positive inside left F_β as claimed.
At feasible equality define w=(C_*−g(t))/t=F_β(s). Then g(s)=A0−β+s w, g(t)=2/r+β−A0−t w, so exactly
 Y_D=−r w.                                                       (5)

Crucial geometric improvement: since v<α and s=u+α>0, fixed inward normal lies strictly inside C* (positive on every nonzero cone vector). At feasible equality, there exists disk center Z∈F with O=Z+c, c∈C. Because both Z and O satisfy n·Z≥offset and n·O=offset, we have n·c=0 hence c=0. Thus O ITSELF is a valid disk center in the polygon. Both moving side lines are at distance exactly r from O by apex definition. Their perpendicular feet lie in the disk and hence in Q(D); each line meets Q exactly in its corresponding side AD or CD (strict convexity). Neither foot can be at a polygon vertex: a positive-radius contained disk touching a sharp vertex would have to have both distinct incident supporting lines tangent at that same point, impossible because its support line there is unique. Thus each foot lies in the relative interior of that moving side, with strictly positive height. Inward unit normals of moving lines are (1,−u)/U and (−1,−v)/V, so foot heights Y_D+r u/U and Y_D+r v/V. By (5),
 w<u/U=g'(s),   w<v/V=−g'(t).                                   (6)
This is the key to general remote fixed edges; unlike quadrilateral it does not assume apex is intersection of two fixed offset wedges. Strict positivity of tangency heights valid even if additional fixed contacts simultaneous.

Since F_β'(s)=(g'(s)−w)/s>0 at equality, F_β has a local smooth increasing inverse I_β near w, and near s,t equality condition (4) is exactly s≤I_β(w(t)) where w(t)=(C_*−g(t))/t. Need prove boundary strict concavity, even though F_β need not globally monotonic. Write z_s=g'(s)−w>0, z_t=−g'(t)−w>0. Since |g'|<1, w<1, z_t<1−w. The derivatives are
 I_β'=s/z_s,
 I_β''/I_β'=2/z_s−s g''(s)/z_s²,
 w'=z_t/t,  w''=−g''(t)/t−2z_t/t².                               (7)
These follow from implicit differentiation F_β(s)=w, no global inverse needed.

We now prove sharp sufficient inequality
 I_β''/I_β'≤2/(1−w).                                              (8)
For β=0, F_0 strictly increasing on s>0 by convex secant of g, range (−α/A0,1), explicit inverse
 I_0(w0)=2(α+A0 w0)/(1−w0²)
       =(α+A0)/(1−w0)+(α−A0)/(1+w0).
As quadrilateral proof, both terms in I'_0 positive; I''_0/I'_0 weighted average of 2/(1−w0),−2/(1+w0), thus ≤2/(1−w0). At the SAME s, w0=F_0(s)≤F_β(s)=w because β≥0, and both w0,w<g'(s)<1 (w0 strict secant, w strict (6)). Via derivative identity (7), inequality (8) is equivalent to
 s g''(s) ≥ 2(1−g'(s)) [ (g'(s)−w)/(1−w) ].
Right side nonincreasing in w on w<g'(s)<1, because derivative of ratio =(g'(s)−1)/(1−w)²<0. At w=w0 inequality holds by I0, so at larger w it holds as well. This proves (8) without requiring convexity/invertibility of Fβ outside the local branch.

Combining (7),(8), boundary curvature
 d²/dt² I_β(w(t))
 =−I'_β/t² [t g''(t)+2z_t−(I''_β/I'_β)z_t²] <0,
since g''>0, I'_β>0, (I''/I')z_t²≤2z_t²/(1−w)<2 z_t. By continuity this strict concavity persists in a sufficiently small interval about the active t. Thus hypograph s≤Iβ(w(t)) is convex locally, and affine coordinate change preserves local convexity for fixed constraint inside dual. No assertion of the other inverse branch or inactive infeasible points.

## 6. Fixed-normal switching boundary v=α
At t=0=switch (s>0), condition (A) active in closed dual says 1−rA0≥c0+rA0, i.e. r≤(1−c0)/(2A0).
If strict then constraint locally satisfied wherever present, or absent; if r greater no feasible point on switch. Suppose equality and full feasibility. Then the fixed line X+αY=c0+rA0 and moving CD offset X+αY=1−rA0 coincide. EVERY feasible disk center Z must lie on this common line. The CD tangency foot of Z is in strict interior CD as above, giving Y_Z+r α/A0>0. The moving wedge implies Y_Z≤Y_D. Hence Y_D>−r α/A0. At switch C_*=A0 and A0−β=2/r−A0 (follow from (1−c0)/r=2A0). Using O formula at t=0,
 Y_D/r=(2/r−A0−g(s))/s=−F_β(s),
so Fβ(s)<α/A0=−F0(0), where F0 extends continuously at0 to −α/A0. In a neighborhood with t>0, (4) after divide t>0 becomes
 F_0(t)+F_β(s)≤0
since C_*=A0. It holds strictly for small positive t and nearby s by continuity and last strict inequality. At t=0 the fixed inequality holds with equality; at t<0 it is absent, since fixed normal outside dual cone. Thus this fixed-normal switch imposes no local restriction in the neighborhood of any feasible equality point. (Unlike the quadrilateral combined left constraint, here separate moving-normal test (3) handles any further restriction on t<0.) Right normals by reflection. This resolves all facet switches including remote side parallel to CD.

Together §§3–6 show each of finitely many necessary/sufficient conditions locally convex at every feasible point of Ω. Choose small common convex neighborhood within Ω; intersection with each is convex, hence full feasible set locally convex. We must still prove closedness and connectedness.

## 7. Relative closedness and global connectedness
Closedness in Ω: D varies continuously through projective inverse; Q(D)=conv(P,D) varies continuously in Hausdorff because convex combination yields distance at most |D−D'|; Euclidean inradius is 1-Lipschitz in Hausdorff on convex bodies via support function inequalities. Explicit: if disk center z radius R in K and d_H(K,L)≤ε, then h_L(e)≥h_K(e)−ε≥z·e+R−ε for all unit e, so disk radius max(R−ε,0) when positive contained in L; symmetry gives |R(K)−R(L)|≤ε. Thus radius superlevel relatively closed (can also deduce from polyhedron but no need).

Connectedness splits according to endpoint slopes α_A,γ_C in (1), NOT slopes of arbitrary active fixed edge. For any two feasible (u1,v1),(u2,v2):
Case α_A+γ_C≤0. Coordinatewise minima (u0,v0) satisfy u0>−α_A, v0>−γ_C hence u0+v0>−(α_A+γ_C)≥0. Thus in Ω, and decreasing coordinates expands Q, so both line segments to this common feasible point stay feasible. This covers fixed chain endpoint wedge closing upward and exact parallel case.

Case α_A+γ_C>0. For each feasible (u,v), intervals (−v,u) and (−α_A,γ_C) overlap by (1) and positive sums. Choose q in intersection. Entire polygon Q lies within strip |X−qY|≤1:
- D satisfies strict bounds by −v<q<u; A,C lie respective boundaries.
- Fixed P lies strictly to right of left boundary except A and strictly to left of right boundary except C. For A this follows because the tangent cone of convex P at A is generated by vectors B_1−A and C−A; linear form X−qY measured relative to A positive on both rays since b_1+1+q h_1>0 and 2>0. Thus all P\{A} strictly satisfy. At C same by q<γ_C and its cone generated by A−C and B_k−C. These are purely endpoint constraints and handle arbitrary lower chain, not assuming triangle.
A contained radius-r disk forces r≤1/sqrt(1+q²). Strict inequality because equality would force its two strip tangencies at unique A,C; impossible for positive disk in strict polygon at sharp vertex as before. Thus each selected q lies in common convex open interval
 I=(−α_A,γ_C) ∩ {q:r sqrt(1+q²)<1}.
For chosen q1,q2 interval between them compactly interior to I. Choose common ε>0 sufficiently small that (q+ε,−q+ε)∈Ω for all q in interval (uniform margin), below endpoint original pair coordinatewise at q1 and q2 (strict q inequalities), and top triangle for each of those pairs contains radius-r disk centered (qY*,Y*), Y*=r+1. Signed distances to moving sides of this disk center are
 (1−εY*)/sqrt(1+(q+ε)^2) and (1−εY*)/sqrt(1+(−q+ε)^2),
respectively, both >r by uniform strict margin in I, and Y*>r. Thus triangle top alone contains disk, hence feasible for whole Q. Decrease each original pair by straight segment to its respective smaller pair (same coordinatewise expansion) and connect the two smaller pairs along q↦(q+ε,−q+ε), an affine feasible path. This handles all α_A+γ_C cases and proves connectedness whenever nonempty.

## 8. Global convexity, closure, scope
For any two feasible points in Ω, their compact feasible joining path has convex hull compact inside Ω (finitely many strict affine bounds with uniform margins along path). Intersect feasible set with this compact convex hull (or larger compact convex subset of Ω). It is compact and locally convex, with endpoints connected by path. Its connected component containing them convex by classical Tietze–Nakajima theorem. Direct elementary argument: locally convex neighborhoods cover path, partition and replace small subarcs by segments to obtain rectifiable path. Minimize length within compact feasible intersection (nonempty paths), using arclength normalized equi-Lipschitz parametrizations and Arzelà–Ascoli; limit remains feasible and length lower semicont. Any short subarc contained in a convex local neighborhood can be replaced by chord, so shortest arclength path locally straight, hence globally straight by agreement of directions on overlaps. Thus segment feasible. Transform back by projective positive reparametrization to D. Every r≥0 covered. Closure: admissible set open convex/nonempty; approximate boundary points by strict points, inradius continuity yields endpoints radius≥r−ε, segment theorem then limit ε↓0. This does not assume projective coordinates defined on y=0 boundary.

For bounded face complexity, each inradius constraint constant-degree semialgebraic with disk center and radius and finite fixed/moving edges (square inequalities with sign retained); for compact convex placement domain of constant complexity or additional linear constraints, fixed d=2 GLP ≤5 from source Lemma2, hence source expected-linear primitive count applies. General unbounded polygon vertex counts may require nonconstant per-face primitive; only geometric quasiconcavity and finite oracle program asserted. Prior BGR simplex arbitrary gauge not duplicated, and no extension to arbitrary norm polygons proved here.

## 9. Cold audit checklist
Independent check of Minkowski facet sufficiency for lower-dimensional F, moving-normal finite union and switches, c0≤−1 sign, tangency-foot strictness at ALL feasible active points, local inverse Fβ curvature transfer via same s and w≥F0(s), parallel switch Fβ threshold, endpoint slope sum cases and fixed polygon strip containment, compact local-to-global. Geometry random trials not used. Candidate mathematically new relative to our quadrilateral antecedent but source priority provisional; no new first named conjecture count. No external submission/public edits.


Direct specialty registry and conventional source searches found no matching all-polygon result; BGR simplex and gauge case is prior. [Audit 1](Audit-All-Polygons-Energy.md) · [Audit 2](Audit-All-Polygons-Geometry.md).