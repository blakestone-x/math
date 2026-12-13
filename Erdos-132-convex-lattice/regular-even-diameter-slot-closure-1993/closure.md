# Two rare distances for every regular polygon of diameter endpoints

**Corollary.** Let $n\ge5$ distinct planar sites have as their exact set $A$ of diameter endpoints the vertices of a regular polygon, with no assumption about the other sites except preservation of that exact diameter layer. At least two different positive distances occur on at most $n$ unordered pairs each.

For an **even** polygon, if the second-largest distinct distance is not rare, then the third-largest distinct distance is rare. No analogous third-rank assertion is made in the odd case.

Scale the second-largest distinct length to one; it exists since more than three planar sites cannot be pairwise equidistant. Let $k=|A|$, $R$ be the circumradius and, for $k\ge4$, $x$ the polygon's largest chord strictly below its diameter $D$. Thus $x\le1$. The diameter occurs $k/2$ times for even $k$ and $k$ times for odd $k$, by the chord angles. We may assume $\mu(1)>n$.

| Diameter endpoints | Branch | Reason |
|---|---|---|
| Triangle | All | Unit richness impossible; see below, or [1985, diameter triangles](../equilateral-diameter-triangle-classification-1985/theorem.md). |
| Odd $k\ge5$ | $x<1$ | Unit richness impossible; see below. |
| Odd $k\ge5$ | $x=1$ | [1887, regular odd endpoints](../regular-odd-diameter-endpoints-rare-distance-1887/theorem.md). |
| Even $k\ge4$ | $x=1$ | [1892, active chord at second rank](../regular-even-unit-polygon-third-rare-1892/theorem.md). |
| Even $k\ge4$ | $x<1$, $r<1/2$ | Unit richness impossible by [1902, separation](../regular-even-third-rank-separation-1902/theorem.md). |
| Even $k\ge4$ | $x<1$, $r=1/2$ | [1895, antipodal unit lens](../regular-even-antipodal-unit-lens-1895/theorem.md). |
| Even $k\ge6$ | $x<1$, $r>1/2$ | [1993, strict regular layer](theorem.md). |
| Square | $x<1$, $r>1/2$ | The strict-layer proof with the square estimates below. |

## The odd exclusion, including the triangle

The diameter edges form a single odd cycle: their step is $(k-1)/2$, coprime to $k$. A unit pair outside $A$ would force every diameter to cross it. Indeed all sites lie in both unit disks about the pair, so any two other sites on the same closed side are less than one apart by the half-lens inequality of [1993, §1](theorem.md). Such crossings would give a bipartition of the odd cycle.

In the two exclusion rows there are no active unit pairs. Also $R<1$. For $k\ge5$ this follows from $2R\cos(3\pi/(2k))=x<1$. For the triangle there are at least two distinct sites outside $A$. Their distances to all active sites are at most one. Averaging the three squared distances from such a site $Y$ gives $R^2+|Y|^2\le1$ in centered coordinates; at least one $Y$ is noncentral.

Every site outside $A$ participating in a unit pair must therefore have an active unit neighbor. Such a site lies on the boundary of the active unit-disk intersection. By angular order its farthest active vertices are the one or two closest to its opposite radial direction. A double contact is possible only on the $k$ rays opposite the active gap bisectors, with at most one point per ray: the squared distance at radius $s\ge0$ is $R^2+s^2+2Rs\cos(\pi/k)$, strictly increasing. Thus there are at most $n-k$ first contacts and at most $k$ extra contacts. Sites with no unit neighbor contribute zero. This contradicts $\mu(1)>n$.

## Even scales

For even $k$ put $\theta=\pi/k$, so $x=2R\cos\theta$ and
\[
              r=\sqrt{1-R^2\sin^2\theta}-R\cos\theta .
\]
When $x<1$, [1902](../regular-even-third-rank-separation-1902/theorem.md) gives $r\ge1/2$ and, in the strict case, existence of $d>x$ at rank three. The equality $r=1/2$ is exactly $R^2+R\cos\theta=3/4$, the hypothesis of [1895](../regular-even-antipodal-unit-lens-1895/theorem.md), by squaring with both sides positive. In particular the equality case is not treated as strict; opposite selected junctions are possible there.

## Square supplement for the strict case only

We verify the transfer of [1993](theorem.md) rather than applying its $k\ge6$ statement to a square. Use its notation with $h=2$. Here $\theta=\pi/4$, $R,r>1/2$, $x=\sqrt2 R=D/\sqrt2<d$, hence $D<\sqrt2 d$ and $D^2<1+d^2$ as $d<1$. We have $t=\max(R,r)<1$ by the lens equation. This suffices for the junction witness and the strict slot angle bound $\arcsin(t\sin\theta)<\theta=\pi/2-\theta$. The numerical cap bound from §2 is replaced as follows.

Put the four active vertices on the coordinate axes. The entire set lies in $[-R,R]^2$, since every site outside $A$ is in $K$ and both its absolute coordinates are at most $1-R<R$. In the polygon on $H$ or with a visible site inserted, every side lies in one closed quadrant because the axes' active vertices occur in the cyclic order and the polygon contains zero in its interior. By symmetry take the first quadrant. Its outward supporting normal has both coordinates strictly positive: with one nonpositive coordinate the projection of a first-quadrant site cannot reach the maximum over the four active vertices except possibly at one axis vertex. In the zero-coordinate case only that axis vertex reaches the corresponding coordinate maximum. Thus any site in the closed outer half-plane lies in that same quadrant, since a negative coordinate gives strictly less than the maximum active projection. The site and both side endpoints are consequently in $[0,R]^2$, of diameter $\sqrt2R=x<d$. This is exactly the outer-side exclusion required in §2. In the slot-blocking argument the three consecutive vertices have **nonnegative** rather than necessarily positive projection along $P$, still strictly above the negative projection of the supported pin.

For clarity the jump accounting does not require a third jump. The two opposite-gap pairs use four distinct active vertices per pair, each active vertex has two different directed slots, and there are no active pairs at $d$ or one. The two lists within each jump and their four bounding contacts are distinct even when a list is a singleton. A cut-to-cut pair outside its internal lists is tested from its two ends exactly as in §2, not assigned by a choice of direction around the two-jump cycle. The reciprocal-placement argument uses just the two bounding diameters of its jump and cuts there; the remaining tests and charges in §§3–6 are local to the indicated lists, angular half-arcs and slots. Thus (3)–(11) of the strict-layer proof hold also here, giving $\mu(d)\le n-1-\ell$ in this branch.

The corollary is about the exact diameter endpoints, not the shape of the entire convex hull and not arbitrary diameter graphs.
