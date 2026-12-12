# A diameter-component cut and a witness-free rank-gap test for the shortest distance

**The conclusion is finite and applies at arbitrary cardinalities, subject to a structural test.** In particular one may take all diameter-active points as centers even when other strict hull vertices are present. Neither many vertices nor two convex layers by itself suffices for the theorem below. This extends the [batch 1253 support budget](../arbitrary-support-budget-1253/theorem.md), not the general resolution of Erdős–Pach #132. The classical convex and layer results of [Clemen, Dumitrescu and Liu](https://arxiv.org/abs/2505.04283) and [Mehta's eventual theorem and divergence](https://github.com/dwijm12/erdos-132/tree/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2) are separate.

**Setup.** Scale the global diameter to 1. Let H be any union of nonisolated connected components of the diameter graph, \(h=|H|\ge3\), and let I be the complementary sites, \(|I|\ge2\), \(N=h+|I|\). Equivalently, no diameter crosses the cut and each site in H has a diameter partner in H. All of H are strict hull vertices, but I need not be contained in their convex hull and can even contain further diameter edges. Let \(d\) be the second-largest distance and \(R\) the *global third-largest distance*, assuming it exists. Write \(D_I=\operatorname{diam}(I)\), not necessarily \(R\), and \(\mu>0\) for the global minimum. All cross distances are either \(d\) or at most \(R\). Call a cross pair at \(d\) a spoke.

Suppose each center in H has at least one spoke. Assume either

* every center has at least **two** distinct spoke neighbors, or
* every site of I has at most two incident spokes.

The first alternative implies the second under these hypotheses; in that alternative **no** assumption about inner degrees or boundary arcs is needed.

### Why the contact arcs are automatic

Every site of I lies in \(K=\bigcap_{U\in H}\overline B(U,d)\). The midpoint of two distinct sites of I is strictly inside every disk by strict convexity, so K has interior; also \(2d>1\) since two of the centers are at distance 1. For a fixed center U, on its boundary circle write \(x=U+d e\) with \(|e|=1\). Its constraint from V is \(2d\,e\cdot(V-U)\ge |V-U|^2>0\). This cuts out a closed arc shorter than a semicircle. The nonempty intersection of finitely many such arcs is connected: choose a common point and use signed angles from that point in \((-\pi,\pi)\), where each arc is an interval. The feasible arc on U's circle contains all its contacts.

In the first alternative each feasible arc has positive length because it contains two distinct sites. In the second, at an existing contact \(X\) of \(U\), at most one other disk is tight. If one is tight, its circle crosses U's transversely: the centers are distinct and at separation at most \(1<2d\). In either case a one-sided arc of positive length at X remains feasible.

No three circles can now be tight at any boundary point \(X\), even if \(X\notin I\). Their distinct outward normals lie in an open semicircle by the direction to an interior point. With at least three normals an intermediate one is strictly inside the cone of the two extremes. Each of the opposite tangent directions to that intermediate circle violates one of the two extreme constraints to first order. Thus X is isolated in the feasible part of that circle, incompatible with its connected positive arc. Since K has convex interior, its boundary is a simple closed curve; it is the union of the feasible arcs, each appearing once. Their endpoints are consequently h distinct junctions of successive arcs. For \(h\ge3\) two centers can share at most one junction. This proves the full contact description without presupposing an order or that I is inside \(\operatorname{conv}(H)\).

### Support budget on the cut

Let \(t\) count unsupported I-sites and \(a\) count those among the \(t\) incident to a pair of length \(D_I\) *inside I*. Write \(q=h-j\) with \(j\) occupied junctions, \(B\) for the number of consecutive-contact slots on an arc whose two endpoints are both double contacts, and \(L\) for the number of distinct occupied junctions incident to a center having only one contact. Assume the metric conditions
\[
 d^2-R^2>\mu,\quad 1-R>\mu,\quad
 (1+\mu^2-d^2)/(2\mu)>\sqrt3/2.                        \tag{1}
\]
Then the number of minimum pairs satisfies
\[
 M_\mu\le N-q-B+L+5t-3a.                               \tag{2}
\]
In particular \(q+B\ge L+5t-3a\) makes both the minimum and the diameter rare. Full support and at least two contacts per center suffice under (1), since \(t=L=0\). More generally the smooth-free corollary of 1253 applies unchanged with full support.

Here are the details that allow the cut to replace the actual hull. In either class a minimum pair must have comparable sets of spoke neighbors: exclusive contacts would give \(2(d^2-R^2)\le2\mu\) by subtracting four squared **cross** distances and applying Cauchy–Schwarz with global diameter 1. In H any such pair shares its unique junction and the smaller support is a singleton, giving at most L. Between supported I-sites a minimum pair shares a center and occupies a consecutive slot on its short arc, by strict chord monotonicity. The B double-double slots are impossible by distinct two-center supports. Thus among supported I-sites there are at most \(|I|-t+j-h-B\) minimum pairs. For a mixed minimum \(UX=\mu\), a fixed diameter partner V of U gives \(VX\ge1-\mu>R\), so \(VX=d\) and X is supported. The angle to UV has cosine the last expression in (1): at most one of the two reflected intersections may occur because their distance is \(<\mu\). If the cosine exceeds one, neither exists. This gives at most h mixed minimum pairs. Finally minimum neighbors of an unsupported site are all inner, with angular separation at least \(60^\circ\). At most six can occur, improved to three at each of the a sites: with direction e to a \(D_I\)-partner, every unit direction p to a minimum neighbor satisfies \(e\cdot p\ge\mu/(2D_I)>0\). Thus even unsupported–unsupported pairs are covered by the bound \(6t-3a\). Summation gives (2). None of these steps compares an inner distance other than in the final \(D_I\)-argument. In (1) alone one may replace \(R\) everywhere by any certified upper bound on cross distances less than \(d\), even if sharper than the third global distance.

The 1253 incidence certificate for (1) also survives: \(P,A,F\in H\), \(PA=PF=1,\ 0<AF<1\), \(X,Y\in I,\ AX=FX=d,\ XY=R,\ AY,FY\le R\). Here \(XY\) is explicitly the *global third rank* R but need not be \(\operatorname{diam}(I)\). The coordinate proof in 1253 uses only these lengths, that \(PX,PY\le d\), and that \(PY>R\) forces \(PY=d\). No diameter or convex-position assumption on I enters.

### A witness-free quantitative alternative

Put
\[
 b=\frac{\pi(1+D_I)}{N-t}.
\]
Every center is an extreme point of the full set since it attains its diameter. Each supported inner site is a uniquely exposed point of I: the outward tangent to its supporting disk meets that disk only at the contact. Therefore their two polygons separately have perimeters at most \(\pi\) and \(\pi D_I\), by integrating widths. For \(k\ge3\) strict vertices in such a polygon the perimeter is at least \(k\mu\); for two vertices use the doubled segment, giving the same lower bound. There are at least two supported inner sites under our assumptions: otherwise all \(h\ge3\) centers have the same sole contact, violating either alternative. Hence \((N-t)\mu\le\pi(1+D_I)\). The sharper of the two individual perimeter bounds may also be used.

Consequently, **without checking any incidence witness**, the top-rank spacing
\[
 1-d^2\ \ge\sqrt3\,b,\qquad d^2-R^2>b                   \tag{3}
\]
implies all of (1). Indeed \(\mu\le b\); the positive \(\mu^2\) makes the last inequality in (1) strict, and \(1-R^2>(1+\sqrt3)\mu>2\mu\) yields \(1-R>\mu\). In particular, under the support budget a counterexample must have either
\[
 1-d^2<\sqrt3\,\frac{\pi(1+D_I)}{N-t}
 \quad\text{or}\quad
 d^2-R^2\le\frac{\pi(1+D_I)}{N-t}.
\]
This is an inverse-(N−t) constraint, and is inverse-N when a fixed positive fraction of all points are supported or centers. It rules out separated adjacent squared top ranks at the displayed scale, not all sufficiently large sets. For unnormalized sets divide all squared gaps by the square of their diameter first.

### Explicit inactive hull corner at arbitrarily many sites

In unscaled units take \(P=(0,0), A=(221,60), F=(221,-60), X=(46,0), Z=(175,60), Y=(185,0)\), choose centers \(H=\{P,A,F\}\), and add as many distinct points as desired strictly between Y and Z on the short circle arc about P of radius 185. The outer diameter is 229 since \(221^2+60^2=229^2\), and \(d=185\) since \(175^2+60^2=185^2\). For every point of the arc \(175\le x\le185,\ 0\le y\le60\), its distances to A,F are \(<129\), and all its distances to other arc points are at most \(|YZ|=\sqrt{3700}<61\). Meanwhile its squared distance to X is \(46^2+185^2-92x\) and reaches its maximum at Z, with \(|XZ|^2=20241>139^2\). Also \(AF=120\), \(AX=FX=185\), and \(PX=46\). These facts certify the three largest ranks and \(D_I=R=|XZ|\). The global strict vertex Z is not diameter-active: the supporting horizontal line at height 60 meets only Z and A, its two endpoints. Thus **not all hull vertices are diameter-active**. Here only X is a double contact, on the A,F circles, all other inner sites are supported just by P, giving \(t=0,q=2,L=1,B=0\). The generalized witness uses \(X,Z\). The same fixed positive rank gaps also satisfy the witness-free test (3) whenever N≥100 (see checker), since \(N-t\) can grow without limit. No claim about previously unproved two-distance results for these particular configurations is intended.

Run the companion exact checker for the family. The analytic theorem and component/arc reductions do not rely on sampling any configurations.