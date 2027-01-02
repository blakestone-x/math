# No polyhedral cone can occur in Soltan's translated-boundary problem

## Abstract

We show that in every dimension \(n\ge3\), no pair satisfying the hyperplanar translated-boundary condition of Soltan's Problem 8.11 can have a full-dimensional pointed polyhedral cone as either member. The other member is any line-free closed convex solid, with no regularity or boundedness assumption. Translating far along a codimension-two face of the cone gives an exact local limit equal to a dihedral wedge with \((n-2)\)-dimensional lineality. That wedge's two faces force mutually incompatible affine spans from fibers of the other solid when \(n\ge4\). In dimension three, the same argument forces a signed recession ray along every cone edge and, using the planar wedge's two perpendicular-coordinate foliation directions, an affine endpoint graph. The recession cones and the solids then have to be simplicial signed orthants, which we exclude by explicit violating translations for every sign pattern. Thus the corrected quadratic-boundary classification has no counterexample of this polyhedral-cone kind; this complements the regular-cone theorem in which the cone is forced to be elliptic.

## 1. Statement and scope

**Theorem.** Let \(n\ge3\), let \(C\subset\mathbb R^n\) be a full-dimensional closed pointed polyhedral convex cone, possibly with a translated apex, and let \(K\) be a line-free closed full-dimensional convex solid. There exists a translation vector \(a\in\mathbb R^n\) with \(K\ne a+C\) such that
\[
                              \partial K\cap(a+\partial C)
\]
is not contained in any affine hyperplane.

This excludes one polyhedral cone in the literal hypothesis of Problem 8.11 of V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, printed p.158, DOI 10.17398/2605-5686.39.2.135, actual author PDF https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf . The literal homothety claim is already disproved by the elliptic cone/hyperboloid mixed-level counterexample [N]. The weaker possible quadratic-boundary assertion motivates ruling out nongeneric types. Theorem 8.9 of Soltan's survey credits Goodey's compact-body case and Theorem 8.10 the single-body homothetic-copy result. We also credit Soltan's actual 2015 *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159, for the single-body setting. Those concern a known homothetic pair; here the two solids are initially arbitrary apart from one being a polyhedral cone. In the regular-cone companion [R], a cone with a locally \(C^{1,1}\) compact base, or with two positive regular base jets, is forced to be elliptic by a different argument. The present proof works also when the cone is entirely polyhedral and has no such jets. It does not assert the result for every arbitrary nonsmooth nonpolyhedral cone.

By common translation normalize the apex of \(C\) to zero; the condition is invariant under common invertible affine transformations, since translations remain translations and affine hyperplanes and lines are preserved. Suppose for contradiction all its noncoincident translated boundary intersections with \(K\) are hyperplanar. We will use this only to derive an analogous condition with dihedral wedges, then obtain the contradiction.

## 2. Exact dihedral wedge limit at a ridge

Write an irredundant facet description of the full-dimensional pointed polyhedral cone:
\[
                       C=\{x:\ell_i(x)\le0,\ 1\le i\le N\},
 \tag{1}
\]
with nonzero linear functional outward inequalities and distinct facets. A codimension-two face of a full-dimensional polytope or pointed polyhedral cone is called a ridge. Every such ridge is the intersection of exactly two facets. One justification is to choose a compact base of the pointed cone by a strictly positive functional, so the ridge corresponds to a codimension-two face of the base in its affine space (if \(n=3\), a vertex of the polygonal base). The elementary polytope ridge fact follows by intersecting a small transverse two-dimensional affine slice through the relative interior of the face: its local proper convex planar angle has exactly two boundary rays; the two active distinct irredundant facets correspond precisely to those rays. Equivalently the normal cone at a relative interior point of a codimension-two face is two-dimensional, and its two extreme rays are exactly the normals of containing facets in an irredundant facet description. This yields the ridge fact also directly. Ridges exist since a full-dimensional pointed polyhedral cone with compact base of dimension \(n-1\ge2\) has a base ridge. In \(n=3\), every extreme ray of the cone is such a ridge.

Fix one ridge and a nonzero \(w\) in its relative interior. Let \(\ell_1,\ell_2\) be the two active facet functionals, reordering the list. Then
\[
          \ell_1(w)=\ell_2(w)=0,\qquad
          \ell_i(w)<0\quad(3\le i\le N).
\]
The strict inequalities follow because a facet not containing the ridge cannot contain its relative-interior point. Put
\[
                         T=\{x:\ell_1(x)\le0,\ \ell_2(x)\le0\}.
 \tag{2}
\]
The distinct adjacent facet functionals are linearly independent (otherwise their supporting hyperplanes coincide, or oppose and preclude full dimension). Thus \(T\) is a dihedral wedge; its lineality space is \(L=\ker\ell_1\cap\ker\ell_2\), dimension \(n-2\).

For every fixed translation \(b\) and every bounded ambient set \(B\), the solids \(b-Rw+C\) and \(b+T\) have exactly the same intersection with \(B\) for all sufficiently large \(R\), and their boundaries agree there. Indeed membership in \(b-Rw+C\) requires
\(\ell_i(x-b)+R\ell_i(w)\le0\). For \(i=1,2\), these are exactly the two inequalities of \(b+T\). Every other inequality is strictly satisfied on the bounded set for all sufficiently large \(R\), because \(\ell_i(w)<0\). Thus at any point of \(B\), in a small neighborhood, the only active inequalities are those of (2), giving the exact boundary agreement too (one of the two active inequalities must be zero and both satisfied).

Consequently the original hypothesis implies:
\[
      \text{for every }b,\quad
      \partial K\cap(b+\partial T)\text{ is contained in an affine hyperplane}.
 \tag{3}
\]
If not, choose \(n+1\) affinely independent intersection points; they lie in a fixed bounded set. Their membership in \(\partial K\cap(b-Rw+\partial C)\) is exactly preserved for large \(R\). There is at most one \(R\) for which \(K=b-Rw+C\), because equality at two scales would make \(C\) invariant under a nonzero translation along \(w\), and iterating a translation invariance in both signs gives a whole affine line in \(C\), contrary to its pointedness. Choose a sufficiently large \(R\) not equal to that exceptional value. The original condition then forbids these independent intersection points, contradiction. This proves (3).

Choose ambient linear coordinates \((s,r,y)\) with \(s=\ell_1(x)\), \(r=\ell_2(x)\) and \(y\in L\simeq\mathbb R^{n-2}\), using any linear section of the surjective map \(x\mapsto(\ell_1(x),\ell_2(x))\). In these coordinates arbitrary translates of \(T\) are exactly
\[
                               T_{a,b}=\{s\le a,\ r\le b\},
 \tag{4}
\]
with \(y\) unrestricted and arbitrary real \(a,b\). In particular (3) asserts that the boundary intersection with every such translated wedge is hyperplanar. No orientation or orthogonality of the coordinate axes beyond this linear change is needed.

## 3. Fiber geometry rules out these wedges in dimensions at least four

Let \(\pi(x)=(s,r)\), and \(\Omega=\operatorname{int}\pi(K)\subset\mathbb R^2\). It is nonempty, convex and open, since \(K\) is full-dimensional and the linear projection is onto. We do not assume \(\pi(K)\) is closed. Every \(z\in\Omega\) has an ambient interior point of \(K\) in its fiber: use an interior point \(p\in K\) and a point of \(\pi(K)\) slightly beyond \(z\) along the ray from \(\pi(p)\) through \(z\), possible by openness of \(\Omega\); lift the latter point and take the strict convex combination with \(p\) projecting to \(z\). Such a strict convex combination is interior because \(p\) contains an inner ball. The case \(z=\pi(p)\) is immediate. Therefore
\[
                     K_z=K\cap\pi^{-1}(z)
\]
is a full-dimensional closed convex set in its affine fiber space \(z+L\), line-free, and its relative boundary there is contained in \(\partial K\). In fact an ambient interior point of \(K\) in that fiber is relative interior, so any relative boundary point cannot be ambient interior; the reverse relative-boundary identity also follows from supporting planes because the fiber meets interior.

If \(d=\dim L=n-2\ge2\), the relative boundary of each \(K_z\) affinely spans its whole fiber. The elementary reason is worth recalling: a full-dimensional line-free closed convex set in dimension \(d\ge2\) cannot have boundary contained in a hyperplane of its own space. Otherwise its interior on at least one of the two connected complementary halfspaces would be that entire halfspace (no boundary there), which contains lines. If the relative boundary had smaller affine span, place it in a hyperplane and get the same contradiction.

Choose a corner \((a,b)\in\Omega\) and \(\epsilon>0\) sufficiently small that
\[
             z_0=(a,b),\quad z_1=(a-\epsilon,b),\quad
                         z_2=(a,b-\epsilon)
\]
all belong to \(\Omega\). These are affinely independent in the plane of \((s,r)\) coordinates and all lie on the boundary of the wedge quadrant (4). For each \(j\) the relative boundary points of \(K_{z_j}\) are in \(\partial K\cap\partial T_{a,b}\). Their union spans the whole ambient space affinely: one of the fiber boundary sets already spans its \(d\)-dimensional affine space parallel to \(L\), and adjoining a point from each of the other two fibers adds two independent projected differences. Thus their affine span has dimension \(d+2=n\), contradicting (3).

This proves Theorem for every \(n\ge4\), by the single ridge chosen above. In fact this part applies even to any cone which has just one exact local dihedral-wedge ridge limit as in Section 2. We do not require such an additional hypothesis in the polyhedral case.

## 4. The three-dimensional wedge obstruction and affine endpoint graphs

It remains to treat \(n=3\), when \(L\) is a line, namely the ridge ray's linear span. The following conclusions apply to every ridge separately because (3) was proved for every chosen ridge.

Let \(w\) be any nonzero generator of \(L\). If neither \(w\) nor \(-w\) belongs to \(\operatorname{rec}K\), then each nonempty fiber of projection along \(L\) is a bounded closed interval: an unbounded interval would contain a ray in one of these two directions, which would then be a recession direction of the closed convex set. The latter implication follows by taking limiting convex combinations with that ray: if \(x_0+\lambda w\in K\) for all \(\lambda\ge0\), then for any \(x\in K\) and \(t\ge0\), the points \((1-t/\lambda)x+(t/\lambda)(x_0+\lambda w)\) for large \(\lambda\) converge to \(x+tw\in K\). Since each fiber over \(\Omega\) has interior in its line, its two endpoints are distinct and lie in the ambient boundary. Thus each such fiber's boundary spans \(L\), and the same three noncollinear projections as in Section 3 give an ambient spanning set of intersection points with a wedge, impossible. We conclude that one of \(w,-w\) belongs to \(\operatorname{rec}K\). Both cannot do so by line-freeness. Choose the generator \(v\) of \(L\) in the actual recession direction.

Use coordinates \((s,r,t)\) with \(t\) increasing along \(v\), keeping the wedge projection unchanged. Then every nonempty \(t\)-fiber of \(K\) is an upward ray with a finite lower endpoint. It cannot be a complete line because \(K\) is line-free; an upward recession direction belongs to every fiber. Write that graph on the open convex projection interior \(\Omega\) as
\[
                          t=f(s,r).
\]
The function is convex and finite, hence locally Lipschitz. Each graph endpoint is in \(\partial K\).

### 4.1 The wedge property forces separate affineness

On any open rectangle with closure in \(\Omega\), consider one corner \((a,b)\) in the rectangle. All graph points of \(f\) projecting to the two left/downward segments
\[
                      s=a,\ r\le b;\qquad r=b,\ s\le a
\]
within that rectangle are in \(\partial K\cap\partial T_{a,b}\). These segment projections contain noncollinear points of \(\mathbb R^2\) (take the corner and one interior point on each segment). By (3) their graph points lie in a plane, which must be nonvertical: a vertical plane would project to an affine line and cannot contain these projections. Therefore they lie on the graph of an affine function of \((s,r)\). In particular \(f\) is affine along each such individual projected segment.

Fixing any \(a\) in the horizontal range of the rectangle and taking \(b\) arbitrarily high within its vertical range proves \(r\mapsto f(a,r)\) is affine throughout that range: any compact subinterval lies in a segment with a higher chosen \(b\), and overlapping affine restrictions agree. Likewise for fixed \(b\), \(s\mapsto f(s,b)\) is affine on the horizontal range. Thus on a rectangle \(f\) is separately affine in its two variables. This gives the exact form
\[
                            f(s,r)=A s r+B s+D r+E.
 \tag{5}
\]
One way to see it is choose any two distinct \(s\)-values inside the rectangle. Affineness in \(s\) determines its two affine coefficients from the functions of \(r\) on those two lines; both functions are affine in \(r\), giving (5). Convexity of \(f\) then forces \(A=0\), since the Hessian of the smooth polynomial (5) would otherwise be the indefinite matrix with off-diagonal entries \(A\) and zero diagonal entries. One can equally use the two directions \((1,1)\) and \((1,-1)\) to see that both directional second differences cannot be nonnegative unless \(A=0\).

These local affine functions agree on overlapping open rectangles; any two points in the connected convex \(\Omega\) can be joined by a path of such overlapping neighborhoods. Thus there is one global affine endpoint function \(f\) on \(\Omega\), extending affinely to the whole projection plane.

### 4.2 Exact global decomposition over the closed projection

Put \(D=\overline{\Omega}=\overline{\pi(K)}\), since a convex set of full dimension has closure equal to the closure of its interior. We have
\[
                  K=\{(z,t):z\in D,\ t\ge f(z)\},
                         \qquad z=(s,r) .
 \tag{6}
\]
Indeed for every \(z\in D\), choose \(z_j\in\Omega\) converging to it; the endpoint points \((z_j,f(z_j))\in K\) tend to \((z,f(z))\) since \(f\) is now affine and finite everywhere. Closedness gives that point in \(K\), and recession along \(v\) gives the whole upward fiber. Conversely any point of \(K\) has projection in \(D\). Approximate it by strict convex combinations with an ambient interior point, whose projections are in \(\Omega\), so their heights are at least \(f\) of those projections; take the limit to prove the inequality. This also proves projection closedness here, rather than assuming it.

In particular \(K\) admits the exact decomposition
\[
                        K=F_v+\mathbb R_+ v,\qquad
          F_v=\{(z,f(z)):z\in D\},
 \tag{7}
\]
where \(F_v\) is a closed convex face in the affine supporting plane \(t=f(z)\), transverse to \(v\), and has full dimension two there (since \(D\) has interior). This is the key property obtained from each individual ridge wedge in dimension three.

The recession cone of (7) is
\[
                    C_K=\operatorname{rec}F_v+\mathbb R_+ v,
 \tag{8}
\]
and \(\operatorname{span}(\operatorname{rec}F_v)\) lies in the direction of that supporting plane, not containing \(v\). For explicit verification, write the affine graph as \(f(z)=\lambda(z)+c\). The recession directions \((z',t')\) of (6) are exactly those with \(z'\in\operatorname{rec}D\) and \(t'\ge\lambda(z')\): the inequalities suffice directly and necessity follows by starting from a lower endpoint and letting its ray parameter increase. The directions of \(\operatorname{rec}F_v\) have \(t'=\lambda(z')\). Subtracting that graph direction leaves a nonnegative multiple of \(v\) (after harmless choice of its vertical scale). This is (8).

As \(K\) is line-free, both \(C_K\) and \(\operatorname{rec}D\) are pointed. The ray \(\mathbb R_+v\) is an extreme ray of \(C_K\): if a nonzero point on it decomposes as two recession directions, their projected components in \(\operatorname{rec}D\) add to zero; pointedness forces both projected components zero, so both directions were on the same nonnegative vertical ray. Every other extreme ray of \(C_K\) lies in \(\operatorname{rec}F_v\), because a decomposition (8) with two nonzero components off the same ray would contradict extremality. The pointed cone \(\operatorname{rec}F_v\) is in a two-dimensional supporting plane and has at most two extreme rays (a pointed closed planar cone is a wedge, a ray, or zero). These observations imply that \(C_K\) has at most three extreme rays and is generated by at most those three directly from (8); no assertion about arbitrary infinite extreme sets is needed.

## 5. The three-dimensional polyhedral cone must give signed orthants, which are impossible

A full-dimensional pointed polyhedral cone in dimension three has at least three extreme rays, because its compact polygonal base has at least three vertices. Each extreme ray is a ridge, so Sections 2 and 4 apply to each of them. For every extreme ray of \(C\), a generator in one of its two signs is thus an extreme ray of \(C_K\). These assigned extreme rays are all different: distinct rays of a pointed cone cannot be collinear (opposite directions would violate pointedness), so sign changes do not identify them. Since \(C_K\) has at most three extreme rays by Section 4.2, \(C\) has exactly three and is a simplicial cone. Furthermore the three extreme rays of \(C_K\) are exactly those chosen signed rays and span the ambient space: the three generators of the full-dimensional simplicial cone \(C\) are linearly independent, and changing signs preserves that independence. By (8), the recession cone is generated by them (indeed the extreme rays in the supporting plane for one chosen \(v\) must be the two others).

Let \(v_1,v_2,v_3\) be these signed generators of the recession cone \(C_K\). For each \(i\) the decomposition (7) gives a supporting plane for \(F_{v_i}\) whose direction contains both \(v_j\) with \(j\ne i\), by the property that all other extreme rays of \(C_K\) lie in \(\operatorname{rec}F_{v_i}\). This direction is therefore exactly their span (a two-dimensional plane), and is transverse to \(v_i\). In the linear basis \(v_1,v_2,v_3\) write the plane equation for \(F_{v_i}\) as \(x_i=d_i\). Equation (7) shows \(K\subset\{x_i\ge d_i\}\), since adding nonnegative multiples of \(v_i\) increases that coordinate. It also shows that for any point of \(K\) one can reduce its \(i\)th coordinate to \(d_i\), keeping the other two unchanged, and remain in \(K\) (use its representation as a point of \(F_{v_i}\) plus that multiple of \(v_i\)). Apply these three reductions successively to any starting point of \(K\). The result \(d=(d_1,d_2,d_3)\) in this basis is a point of \(K\). Since all positive rays generated by \(v_i\) are recession directions, and thus their whole generated cone is recession, \(d+C_K\subset K\). The coordinate lower bounds give the reverse inclusion. Therefore
\[
                                   K=d+C_K .
 \tag{19}
\]
We have shown the other solid is also simplicial, with each of its rays a signed version of one of \(C\)'s rays.

Translate \(K\) by \(-d\) (which only reparametrizes all translated intersection conditions) and make the common invertible linear change that takes the three original generators of \(C\) to the standard coordinate vectors. Its normalized form is now the positive orthant, and \(K\) is a signed orthant:
\[
            C=\{x_i\ge0,\ 1\le i\le3\},\qquad
            K=\{\epsilon_i x_i\ge0,\ 1\le i\le3\},
                  \quad\epsilon_i\in\{+1,-1\}.
 \tag{20}
\]
We give an explicit violating translation for every choice of signs.

### 5.1 At least one positive sign

Suppose some \(\epsilon_p=+1\), and let \(i,j\) be the other two coordinate indices (in either order). Choose the translation vector \(a\) with
\[
 a_p=0,\qquad a_i=-1,\qquad
             a_j=\begin{cases}1,&\epsilon_j=+1,\\-1,&\epsilon_j=-1.\end{cases}
 \tag{21}
\]
For \(K\cap(a+C)\) the allowed \(p\)-coordinate is \(x_p\ge0\), and the allowed \(i\)-coordinate interval is \([0,\infty)\) if \(\epsilon_i=+1\), or \([-1,0]\) if \(\epsilon_i=-1\). The allowed \(j\)-coordinate interval is \([1,\infty)\) if \(\epsilon_j=+1\), or \([-1,0]\) if \(\epsilon_j=-1\). All these intervals have nonempty interiors.

Because \(a_p=0\) and \(\epsilon_p=+1\), the entire common face with \(x_p=0\) and the other two coordinates in their allowed intervals belongs to both boundaries; its relative interior in the plane \(x_p=0\) has dimension two, so these intersection points affinely span that plane. But the point whose coordinates are \(x_p=1,\ x_i=0,\ x_j=a_j\) is also in \(K\cap(a+C)\): all lie in the listed intervals. It belongs to \(\partial K\) through \(x_i=0\), and to \(\partial(a+C)\) through \(x_j=a_j\). This point has \(x_p\ne0\). Thus the whole boundary intersection cannot lie in any plane. The solids for this translate are not coincident; indeed their \(i\)-coordinate constraints differ (one has boundary at zero, the other's lower coordinate bound is \(-1\)), and this is also evident from the intersection with an exterior boundary face in (21).

### 5.2 All three signs negative

Suppose \(K\) is the negative orthant. Take \(a=(-1,-1,-1)\). The overlap is the cube \([-1,0]^3\). Its points having at least one coordinate zero and at least one coordinate \(-1\) belong to both boundaries. For example the four points
\[
               (0,-1,-1),\quad (0,-1,0),\quad
               (-1,0,-1),\quad (-1,-1,0)
\]
are all such points and are affinely independent: relative to the first point their differences are \((0,0,1),(-1,1,0),(-1,0,1)\), forming a rank-three matrix. Hence the boundary intersection is not planar. The two solids are plainly not coincident (one opens in the negative coordinate directions, the other the positive directions).

These two cases exhaust all signs. They contradict the hypothesis in the normalized situation (20), which was derived using only the wedge consequences of that hypothesis. The dimension-three case is therefore also impossible, completing the theorem in every \(n\ge3\).

## 6. Scope and references

The proof uses no smoothness of \(K\) or of the cone. In dimension at least four, a single exact dihedral ridge limit and the two-dimensional projection argument suffice. In dimension three, the affine-graph conclusion for every extreme ray is essential and uses the fact that each extreme ray of a full-dimensional pointed polyhedral cone is a codimension-two face. The distinct signed extreme rays then force a globally simplicial cone; a local tangent wedge alone would not give that conclusion. We do not assume a general pointed cone is polyhedral or has such ridge limits, so the theorem does not exclude arbitrary nonpolyhedral cones. Together with the regular-cone extension, it covers substantial but distinct cone regimes.

[N] B. Stone, *A negative answer to Soltan's Problem 8.11 as stated*, January 2, 2027, immutable source https://github.com/blakestone-x/math/blob/60ad84f13be5e1116e1d5d5da49ad8928c59f2a2/Geometry/Soltan-Problem811-LiteralNegativeAnswer-LorentzConeHyperboloidSameQuadraticPart-20270102/proof.md . Mixed elliptic cone/hyperboloid pair and literal-negative distinction.

[R] B. Stone, *Soltan's corrected translated-boundary problem when one solid is a regular convex cone*, January 2, 2027, separate regular-base/two-positive-jets result. None of its proof is imported here.

[S] V. Soltan, *Classes of homothetic convex sets*, Extracta Mathematicae 39 (2024), 135–171, actual Problem 8.11 and preceding Theorems 8.9 and 8.10, pp.157–158. https://matematicas.unex.es/~extracta/Vol-39-2/910_Soltan_JL.pdf.

[S2] V. Soltan, *Convex hypersurfaces with hyperplanar intersections of their homothetic copies*, J. Convex Analysis 22 (2015), 145–159. Known single-body setting. https://journalofconvexanalysis.com/articles/jca22008/jca22008.pdf.

Standard facts used are the two-facet ridge property of convex polyhedra, projection of interior through a linear quotient (proved directly in Section 3), recession rays and elementary convex graph facts. The exact dihedral wedge limit, fiber affine-span obstruction, affine endpoint decomposition in dimension three and signed-orthant exclusion are given here in full.

## Verification and source screen

Four independent mathematical cold readings (root, prior, discovery, and comb) reconstructed the proof without identifying a gap. Focused current source searches and dual normalized full-corpus screening of WRS (14,045 entries) and AIRR (5,391 entries) on January 2, 2027 returned no exact match for this scope. The cited Soltan 2015 single-body theorem does not establish the arbitrary second-solid statement here. These are internal checks and scoped literature screening, not external peer review or an exhaustive priority certification.
