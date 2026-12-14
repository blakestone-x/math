# No pure quarter-circle pocket with a one-triple outer run

## 1. A radial cut criterion

Let $U$ be a bounded open set in a right-angle quadrant based at $W$. Assume it is radially filled from $W$: on each open quadrant ray its intersection is an initial interval from $W$, possibly empty, with $W$ itself on the boundary. Write $\theta(\rho)$ for the measure in radians of the open quadrant directions whose point at radius $\rho$ is in $U$. Assume also $\theta(s)<\pi/2$ for all sufficiently small $s>0$. Then **for every** $0<v<|U|$ there is a subset of $U$ of area $v$ with squared relative perimeter strictly less than $\pi v$.

Indeed $\theta$ is nonincreasing, so the strict aperture bound holds at every positive radius. The area of $U\cap B_\rho(W)$ is
\[
               v(\rho)=\int_0^\rho s\,\theta(s)\,ds
                 \ \ge\ \tfrac12\rho^2\theta(\rho).
\]
It is continuous, tends to zero initially and to $|U|$ for large $\rho$, so choose a radius with $v(\rho)=v$. The perimeter of this set relative to the open $U$ is exactly $\rho\theta(\rho)$, by restricting the perimeter measure of the ball to $U$. When $\theta(\rho)>0$ its square is strictly below $\pi\rho^2\theta(\rho)/2\le\pi v$; for $\theta(\rho)=0$ the alleged strict inequality is immediate from $v>0$. No convexity or concavity of the relative profile is used here.

## 2. The mixed-turn Jordan geometry

Let $U$ be a bounded Jordan domain in the first quadrant with boundary, in counterclockwise order, consisting of the straight wall interval from $O=(0,0)$ to $B=(b,0)$, a single circular arc from $B$ to an interior point $Q$, a single circular arc from $Q$ to $W=(0,w)$, and the wall interval from $W$ to $O$, where $b,w>0$. The relative interiors of the two curved arcs are in the open quadrant, and there are no additional boundary contacts. At $Q$ assume the exterior turn is $+\pi/3$, equivalently the region occupies the $120^\circ$ sector there. At each wall tip assume the arc is perpendicular to its physical wall. Suppose the first arc has strictly negative signed curvature and the second has strictly positive signed curvature. We show $U$ satisfies §1 at $W$.

With the counterclockwise orientation the wall-tip tangents on the two arcs are north at $B$ and west at $W$. Denote their signed turns by $a<0$ and $\phi>0$. The smooth total is $a+\phi=\pi/6$ by the turning theorem, since the three wall corners (including $O$) contribute $3\pi/2$ and $Q$ contributes $\pi/3$. There is no congruence ambiguity here. Write $R>0$ for the radius of the positive second arc. Its support circle has center $W-R(0,1)$. Traversing that arc in reverse from $W$, the horizontal coordinate is $R\sin t$, where $t$ runs from 0 to $\phi$. Since it lies strictly in the open quadrant after departure, including at $Q$, it follows that $\phi<\pi$. In particular
\[
                         \pi/6<\phi<\pi,\qquad 0<-a<5\pi/6 .
\]
The last tangent of the negative arc has a bearing $\pi/2+a=2\pi/3-\phi$. The positive arc has starting bearing $\pi-\phi$ and chord bearing $\pi-\phi/2$ (the sinc factor for this chord is positive). Thus the angle from the incoming terminal tangent of the negative arc to the vector $W-Q$ is $\pi/3+\phi/2\in(0,\pi)$. This proves that $W$ is **strictly** left of the directed tangent of the negative arc at $Q$. It is also strictly left at $B$, because that tangent points up and $W$ has horizontal coordinate zero, less than $b$.

Write $C_-$ and $R_->0$ for the center and radius of the negative arc. At its point $X$ the left normal to the directed tangent is the outward radial unit vector $n=(X-C_-)/R_-$. The left-of-tangent test at $X$ is exactly
\[
                (W-C_-)\cdot n>R_-.
\]
The acceptable $n$ form one open arc of directions shorter than a semicircle, because $R_->0$ and the set is nonempty by the strict endpoint checks. The outward radial direction of the negative arc traverses the unique minor angular interval between its endpoint directions, because its signed turn has magnitude less than $\pi$. Consequently every point of the negative arc passes the strict test, including both ends. On the positive arc the same left-of-tangent test is strict except at $W$: the arc is directed counterclockwise, and $W$ is a different point on its strictly convex support circle. The bottom wall also passes strictly, and the left wall has equality identically.

Along $\partial U$ minus the point $W$, use the continuous argument of $X-W$ in the closed right half-plane, where it has values in $[-\pi/2,\pi/2]$. This choice disallows angular wrapping even at a corner. Starting on the left wall immediately below $W$, the bearing is $-\pi/2$. On every other open piece it strictly increases in the direction of traversal, because
\[
       \frac{d}{ds}\arg(X-W)
          =\frac{\det(T,W-X)}{|X-W|^2}>0
\]
for the CCW unit tangent $T$. At piece joins the bearing is continuous. Its final limiting bearing at $W$ is 0 because the incoming tangent is west. Thus all boundary points are in the closed right-and-below quadrant at $W$; the open Jordan interior lies in its open quadrant as well. Each interior quadrant ray has exactly one boundary point other than $W$, by the strict bearing increase on the non-left-wall path. Near $W$ it is inside $U$ on that ray because the wall and arc meet at an interior right angle, and sufficiently far it is outside because $U$ is bounded. Without a second boundary crossing it is therefore an initial radial interval. This proves the required radial filling without presupposing convexity or a generic ray transversality.

Finally, in a sufficiently small neighborhood of $W$ the only boundary pieces are the left wall and the positive circular arc. The domain is on the inside of that arc's support circle there. For $X=W+\rho(\cos\theta,\sin\theta)$ with $-\pi/2<\theta<0$, membership in this circle's interior requires
\[
                   \sin\theta<-\rho/(2R).
\]
For every sufficiently small positive $\rho$ this omits a positive interval of directions near $\theta=0$. Thus the strict aperture hypothesis of §1 is satisfied. In particular, in this nonconvex mixed-turn geometry
\[
                 I_U(v)^2<\pi\min(v,|U|-v),\qquad 0<v<|U|.
\]
If the positive arc is at the other wall, reflect across the angle bisector of the perpendicular walls and reorient the reflected boundary counterclockwise. These two reversals preserve each signed curvature relative to the region, exchange the far tips, and restore the bounds just proved.

As an exact geometry check, take \(B=(\sqrt3-1,0)\), \(Q=(\sqrt3/2,1/2)\), and \(W=(0,1)\). The first arc belongs to the unit circle centered at \((\sqrt3,0)\), is traveled clockwise by \(\pi/6\), and ends with bearing \(\pi/3\). The second belongs to the unit circle centered at \(O\), is traveled counterclockwise by \(\pi/3\), and starts with bearing \(2\pi/3\). Their open height ranges \(0<y<1/2\) and \(1/2<y<1\) keep them disjoint. This realizes the mixed-turn Jordan geometry, not a minimizing configuration.

## 3. Application to actual regular partitions

**Theorem 2896.** In an open rectangle consider an actual finite regular representative of a global prescribed-label-area BV minimum, counting each internal interface once and no wall length. At all interior triples three distinct labels occupy $120^\circ$ sectors; the true edges are circular or straight and the sole contacts with smooth walls are perpendicular tips. Labels may fragment. Suppose the following marked configuration occurs:

* A complete quarter disk $D$ of radius $r>0$ at a rectangle corner is a whole Jordan chamber. Its closure avoids the two other rectangle sides, and its full circular boundary is one actual interface edge.
* A single actual Jordan chamber $F$ of a different label is adjacent along that full circular edge. The only contacts of $F$ with the rectangle boundary are one interval on each of those two adjacent walls, from the corresponding old quarter-circle tip to a farther perpendicular tip away from all corners. Its complementary off-wall path from one far tip to the other is simple and has at most one regular interior triple, and no extra contacts, reentrant boundary visits or holes.

Then this configuration is impossible, at any mass ratio. Its nonconvex mixed-turn case is handled directly in §§1–2; no arbitrary nonconvex exterior is being excluded.

To verify this application, fill the shared circular edge into $D\cup F$. The two Jordan closures meet exactly along that crosscut, because every earlier point of either pocket wall interval and the pocket corner has an inward relative neighborhood in $D$. Thus the two remaining paths form a simple Jordan boundary, without overlap or additional wall visits. The shared tips disappear from its off-wall boundary and become points on straight wall runs. There are exactly three wall angle turns $+\pi/2$. In the one-triple case there is one outer turn $+\pi/3$, so the sum of the two outer smooth turns is $\pi/6$. When there is one triple and one signed curvature is negative, the other is strictly positive and the situation is exactly §2.

For completeness, if both outer signed curvatures are nonnegative, the Jordan boundary is convex: its lifted tangent angle is nondecreasing through $2\pi$. For a smooth tangent line the signed distance of the boundary from that line starts and ends at zero, with derivative proportional to the sine of the intervening turn, first nonnegative and then nonpositive. Thus each smooth tangent is supporting, and by continuity the Jordan boundary coincides with its convex-hull boundary. At least one outer arc has positive curvature by the smooth-turn sum. At its far tip the convex domain is contained in the right-angle supporting quadrant and is radially filled; the same local circle condition as in §2 gives the strictly smaller aperture. Hence §1 supplies the same strict relative cut in this case without invoking a profile theorem. The configuration with no outer triple is also impossible: its sole arc has smooth turn $\pi/2$, so it is positive, the filled domain is convex by the same argument, and §1 applies at either far tip.

In the filled $U$, take the shorter relative cut of area $A=\pi r^2/4$ from §1. Its perimeter is strictly less than the old quarter-circle length $\sqrt{\pi A}$. Assign the two new pieces of $U$ to the two original labels of $D,F$ and leave all other physical pieces untouched, so all full label areas are exactly preserved. Along $\partial U$ away from the actual walls the old outer arcs already were true interfaces; after relabeling they are charged at most once against their unchanged outside traces. This is an admissible BV gluing on the piecewise smooth Lipschitz Jordan boundary, with no new charge at its finitely many vertices or along the rectangle walls. Thus total perimeter strictly decreases, a contradiction. No connectedness of either **full** label is required before or after this competitor.

For the actual ten-equal-area square, the hypotheses about two such physical chambers and their side traces follow for a single-edge quarter pocket from [2673][reg], [2681][holes], and the exterior-chamber description in [2700, §1][corner]. In particular, the outside special chamber of any whole one-edge quarter pocket must have **at least two** interior triples on its complementary path. This is a restriction on a branch of the true minimizing geometry only. The argument does not rule out other quarter pockets, arbitrary fragmentation, or any remaining ten-square incidence; no claims of priority or external peer review are made. It is analytic, uses no numerical tests, and does not depend on the convex-profile or mass-ratio results in 2892.

[reg]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[holes]: https://github.com/blakestone-x/math/blob/7aae7e293fb1d606ec9ce9cc52e5c1bc627c7fb6/Square-Partitions/rectangle-no-holes-global-minimizers-2681/theorem.md
[corner]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
