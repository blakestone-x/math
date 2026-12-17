# An explicit square-optimal share band for all convex quadrilaterals

17 December 2026. Let \(I_Q(c)\) denote relative perimeter at area share \(c\), counting only internal perimeter, and set \(p=\min(c,1-c)\). Normalize area to one.

**Theorem.** For \(1/\pi\le p\le17/50\), the square uniquely maximizes \(I_Q(c)\) over all convex quadrilaterals, with maximum squared value \(1\). For \(0<p<1/\pi\), the maximal squared value is \(\pi p\), attained precisely by rectangles whose shorter side squared is at least \(\pi p\).

By [BBF, Remark 7(ii)], the least-angle candidate is \(2\alpha_{\min}p\le\pi p\). Equality in the angle bound forces four right angles. For rectangles [BBF] gives exactly \(\min(\pi p,b^2)\) where \(b\) is the shorter side. This proves the assertion for \(p\le1/\pi\). On \([1/\pi,17/50]\) the square has squared value one; suppose \(I_Q(c)\ge1\).

Let \(\eta=\pi/2-1/(2p)\). The angle bound and angle sum put every interior angle in \([\pi/2-\eta,\pi/2+3\eta]\). Each exterior turn is at most \(\pi/2+\eta\) and the other pair gives a lower bound for every sum of two turns. Hence consistent orientations of opposite sides have angular difference at most \(2\eta<24/119=:C\), using \(\pi<22/7\). Every strip width containing \(Q\) is at least one: a line perpendicular to the strip walls sweeps the desired area and cuts a section no longer than the width. The diameter is at most two: the triangles from a diameter segment to the perpendicular extrema on its two sides, counting a zero-area triangle if necessary, have total area half the diameter times the corresponding width.

Write the vertices as corner images of
\[
 X(u,v)=X_0+au+bv+wuv,\qquad (u,v)\in[-1/2,1/2]^2.
\]
The oriented shoelace formula gives \(\det(a,b)=1\); side vectors in consistent orientations are \(a\pm w/2,b\pm w/2\). Put \(k=|\det(a,w)|,\ h=|\det(b,w)|,\ Z=k+h\). Opposite angles and diameter give \(Z\le8C\). The width normal to \(a\) is \((1+k/2)/|a|\): project the four vertices, obtaining two pairs with centers separated by \(1/|a|\) and each pair having range \(k/(2|a|)\). Likewise the width normal to \(b\) is \((1+h/2)/|b|\). Therefore \(|a|\le1+k/2,\ |b|\le1+h/2\). The representation \(w=\det(a,w)b-\det(b,w)a\) gives \(|w|\le Z+Z^2/4\).

Each of \(k,h\) is the product of two opposite side lengths times the sine of their angle. Bounding the product by the average of the squares gives \(k\le C(|a|^2+|w|^2/4)\) and \(h\le C(|b|^2+|w|^2/4)\). Consequently
\[
 Z\le F(Z),\qquad F(z)=\frac{24}{119}\left(2+z+z^2/4+(z+z^2/4)^2/2\right).
\]
The function is increasing on \(z\ge0\). Since \(8C<13/8\), iterate the explicit upper bounds
\[
 13/8\ \longrightarrow\ 7/5\ \longrightarrow\ 23/20\ \longrightarrow\
 19/20\ \longrightarrow\ 4/5\ \longrightarrow\ 7/10\ \longrightarrow\
 13/20\ \longrightarrow\ 5/8 ,
\]
where \(x\to y\) means \(F(x)<y\). The seven rational differences in order are
\(12791/1392640,\ 781/148750,\ 2053117/76160000,\ 1535917/76160000,\ 1501/148750,\ 59677/4760000,\ 888557/76160000\), all positive.

The four inter-angles between \(a\pm w/2\) and \(b\pm w/2\) are interior angles or their supplements, hence within \(3\eta\) of right. This is also true of the angle between the averages \(a,b\): lift each pair of directions to a common interval of length at most \(2\eta\), take the second pair counterclockwise from the first, and take the angular extrema of both pairs. The four cross-differences are within \(3\eta\) of right by convexity and the corner-angle bounds, so all differences between directions in the respective intervals are as well. Consequently \(|a\cdot b|\le |a||b|\sin(3\eta)<1/2\), using \(3\eta<1/3\) and \(|a||b|\le(1+Z/4)^2\) with \(Z<5/8\). Squaring the representation of \(w\) and using the length bounds gives
\[
 |w|^2\le Z^2+kh[-2+Z+kh/2+2|a\cdot b|]\le Z^2.
\]

For an opposite pair with centers \(X_0\pm b/2\) and directions \(a\pm w/2\), suppose first \(k>0\). Their supporting lines intersect with longitudinal parameters \((-1\mp\det(b,w)/2)/\det(a,w)\). Both parameters lie outside the same end of \([-1/2,1/2]\), since \(Z<5/8\). The convex hull added by their intersection is the triangle on the nearer joining edge: the apex is on the two supporting lines and beyond the nearer edge, with the far edge on the other side. The area added is
\[
 \Delta=\frac{(1-k/2)^2-h^2/4}{2k},
\]
by multiplying the two distances from the apex in longitudinal parameters and then multiplying by \(k/2\). The small angle of the supporting wedge is \(\theta=\arctan(k/(|a|^2-|w|^2/4))\), with positive denominator by the small opposite angle. The squared candidate in [BBF, (13)] is \(2\theta(p+\Delta)\). Using \(\arctan x\le x\) gives
\[
 I_Q(c)^2\le \frac{1-(1-2p)k+(k^2-h^2)/4}{|a|^2-|w|^2/4}.
\]
For \(k=0\) the sides are parallel at distance \(1/|a|\), and the same fraction equals the squared distance since \(w\parallel a\) and \(h^2=|w|^2/|a|^2\). Interchanging \(a,b\) and \(k,h\) gives the other pair. Both fractions must be at least one; adding cancels the quadratic terms in \(k,h\). As \(|a|^2+|b|^2\ge2\det(a,b)=2\), this yields
\[
 (1-2p)Z\le |w|^2/2\le Z^2/2.
\]
If \(Z>0\), this would give \(1-2p<5/16\), contradicting \(1-2p\ge8/25\). Thus \(w=0\), and the two parallel-pair bounds give \(|a|,|b|\le1\); determinant one forces perpendicular unit vectors. This is exactly a square.

[BBF] B. Bogosel, D. Bucur and I. Fragalà, [*Symmetry breaking in the polygonal Szegö–Weinberger inequality as \(p\to1^+\): the longest shortest-fence quadrilateral*](https://arxiv.org/html/2609.07929v1), Remark 7(ii), formula (13). Their bisection maximizer is nonsquare. This proof gives a lower bound on the extent of the unrestricted square-optimal regime; it does not identify its exact endpoint or claim the winning shape at all shares. No priority or external peer-review claim.