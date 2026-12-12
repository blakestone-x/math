# Odd diameter cycles without extra hull vertices: the exact maximum and all equality cases

**Theorem.** Let k≥5 be odd. Take N=k+L distinct points in the plane, with exactly k strict convex-hull vertices. Suppose the diameter graph on its nonisolated vertices is a k-cycle. No regularity is assumed. Let D>d be the largest and second-largest distances, and m(d) the number of unordered pairs at d. Then

    m(d) ≤ k + L + min(L,k).

This bound is attained for every L≥0. Equality forces the k hull vertices to form a regular polygon. More precisely, normalize that polygon to circumradius one, write d₀ for its second-largest distance, and let K be the intersection of the k closed disks of radius d₀ centered at its vertices. Then all extremizers, up to similarity, are given by:

* For L≤k take any L of the k double contacts of K.
* For L≥k take all k double contacts and any L−k distinct single contacts on the open arcs of K.

Here a contact is a point of the boundary of K, and its type counts the tight circles. In particular the statement with L=0 only concerns the outer polygon. No assertion is made here about an arbitrary nonregular k-cycle with additional strict hull vertices. This is not a solution of Erdős #132.

## 1. The only candidates among the active vertices

Every diameter endpoint is a strict hull vertex by strict convexity of squared distance. Thus the active vertices are precisely the k hull vertices; call the others nonstrict, including points in the relative interiors of hull sides. Two disjoint diameters must cross: otherwise the strict diagonal-sum inequality on their convex quadrilateral would give two diagonals totaling more than 2D.

Write k=2r+1 and order the hull vertices counterclockwise. Fix a diameter edge. Deleting both endpoints leaves the other k−2 cycle vertices on a path whose consecutive vertices alternate sides of the edge line, by crossing. These sides have r and r−1 vertices. Thus each diameter joins hull indices differing by ±r. There are k possible such edges, all present. The diameter walk can be oriented to increment by r.

As in [batch 1364](../alternating-odd-diameter-cycle-bound-1364/theorem.md), take a hull pair 0,j with 1≤j≤r−2, up to relabeling. The diameter j+1,j+1+r is disjoint and noncrossing with that pair. If the pair had length d, both diagonals would have length D: their sum strictly exceeds D+d. But 0,j+1 is not a diameter. This argument needs no occupied gap. The only remaining nondiameter candidates have step r−1, giving at most k pairs. They are precisely the three-edge chords of the diameter walk since 3r≡r−1 modulo k.

## 2. An unconditional lower bound on d/D

Normalize D=1 for this section and put w=d/D. In diameter-walk order let A,B,C,F be consecutive, b=∠ABC and c=∠BCF. Both angles are positive and at most φ=2 asin(w/2)<π/3: the flanks AC and BF have hull step one and are not diameters. Since AB and CF cross, A,F are on the same side of BC. With B=(0,0), C=(1,0), take A=(cos b,sin b) and F=(1−cos c,sin c). Hence the symmetric formula from batch 1364 gives

    AF² = f(b,c) = 3−2cos b−2cos c+2cos(b+c).

This function is strictly decreasing in each variable on (0,π/3)²: the b derivative is −4sin(c/2)cos(b+c/2)<0 and symmetrically for c. Here we use the comparison in the **lower** direction. Since AF is a nondiameter,

    w ≥ AF ≥ sqrt(f(φ,φ)) = 2cos φ−1 = 1−w².

Therefore w≥(sqrt(5)−1)/2>1/sqrt(3), including k=5. Return to arbitrary scale.

## 3. Nonstrict sites including the single-site case

A nonstrict point P cannot be farthest from another site. Hence P is diameter-inactive and every d-neighbor of P is active: otherwise P would be farthest from that neighbor. In particular no d-pair joins two nonstrict sites.

The active d-neighbors of P on its radius-d circle lie in an open semicircle. Otherwise their convex hull contains P by strict separation. By the planar convex-hull theorem for three points (Carathéodory), some two or three directions already surround the origin. An antipodal pair has chord 2d>D. In the triangle case the three angular gaps sum to 2π and are each at most π, so one gap is in [2π/3,π]; its chord is at least sqrt(3)d>D by §2. Both are impossible.

This supplies the only use of a second inactive site in the [local degree proof of batch 1030](../second-distance-local-degree2-1030/README.md), even when L=1. We include the rest of the argument. Suppose A,B,C are three active d-neighbors in angular order in that semicircle with successive gaps α,β. Since AC is longer than AB and BC, these last two distances are at most d, so α,β≤π/3. Let Q be a diameter partner of B. Then 0<ρ=PQ≤d. At least one of QA,QC is D: otherwise the radius-d disk at Q contains A,C and therefore the shorter arc between them on P's circle (its allowed directions form an arc shorter than a semicircle), contradicting QB=D.

Say QA=QB=D. Then Q is on the perpendicular bisector of AB through P. The ray to the short-arc midpoint would give QA²=d²+ρ²−2dρ cos(α/2)<d². On the opposite ray, α/2+β≤π/2 gives QC²=d²+ρ²+2dρ cos(α/2+β)>d², hence QC=D. The distinct circles about P and Q would share three points, impossible. This proves the degree bound two. The local circle argument is in the tradition of K. Vesztergombi, [*On large distances in planar sets*](https://doi.org/10.1016/0012-365X(87)90027-6), as credited in batch 1030.

At most k nonstrict sites have degree two. Indeed all nonstrict sites lie in the intersection of the active radius-d disks. For L≥2 this intersection has interior by taking the midpoint of two distinct such sites. The [arc argument of batch 1436](../alternating-odd-diameter-cycle-sharp-multiplicity-1436/theorem.md) applies directly: on each circle every other disk cuts a shorter-than-semicircle arc, whose common intersection is empty, a point or a single short arc. A double contact is tight in exactly two disks, whose circles cross transversely since the intersection has interior; it uses an endpoint of a positive arc on each. At most 2k such endpoints are available. For L≤1 the number of doubles is trivially at most k. Thus the nonstrict contribution is at most L+min(L,k). Together with §1 this proves the theorem's upper bound.

## 4. Rigidity of the outer polygon

Equality requires all k three-edge chords to have length d. Write θ_i for the pivot angles in diameter-walk order. Then

    f(θ_i,θ_(i+1)) = f(θ_(i+1),θ_(i+2)).

By symmetry and strict monotonicity, θ_i=θ_(i+2). Since k is odd, all turns agree. Every consecutive triple in the walk is counterclockwise (hull indices j,j+r,j+2r), so the signed turns of its edges are all the same positive angle π−θ_i. The edges also all have length D. Thus one rotation followed by a translation takes every walk vertex to the next: choose the rotation taking each directed edge to its successor and the translation matching the first two vertices. This is a rotation about a fixed point, since its angle is nonzero modulo 2π. The orbit has exactly k distinct points and closes after k steps. Its underlying vertex set is a regular k-gon.

## 5. All positions of the extra sites

For the regular unit ring write u=cos(π/(2k)), v=cos(π/k), so D=2u and d₀=2cos(3π/(2k))>1. Equality requires d=d₀ by the outer count. The following strengthens the existence construction in [batch 1443](../regular-odd-diameter-cycle-exact-maximum-1443/theorem.md).

For a point at radius s, the farthest outer vertex lies within angle π/k of the opposite radial direction, so its squared distance is at least

    f₀(s)=1+2vs+s².

Equality holds for a nonzero point precisely when two neighboring outer vertices tie for farthest. For odd k the corresponding rays are exactly the k outer-vertex rays. Consequently K lies in the disk of radius R=sqrt(d₀²−1+v²)−v. Each of these rays has exactly one double contact, at R, and there are no others. The origin has no contact. Moreover

    f₀(d₀/2)−d₀² = 1+v d₀−3d₀²/4 > 1−d₀²/4 > 0,

because d₀<2v and d₀<2. Thus R<d₀/2<v. All of K lies strictly inside the regular polygon (inradius v), and **every** pair in K has distance below d₀. Its boundary outside the double contacts consists of open arcs with exactly one tight circle; such contacts exist in abundance since K contains the origin in its interior and has only finitely many double contacts.

Therefore equality requires exactly the contact choices in the statement: for L≤k every nonstrict site must contribute two pairs; for L>k all k double contacts and L−k single contacts are necessary. Conversely every indicated selection leaves the original diameters unchanged and gives exactly the asserted number of d₀-pairs. This proves attainability and the equality classification.

The h=k,L=k regular double-contact construction is classical; see the attribution and page-specific reference in batch 1443 to Vesztergombi (1987), pp. 197–198 and Figure 7. No priority claim is made. The proof here is analytic.
