# From disjoint projected labels to parallel-band bubble chains

## Statement

Let a perimeter-minimizing three-label cluster on the product of a flat two-torus \(N\) of area \(B_0\) and a circle \(S^1_v\) of circumference \(L_v\) have positive masses \((a,b,c)\). Write \(A,B,E\) for the labels and \(U\) for the open occupied union \((N\times S^1_v)\setminus\overline E\), represented regularly. Take the circle fibers of the product projection to \(N\). Assume:

1. the projections of both open \(E\) and open \(U\) are all of \(N\);
2. almost no fiber has positive lengths of both \(A\) and \(B\).

Then \(a=b\), and the cluster is a parallel-band chain. More precisely there are \(2k\) equally spaced parallel primitive closed geodesics on \(N\), each of length \(\ell\). The labels \(A,B\) alternate across the bands between them, with a common circular center on all fibers. On each band of width \(w=B_0/(2k\ell)\), the occupied fiber length at its transverse coordinate \(0<x<w\) is
\[
 f(x)=q+2w\left(\sqrt{1-((x-w/2)/w)^2}-\sqrt3/2\right),\qquad
 q=\frac{a+b}{B_0}-w(\pi/3-\sqrt3/2).
\]
The hypotheses imply \(0<f<L_v\) with a uniform margin, and its exact total perimeter is
\[
               \frac{2k\ell}{B_0}(a+b)+B_0(\pi/3+\sqrt3/2).        \tag{1}
\]

In the cubic three-torus with \((a,b,c)=(u,u,1-2u)\), \(0.543\le2u\le0.544\), the Double Slab trial gives perimeter at most \(3\). Formula (1) forces \(k=1,\ell=1\), hence the coordinate Cylinder String with area \(4u+\pi/3+\sqrt3/2\). In particular this possibility cannot occur strictly above its crossover with the Double Slab.

Condition 1 follows, for example, from compact interior two-cycles supported in the open \(E\) and open occupied-union regions, with both projecting to nonzero classes in \(H_2(N;\mathbb Z)\). Condition 2 is an additional hypothesis, not a consequence of homology. This is a reduction of a geometric possibility for an unrestricted minimizer, not a global crossover proof.

## 1. Base support and centered replacement

Use the standard minimizing-cluster regular representatives in dimension three: smooth CMC sheets, smooth triple curves with oriented normals summing to zero, and no tetrahedral point for three labels. For the last assertion the tetrahedral minimizing cone has four pairwise adjacent sectors, so cannot have only three labels. The corresponding pressure vector \(p_A,p_B,p_E\) exists by the usual independent smooth volume variations. The open occupied union means \(T^3\setminus\overline E\); at its interior AB points it contains the interface. The open supports \(\Omega_A,\Omega_B\) in the transverse torus \(N\) are the projections of the open labels. They are disjoint: an overlap of open projections gives a positive-area open set of interleaved fibers. Write \(z\) for the circle coordinate projected away.

Full projections of both open sets give uniform positive fiber lengths of \(E,U\): the fiber length of an open set is lower semicontinuous, by Fatou, and \(N\) is compact. For a.e. fiber the \(U\)-length is the sum of the two small-label lengths, and \(E\) has complementary length, by Fubini. Write \(z\) for the circle coordinate projected away.

At \(y\notin\Omega_A\cup\Omega_B\), any point \((y,z)\) of open \(U\) is a regular AB point. The AB normal has zero vertical component everywhere: otherwise a transverse axial segment at a regular point exhibits both labels on an open set of fibers. In a regular chart the AB sheet is therefore a vertical cylinder over a base curve. In such a chart the two sides of that curve project into \(\Omega_A,\Omega_B\), respectively, whereas points on the curve cannot belong to either open projected support by disjointness and openness. Hence \(\Gamma=N\setminus(\Omega_A\cup\Omega_B)\) is a compact smooth embedded one-manifold, and locally its two sides are opposite labels. It has finitely many connected components by compactness and the single-curve local charts. The signed curvature relative to the outward normal of \(\Omega_A\) is everywhere \(p_A-p_B\) by the AB pressure equation.

On each \(\Omega_i\), replace the part of the single occupied label on a fiber by the interval of the same length centered at \(z=0\). The two uniform height bounds keep the centered sets away from both zero width and the opposite cut, and preserve the volumes. This replacement does not increase perimeter, even when the original fibers wrap at a circle cut or are disconnected. In the open support patches only two labels occur, and if \(f_i(y)\) is the fiber length, the pushforward of the boundary vector \((-\nu_y,|\nu_z|)\) has components \((Df_i,n_i\,dy)\), where \(n_i\ge2\) is the circle jump count. The bound is therefore \(\int\sqrt{4+|\nabla f_i|^2}\,dy+|D^sf_i|\), precisely the centered interval perimeter by the BV subgraph formula, relative to that open support. Across \(\Gamma\times S^1\), the cluster perimeter is the measure of the union of the two occupied traces: opposite sides carry different small labels. The trace of \(f_i\) is the integral of the corresponding label trace in \(z\), by the one-sided \(L^1\) trace formula in a flattened wall chart and Fubini. The new traces are centered intervals of these lengths, so their union has length their maximum, no larger than that of the original union. The replaced cluster is therefore a global minimizer on the same product, whether or not the rearrangement has preserved any original chamber homology. It has regular representatives and its AB cylinders project to the same base curves \(\Gamma\), since a central vertical band of full base support is now present and the supports on either side do not change.

## 2. Upper graphs and their flux, even at exceptional wall points

Consider the centered minimizer and only \(z>0\). On the open projected support \(\Omega_i\) the exterior boundary is the upper graph of \(f_i/2\). To see it is a regular graph over every interior base point, the vertical normal component of a smooth upper sheet is nonnegative by the subgraph property. It solves the Jacobi equation \(\Delta_\Sigma v+|\mathrm{II}|^2v=0\), so on each connected sheet it is either positive or identically zero by the minimum principle. An identically vertical sheet would continue a vertical line at a fixed interior base point, since that tangent direction is constant at every point of the sheet. The positive separation from the top/bottom and from the opposite periodic cut bounds the height of that line; the limiting point is inside the same two-phase region of the base, so regularity continues the sheet, a contradiction. Positive vertical normals give local graphs, and subgraph monotonicity rules out two distinct regular upper heights above the same point. Compactness and the uniform height interval give a boundary point above each interior base point. Thus \(f_i\) is smooth on \(\Omega_i\).

For a boundary point of \(\Omega_i\) at \(y\in\Gamma\), start on the centered AB sheet at \((y,0)\) and continue the vertical line upwards along AB until its first endpoint. The uniform height bounds give an endpoint in a compact subinterval of \((0,L_v/2)\). Since any AB point inside open \(U\) has regular vertical continuation, the endpoint is on a triple curve. The projected points of vertical tangent to all triple curves have zero \(\mathcal H^1\) measure in the base by the area formula. This addresses projected endpoint degeneracy without assuming every triple tangent projects nontrivially. At all other \(y\), the first endpoint has a nonvertical triple tangent. The two outward-to-\(E\) normals \(\nu_A,\nu_B\) have the same nonnegative vertical component and satisfy \(\nu_A-\nu_B=n_A\), where \(n_A\) is the horizontal outward unit co-normal of \(\Omega_A\). If both exterior normals had zero vertical component, the triple tangent would be vertical. Thus at the nonexceptional endpoints both upper sheets project as graphs and meet at the same height. Local monotonicity of the centered fibers rules out any additional upper material beyond these local graphs. In particular the two thickness traces match for a.e. \(y\in\Gamma\).

The unit triple relation gives \(\nu_A\cdot n_A=1/2\), \(\nu_B\cdot n_B=1/2\) with \(n_B=-n_A\). Let the pressures now refer to the centered minimizer, and set \(H_i=p_i-p_E\). Each graph satisfies
\[
 {\rm div}\!\left(-\frac{\nabla f_i}{\sqrt{4+|\nabla f_i|^2}}\right)=H_i,\qquad
 -\frac{\nabla f_i}{\sqrt{4+|\nabla f_i|^2}}\cdot n_i=\tfrac12
 \quad \text{on a.e. of }\Gamma .
\]
The flux identity integrates on each support component: take inward parallel boundaries in the smooth support charts and pass to the limit. The flux field is bounded by one throughout; its pointwise boundary convergence at a.e. point derives from the graph charts just proved, so dominated convergence applies. Consequently
\[
          H_i|\Omega_i|=\tfrac12 \mathcal H^1(\Gamma),
\]
and on an individual component the analogous identity uses just its own boundary length. This step does not assume an a priori global gradient bound near the exceptional wall points.

## 3. No circular walls; exact parallel-band classification

If \(p_A-p_B\ne0\), interchange labels to assume it positive. Every \(\Gamma\)-curve then has the same strictly positive signed curvature \(1/R=p_A-p_B\) with \(\Omega_A\) on the convex side. A constant-curvature closed curve lifts to a Euclidean circle. Its embeddedness rules out boundary intersections of distinct lattice translates, whose equal radii then force disjoint disks. The same reasoning for lifts of different projected curves excludes nested or overlapping disks. All disks have the same radius and the indicated outward orientation, so they bound the same label. Thus \(\Omega_A\) consists of the disjoint disks, and the common length \(L\) satisfies \(L=2|\Omega_A|/R\). Subtracting the two pressure identities gives
\[
 \frac1R=\frac L2\left(\frac1{|\Omega_A|}-\frac1{|\Omega_B|}\right)
         =\frac1R\left(1-\frac{|\Omega_A|}{|\Omega_B|}\right),
\]
a contradiction.

All walls are therefore geodesics, necessarily parallel (different slope classes would intersect algebraically), and \(H_A=H_B>0\), \(|\Omega_A|=|\Omega_B|\). They have a common primitive length \(\ell\), and cut \(N\) into alternating bands. Each band of width \(w_j\) and area \(\ell w_j\) has boundary length \(2\ell\), so the component flux identity shows \(w_j=1/H_i\). Thus with \(2k\) bands all widths are \(w=B_0/(2k\ell)\). In each band the displayed CMC equation and outward flux uniquely determine the thickness up to an additive constant. To justify uniqueness, subtract its explicit one-dimensional solution, multiply the difference of the two divergence equations by the bounded height difference on inward-exhausted bands, and integrate by parts. The boundary term tends to zero by a.e. equality of the fluxes and their uniform bound. The resulting nonnegative monotonicity pairing controls the difference of the gradients, since \(r\mapsto r/\sqrt{4+|r|^2}\) is strictly monotone. Thus the gradients agree. The explicit solution is the displayed thickness formula with a band-specific end height \(q_j\). Matching traces across every wall makes all \(q_j\) the same \(q\), and identical profiles on equal-area bands give \(a=b\). Integrating the thickness gives \((a+b)/B_0=q+w(\pi/3-\sqrt3/2)\).

The top and bottom exterior graphs have area \(2\ell w\pi/3\) on each band, by integrating the angular variable from its normal coefficients \(-1/2\) to \(1/2\). Since their base areas sum to \(B_0\), exterior area is \(2\pi B_0/3\). The AB area is \(2k\ell q\); substituting \(q\) gives (1). In the cubic case, \(k\ell\ne1\) implies \(k\ell\ge\sqrt2\) by the primitive lattice length. Then \(2k\ell(2u)+\pi/3+\sqrt3/2>3\), already using \(2u\ge.543,\ \sqrt2>1.4,\ \pi>3,\ \sqrt3>1.7\). This contradicts the Double Slab trial. Thus \(k=1,\ell=1\), giving the centered coordinate Cylinder String.

## 4. Recovery of the original maximally efficient centers

At equality of the centered replacement all nonnegative gaps on the patches and on the walls vanish. Its thickness functions \(f_i\) are now smooth on the bands and strictly between zero and \(L_v\). Equality in the positive-fiber jump bound forces a single circular interval on almost every original fiber, and equality in vector pushing gives \(\nu_y=-|\nu_z|\nabla f_i/2\) on its two exterior boundary sheets. This makes the centers constant on each band even with periodic wrapping. In fact put
\[
         M(y)=\int_{U_y} e^{2\pi i z/L_v}\,dz
             =\frac{L_v\sin(\pi f_i/L_v)}{\pi}e^{2\pi i c(y)/L_v} .
\]
Horizontal differentiation tested with \(e^{2\pi i z/L_v}\) and the equality relation on boundary normals gives
\[
                D M=\cos(\pi f_i/L_v)e^{2\pi i c(y)/L_v}\,\nabla f_i\,dy ,
\]
by summing the two endpoints. Thus \(M/(L_v\sin(\pi f_i/L_v)/\pi)\) is locally Sobolev with zero gradient, so the circular center is constant on each connected band. Across a wall the two interval lengths have the same positive trace \(q<L_v\). Equality of the wall union length with \(q\) makes the two tracing intervals agree modulo null sets, so their circular centers agree. The original cluster is a circle translation of the centered chain.

## Scope

The topology premise stated in terms of open cycles guarantees both uniform height bounds and the open occupied projection. A nonzero projected cycle cannot miss a base point because the punctured two-torus has zero \(H_2\); openness gives positive fiber length and lower semicontinuity of open-section lengths gives a uniform positive bound by compactness. There is no analogous argument for disjointness of the supports of \(A,B\). That hypothesis is exactly the current obstacle. The result also does not address a full-rank occupied union after which no aligned unwound coordinate is available.

* Regular cluster and pressure input: E. Milman and J. Neeman, [The Structure of Isoperimetric Bubbles](https://arxiv.org/pdf/2205.09102v4), §2, especially Theorem 2.15, Remark 2.17 and the pressure first variation.
* Cubic phase formula and crossing definition: [the half-support crossover](https://github.com/blakestone-x/math/blob/0beb5050bd97c8e516f352088d7caa6c6a42ba57/Square-Partitions/cubic-half-support-crossover-and-separation-3478/theorem.md).
* Phase terminology and original conjecture: [Double Bubbles in the Three-Torus](https://arxiv.org/abs/math/0208120).
* Separate global topological obstruction: [dual-homology exclusion](https://github.com/blakestone-x/math/blob/f84751dfc279ad080a8ea5147c7353c4dadcac73/Square-Partitions/cubic-double-bubble-dual-homology-3496/theorem.md).
