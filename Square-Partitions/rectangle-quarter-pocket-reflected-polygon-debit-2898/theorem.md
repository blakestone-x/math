# Reflected polygon debit for nonpositively curved quarter-pocket exteriors

## 1. Reflected geometric bound

**Theorem 2898.** In a bounded open rectangle take a quarter disk $D$ of radius $r>0$ at a rectangle corner, with closure away from the two other sides. Let $F$ be a Jordan domain with exactly one wall interval on each of the two adjacent walls, beginning at the two tips of the quarter circle and ending at farther tips strictly inside those open sides. Assume the closures of $D$ and $F$ meet exactly along the closed quarter circle, with both domains on opposite sides of that arc and the whole open seam interior after filling. The filled union $U$ is required to have no other visits to the walls or holes. Its complementary outer path $\Gamma$ from one far tip to the other is an embedded finite path of positive-length circular arcs or line segments. The relative interiors of the path and all its $k$ interior junctions are inside the rectangle. Each of these junctions has the $120^\circ$ interior angle of $F$ (equivalently $+\pi/3$ exterior turn for the counterclockwise boundary). The outer path is perpendicular to the wall at both far tips. No convexity is assumed for $U$.

Let $P_{\rm out}$ be the length of $\Gamma$. Suppose every smooth signed curvature on $\Gamma$, with $U$ on the left, is **nonpositive**. Then necessarily $k\ge2$, and
\[
                   P_{\rm out}>\sqrt{\,4k\tan\bigl(\pi/(4k)\bigr)\,|U|\,}.
                                                                         \tag{1}
\]
In particular for $k=2$ the coefficient is $\sqrt{8(\sqrt2-1)}>\sqrt{\pi}$. This is a debit for the stated one curvature-sign branch only.

Orient $\partial U$ counterclockwise. It has three right-angle boundary corners, one at the rectangle corner and the other two at the far tips. The old seam tips are ordinary points of straight wall intervals in $\partial U$. Thus the turning theorem gives
\[
                         \int_\Gamma \kappa\,ds=\pi/2-k\pi/3 .
\]
Nonpositivity forces $k\ge2$. In that case the right side is strictly negative, so at least one true smooth outer arc has negative curvature on its positive-length open part.

## 2. Four reflections and their hull

Place the two selected supporting walls on the coordinate axes. Reflect the closed data of $U$ across those axes and fill the axis intervals that are now inside the union. Every reflected outer path has its interior strictly in its own open quadrant, so different copies intersect only at their prescribed far-tip endpoints on the shared axes. The four distinct paths concatenate cyclically into one simple closed Jordan curve $\mathcal C$. The bounded component that it encloses has area $4|U|$ and perimeter $4P_{\rm out}$: in each open quadrant the enclosed component is the corresponding original Jordan region, and the glued axes contribute no area or boundary length. The origin becomes interior because $U$ contains the original quarter disk.

At each artificial far-tip seam the reflected arc extends through the tip on the *same* supporting circle or line: the tangent was perpendicular to the wall, so a circle center is on that line of reflection, and a straight segment lies on the same perpendicular supporting line after reflection. The pieces fit with contiguous tangent directions, so these seams are smooth, not additional geometric vertices. Reversing the reflected traversal to make it counterclockwise preserves each signed curvature relative to the interior. The only possible nonsmooth boundary points are thus the $4k$ reflected interior junctions, and the remaining smooth curvatures are nonpositive.

Let $H$ be the convex hull of the enclosed closed Jordan region. Every support direction of $H$ has a maximizer at one of the $4k$ reflected junctions. Indeed, a smooth point on a strictly negative arc cannot maximize a linear functional with nonzero unit normal $n$. At a boundary maximizer its tangent is perpendicular to $n$, and $n$ must point outward (otherwise the local inward side has larger value). With counterclockwise orientation the signed curvature equation then gives second derivative $-\kappa>0$ for the normal projection at this point, a strict local minimum rather than a maximum. This also excludes a reflected far tip on a negative arc, since its support arc is smoothly continued at the tip. If a maximizer lies on a straight piece, the functional is constant along it (unless an endpoint already gives the maximum). Follow that supporting line to its end at a reflected junction; if the piece passes through an artificial tip, it remains the same line on the other side. Since $k\ge2$ and the boundary is bounded, these straight continuations cannot form a complete boundary without meeting a junction. This proves the support claim. The convex hull is therefore the hull of at most $4k$ points, by equality of all support functions, and is a polygon with some $3\le m\le4k$ vertices.

Its perimeter is at most $4P_{\rm out}$. For each direction in $[0,\pi]$, the total variation of the projection of any closed curve is at least twice its width in that direction; for the counterclockwise convex polygon boundary the variation is exactly twice the width. Their widths agree here. Integrating the variation over directions gives twice the perimeter for either curve, by $\int_0^\pi|\cos\theta|\,d\theta=2$. Thus $P(H)\le\ell(\mathcal C)$. The area of $H$ is **strictly** larger than $4|U|$. To see strictness without a winding assumption, pick a smooth point on a negative arc. In tangent coordinates with the inward side up its local boundary graph has strictly negative second derivative at the point. A chord joining opposite sufficiently nearby boundary points therefore lies strictly below the graph near its midpoint. Together with a nearby point strictly inside above the graph it forms a triangle in $H$ with an open patch below the curved boundary and outside the original region. The boundary is isolated from other nonincident arcs in this neighborhood. This gives strictly positive missing area in the convex hull.

## 3. The polygon inequality

For completeness a convex polygon with at most $m\ge3$ vertices and perimeter $P$ has area at most $P^2/(4m\tan(\pi/m))$. To see this, optimize over all convex polygons with at most $m$ vertices and the fixed perimeter, represent collapsed sides by repetitions, and translate one vertex to the origin for compactness. In a maximizer no hull vertex can be missing: if there are fewer than $m$ actual vertices, insert one at the midpoint of a genuine side and move it outwards by a small normal displacement. Convexity persists for sufficiently small displacement, the area gain is linear, and the perimeter increase is quadratic. A common rescaling back to perimeter $P$ contradicts maximality. Thus a maximizing polygon has $m$ strict hull vertices. Moving a single vertex with the sum of its two adjacent side lengths fixed lets it move along an ellipse with the two neighboring vertices as foci. The local signed area contribution is affine in signed height over the foci line, and its unique maximum on the permitted side is on the perpendicular bisector. This applies locally at the strict convex maximizer, so each adjacent pair of side lengths agrees. If the common length is $\ell$, the first-variation area-to-perimeter gradient ratio at the moving vertex with exterior turn $\alpha$ is $(\ell/2)\cot(\alpha/2)$ (the gradient magnitudes are $\ell\cos(\alpha/2)$ and $2\sin(\alpha/2)$). The perimeter gradient is nonzero, as uniform dilation increases perimeter. The equality of Lagrange multipliers for all vertices makes all turns equal. This is the regular $m$-gon and gives the displayed bound. Finally $m\tan(\pi/m)$ decreases for $m\ge3$, by strict increase of $\tan x/x$ on $(0,\pi/2)$.

Apply this inequality to the reflected convex hull:
\[
  4|U|<|H|\le \frac{P(H)^2}{4m\tan(\pi/m)}
          \le \frac{(4P_{\rm out})^2}{4(4k\tan(\pi/(4k)))} .
\]
Rearranging gives (1), with its strictness independent of whether the other inequalities are equalities.

## 4. True-perimeter and whole-label consequences

Suppose $D,F$ occur as actual different-labeled geometric chambers of a regular global BV minimum in the unit square with ten equal full label areas $a=1/10$, and the quarter circle is their one full mutual interface. Assume the wall runs and curvature-sign hypotheses above. Write $A=|D|=\pi r^2/4$, $u=|F|$, and $c_k=\sqrt{4k\tan(\pi/(4k))}$. The relative perimeter of $F$ is exactly the sum of its outer-path length and the quarter-circle length, as each of its two wall runs is uncharged and there are no other boundary parts. Therefore (1) proves the geometric-chamber debit
\[
                        P(F;Q)>\sqrt{\pi A}+c_k\sqrt{A+u}.               \tag{2}
\]
For the quantitative whole-label version, write $\lambda_j$ for the full relative perimeter of the label of $F$, including any other pieces. Distinct geometric pieces of a single label share no positive-length actual interface. Their perimeters add. The perimeter relative to the unit square of the union of the other pieces of this label is at least $\sqrt{\pi(a-u)}$, by the [signed unit-square cut floor 2599 v3][cut] for actual labeled boundary data, as used in [2700, §3][corner]. In detail, select exactly those other chambers of the same label, with their CCW boundary data; every internal edge is paired oppositely in the full original partition, and the wall trace runs cover the square boundary exactly once. The selected subset has area $a-u\le1/10$, so the smaller square-root branch is $\sqrt{\pi(a-u)}$ (zero if the selection is empty). Hence
\[
                  \lambda_j>\sqrt{\pi A}+c_k\sqrt{A+u}+\sqrt{\pi(a-u)}.
                                                                         \tag{3}
\]

There is also a convenient simplification for actual equal-ten minima. The public [minority fence 2868][minority] applied to these actual two chambers gives $u>A$. By [2700][corner], the equal-mass pressure oscillation is below $10.68<11$. On the quarter circle the magnitude of the true pressure jump is $1/r$, so $A>\pi/(4\cdot 11^2)>a/1000$. The concave function $h(u)=c_k\sqrt{A+u}+\sqrt{\pi(a-u)}$ on $[A,a]$ has minimum at an endpoint. Its endpoint difference is
\[
 h(A)-h(a)
 =\sqrt{a-A}
   \left(\sqrt\pi-
      \frac{c_k\sqrt{a-A}}{\sqrt{2A}+\sqrt{a+A}}\right)>0.
\]
Indeed $A<a$ and the fraction without $c_k$ is at most $25/26$, using $A>a/1000$ and $\sqrt{2/1000}>1/25$. Because $k\ge2$, $c_k^2\le8(\sqrt2-1)<83/25$; and $\pi(26/25)^2>(31/10)(26/25)^2>83/25$. This proves the inner strict sign by entirely rational comparisons. In particular
\[
                          \lambda_j>\sqrt{\pi A}+c_k\sqrt{a+A}.          \tag{4}
\]
For the actual equal-ten square, the occurrence of the two adjacent wall intervals and the special exterior chamber at a pure quarter pocket follows from the exterior-path result of [2700, §1][corner]; regularity and Jordan/no-extra-contact hypotheses use its pinned regularity and hole-exclusion antecedents. Formulae (2)–(4) are bounds in the declared sign branch, allowing other pieces of the exterior label. A positive-curvature outer arc, a complete exclusion with two outer triples, general fragmentation, and the global optimum are not covered. The geometric reflection and convex-polygon inequalities are exact and no priority or external review claim is made.

[cut]: https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md
[corner]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
[minority]: https://github.com/blakestone-x/math/blob/80e4bc4854e49e1bbe8cdfe8114c81d25e64a394/Square-Partitions/rectangle-quarter-pocket-minority-fence-2868/theorem.md
