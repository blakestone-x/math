# Fixed-endpoint stability on the label graph of a planar partition (2722)

Consider a labeled geometric partition of a bounded planar rectangle (the same proof applies to a bounded piecewise smooth planar domain with the boundary-contact conditions below). Count each internal interface once and no fixed outer boundary length. The network is a finite union of positive-length embedded circular arcs, line segments, and possibly isolated circles. Every edge separates two distinct labels; a label may occupy several disconnected geometric chambers. Open edges have distinct endpoints. They meet only at designated vertices with distinct outgoing tangent rays. The only boundary contacts are designated transverse tips on smooth parts of the boundary; vertices and full circles otherwise lie in the open domain. Chamber boundaries are piecewise smooth and carry the two incident labels. This includes the regular rectangle minimizers of [2673][rectangle]. No equality of label masses is assumed.

Assume this network is a local length minimizer for its fixed label areas among nearby drawings that keep every open edge's endpoints fixed. The competitors need not preserve the angles at those vertices or at the wall: in particular they may move through nearby circular arcs with the same endpoints. This is a weaker test than unrestricted local minimality.

For each oriented edge \(e\), let \(\kappa_e\) be its signed turning curvature, positive for counterclockwise turning. Put \(+1\) in the left label row and \(-1\) in the right label row of its column of the **label incidence matrix** \(B\). Retain parallel columns for distinct edges joining the same pair of labels. A circulation means a real vector \(z\) with \(Bz=0\).

**Theorem (quadratic test).** Write \(l_e\) for length and \(\beta_e=|\kappa_e|l_e/2\) for the half-turn of an open edge. Then \(0\le\beta_e<\pi\), and the necessary fixed-endpoint stability condition is
\[
 \sum_e w_e z_e^2\ge0\quad\text{for all }z\in\ker B,\qquad
 w_e=\begin{cases}
 \dfrac{4\beta_e^3\cos\beta_e}{l_e^3(\sin\beta_e-\beta_e\cos\beta_e)}
       & 0<\beta_e<\pi,\\[4pt]
 12/l_e^3 & \beta_e=0.
 \end{cases}                                                            \tag{1}
\]
For an isolated circle, use \(w_e=-4\pi^2/l_e^3\), with its two incident labels still distinct. In particular the open arcs of turn larger than \(\pi\), together with any full circles, form a forest in the **label multigraph**. The same remains true after contracting all components of the graph formed by semicircular arcs, with loops disallowed in the resulting forest. Formulas refer to label incidence, not the plane's geometric chamber graph.

**Separate higher-order test.** On any circulation \(z\) supported entirely on semicircular arcs,
\[
                       \sum_e \kappa_e^5 z_e^3=0.                       \tag{2}
\]
Hence an all-semicircle triangle of three distinct labels is impossible. On an all-semicircle simple four-cycle, traverse the cycle in either orientation and attach signs to the curvatures by that traversal. There must be two positive and two negative terms, with the same multiset of absolute curvatures on the two sides. These are necessary constraints, not a sufficiency test for local or global perimeter minimality.

## 1. Exact area coordinates with endpoints fixed

For an oriented open edge let \(c>0\) be its chord length and \(\theta\in(-\pi,\pi)\) its **signed** half-turn. The positive branch traverses an arc of counterclockwise turn \(2\theta\), and \(\theta=0\) gives the segment. The radius is \(c/(2|\sin\theta|)\) when \(\theta\ne0\). Close the edge by the reverse chord and define \(A\) to be the signed Green area of that closed path (positive for a counterclockwise boundary). Standard sector-minus-triangle arithmetic gives
\[
       A(\theta)=\frac{c^2}{4}(\theta\csc^2\theta-\cot\theta),
       \qquad l(\theta)=\frac{c\theta}{\sin\theta},\qquad
       \kappa(\theta)=\frac{2\sin\theta}{c}.                              \tag{3}
\]
The formulas extend analytically through \(0\), with \(A(0)=0\), \(l(0)=c\). They cover major arcs as well as minor arcs: the sector angle is \(2|\theta|<2\pi\), and the signed triangle term changes sign past a semicircle. Differentiation gives
\[
                  A'(\theta)=\frac{c^2}{2}
                              \frac{\sin\theta-\theta\cos\theta}
                                   {\sin^3\theta}>0.                     \tag{4}
\]
For \(\theta>0\) the numerator is positive since its derivative is \(\theta\sin\theta\) and it vanishes at zero. Both numerator and denominator change sign under reflection, and the limit at \(0\) is \(c^2/6\). Thus the signed area coordinate is analytic and locally invertible at every permitted edge. In particular no branch skips across a straight edge or a semicircle. For a full circle allow only a radius change with the center fixed; use \(A=\eta\pi r^2\) and \(l=2\pi r\), with \(\eta=+1\) for counterclockwise orientation and \(-1\) otherwise.

All sufficiently small independent changes of these parameters yield admissible embedded drawings with the same label incidences. To justify this, take disjoint small disks around the finitely many vertices and disjoint thin tubes around the remaining compact edge portions. Interiors of different edges away from vertices have positive separation. Near a common vertex, each incident edge is contained in its own narrow cone through the vertex because the outgoing tangent rays are distinct, and this persists for small parameter changes with the endpoint fixed. At a wall tip, use the cone on the interior side of the smooth wall afforded by transversality. Full circles have positive clearance from all other edges and the boundary and remain embedded. Consequently the continuously varying simple arcs keep their cyclic orders and separate the same labels; the identification can also be made by isotopies in the tubes and vertex disks. The orientation on each changed edge stays the one used to define its labels.

If \(A_e\) changes by \(z_e\), then the left label gains exactly \(z_e\) and the right label loses \(z_e\) in the signed boundary account. Indeed, Green's formula on a labeled set uses its oriented boundary arcs, with that label on the left; in the difference of the two boundary integrals the reverse chord cancels. Wall pieces are unchanged, and the same argument sums over all disconnected pieces and over boundary components of a label with holes. Therefore the total label area change is **exactly** \(Bz\), and not just its first variation. The one-parameter tests \(A_e(t)=A_e(0)+tz_e\) are allowed for both signs of small \(t\) whenever \(z\) is a circulation. No separately assumed volume-correction estimate is needed.

## 2. The length response and the graph

From (3)–(4),
\[
       \frac{dl}{dA}=\kappa,\qquad
       \frac{d^2l}{dA^2}
          =\frac{4\cos\theta\,\sin^3\theta}
                 {c^3(\sin\theta-\theta\cos\theta)}.                    \tag{5}
\]
At \(\theta=0\) the second derivative is \(12/c^3\). Replacing \(c\) by \(l\sin\theta/\theta\) in (5) yields (1), because the expression is even in \(\theta\). For a circle differentiation gives \(dl/dA=\eta/r\) and \(d^2l/dA^2=-1/(2\pi r^3)=-4\pi^2/l^3\). Thus a minor arc or segment has positive weight, a semicircle has zero weight, and a major arc or circle has negative weight.

Local minimality along the exact circulations implies \(\sum_e\kappa_ez_e=0\) and (1). The first identity is also the stationary pressure rule for this test: a vector orthogonal to \(\ker B\) lies in \({\rm im}\,B^\top\), giving \(\kappa_e=p_{\rm left}-p_{\rm right}\) for some label potentials \(p\).

Any undirected cycle in the subgraph with weights \(\le0\) gives a circulation with flux magnitudes one on that cycle, including a two-edge cycle between parallel sides. If it uses any negative edge, its quadratic value is strictly negative. Equivalently, after contracting the components of the zero-edge graph, the negative edges cannot include a loop or a cycle. To see this last formulation directly, a purported quotient cycle can route its flux through a path of zero edges between the endpoints met in each contracted component; adding the paths to the nonzero fluxes on the negative edges gives a circulation with negative quadratic value. The all-negative forest conclusion follows in particular. A homogeneous zero-edge cycle does not contradict the quadratic condition.

Another useful form of (1) reduces tests with positive edges to one finite matrix. Let \(B_+\) be the incidence columns of positive weights, \(R_+\) their positive diagonal matrix, and let \(B_0\) and \(R_0\) be the incidence columns and diagonal weights of all **nonpositive** edges. For a vector \(u\) on those edges with \(B_0u\in\operatorname{im} B_+\), one must have
\[
   u^\top\left[R_0+B_0^\top
     (B_+R_+^{-1}B_+^\top)^\dagger B_0\right]u\ge0.                       \tag{6}
\]
Here the dagger denotes the inverse on the image and zero on its orthogonal complement. For given \(u\), minimize the positive-edge quadratic over \(v\) with \(B_+ v=-B_0u\): the minimizing vector is \(-R_+^{-1}B_+^\top(B_+R_+^{-1}B_+^\top)^\dagger B_0u\), as follows by direct substitution and orthogonality in the positive quadratic form to \(\ker B_+\). Formula (6) is therefore equivalent to (1), including when the positive-edge graph is disconnected or empty.

## 3. A separate calculation at semicircles

At \(\theta=\pi/2\), (4) gives \(A'=c^2/2\) and \(A''=\pi c^2/4\), with primes here for differentiation in \(\theta\). Also \(\kappa'(\theta)=0,\ \kappa''(\theta)=-2/c,\ \kappa'''(\theta)=0\) there. Hence, now differentiating in \(A\),
\[
         \frac{d^3l}{dA^3}=-\frac8{c^5},\qquad
         \frac{d^4l}{dA^4}=\frac{24\pi}{c^7} \quad(\theta=\pi/2).         \tag{7}
\]
For example \(\frac{d^2\kappa}{dA^2}=\kappa''(\theta)/(A')^2\) at this point, and \(\frac{d^3\kappa}{dA^3}=-3\kappa''(\theta) A''/(A')^4\). The identities \(A(-\theta)=-A(\theta)\) and \(l(-\theta)=l(\theta)\) reverse the sign of the cubic derivative for \(\theta=-\pi/2\) and leave the fourth derivative unchanged. Thus at either semicircle the cubic derivative is \(-\kappa^5/4\), since \(|\kappa|=2/c\).

If \(z\) is a semicircle-supported circulation, both the first and second derivatives of \(L(A+tz)\) vanish. Nonzero third derivative would make one sign of small \(t\) shorten the perimeter, proving (2). Formula (7) also shows positive fourth derivative on any such nonzero line; this last fact does not preclude mixed variations involving other edges or vertices. For a simple all-semicircle cycle, the traversing circulation has \(z_e=\pm1\); put \(x_e=\kappa_e z_e\), all nonzero. Its constraints are
\[
                    \sum x_e=0,\qquad \sum x_e^5=0 .
\]
Three such terms are impossible: after a sign change they would have positive magnitudes \(a,b\) against \(a+b\), and \((a+b)^5>a^5+b^5\). The same strict superadditivity rules out a \(1\)-versus-\(3\) sign split for a four-cycle. For a \(2\)-versus-\(2\) split, at fixed positive common sum \(s\), the function \(t^5+(s-t)^5\) is symmetric about \(s/2\) and strictly increasing for \(t>s/2\), so equality of fifth-power sums is equivalent to equality of the two unordered magnitude pairs. No blanket absence of all longer or even semicircle cycles is asserted. As a diagnostic, mark two antipodal points on a small circle entirely inside a rectangle and regard its two semicircles as distinct interfaces between the same two labels. The marked degree-two vertices have opposite tangent rays, permitted here. It is locally length-minimizing with fixed marked points and fixed inner area: sufficiently close topology-preserving competitors still bound an interior Jordan set, and plane isoperimetry applies. Its two parallel semicircle columns admit a nonzero circulation; opposite fluxes give exactly the cubic cancellation and the positive fourth derivative.

## Context and limitations

[Wichiramala, *Proof of the planar triple bubble conjecture*, Section 4.3][wich] already analyzes fixed-endpoint, fixed-area-transfer variations of long edges in the planar bubble problem and obtains the negative second derivative for major arcs. Section 6.1 also uses additive second variations on suitable disjoint supports. This note gives the coefficients for the full label-cycle test in the stated free-wall setting and separates the third-order semicircle obstruction. The elementary length/area construction is not a claim of novelty for long-edge instability or pressure stationarity.

The quadratic condition concerns the specified exact endpoint-fixed circular or radius variations. It is a necessary test for a minimizing partition, not a substitute for testing moving vertices or changing incidences; it does not certify that any candidate attains a global infimum.

[wich]: https://doi.org/10.1515/crll.2004.011
[rectangle]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
