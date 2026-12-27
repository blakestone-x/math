# Arbitrary-rotation two-point containment is zero for every fixed noncircular ellipse

Candidate, 27 December 2026. Independent mathematical and priority review required. Source Bose–Miraftab–Tuttle, *Containment Problems in Convex Sets*, arXiv:2611.08835v1 https://arxiv.org/pdf/2611.08835v1, §8 printed p21, asks what happens when rotations by any angle are permitted after studying fixed homothets and the half-turn of a triangle. A prior TrueTuring Dec9 Lean solution covers triangles exactly (https://the-omega-institute.github.io/trureturing-mdbook/Problems/bose-2026-triangle-containment-arbitrary-rotation.html, commit 8d10128 PR41995) and expressly leaves other convex bodies outside scope. We credit that result, not claim a new resolution of the triangle case.

## Theorem

Let \(E\) be any fixed filled planar noncircular ellipse, with arbitrary positive semiaxes \(a>b>0\). Let P be any finite set of distinct points on any common circle of positive radius, and let p,q be any distinct points of P. There exists a positive orientation-preserving similarity image E' of E such that
\[
E'\cap P=\{p,q\},\qquad p,q\in\partial E'.
\]
Indeed E' is contained in the entire closed disk bounded by the sample circle, and its intersection with that circle is exactly {p,q}. Thus the worst-case guaranteed number of other points in an arbitrary rotated homothet is zero for every fixed noncircular ellipse, for every n≥2, even if the sample is prescribed to be any n points of a circle (including antipodal pairs). This is in sharp contrast to fixed-orientation ellipse homothets, which are affinely equivalent to disks, and to disks under arbitrary rotations, for which rotations do not enlarge the homothet family and positive bounds are known. In particular the source's rotation extension fails even for real-analytic smooth uniformly positively curved shapes arbitrarily close to the disk.

## Proof

Up to a fixed orientation-preserving rigid motion, write
\[
E=\{(x,y):x^2/a^2+y^2/b^2\le1\},\qquad D=a^2-b^2>0.
\]
For \(c\in[0,D/b)\), let \(O_c=(0,c)\) and let \(R_c=\max_{z\in E}|z-O_c|\), the radius of the enclosing circle centered at O_c. Since the squared distance is strictly convex, its maximum over the compact convex E is attained only on the boundary: an interior point has nearby points in opposite directions, and at least one has larger squared distance. On the boundary write \(z=(a\cos\theta,b\sin\theta)\), \(s=\sin\theta\). Then
\[
|z-O_c|^2=a^2+c^2-Ds^2-2bc s.
\]
This strictly concave quadratic in s∈[-1,1] attains its unique maximum at \(s_c=-bc/D\in(-1,0]\). Consequently the disk \(\overline B(O_c,R_c)\) contains E, and the circle intersects E at exactly two boundary points
\[
z_c^\pm=(\pm a\sqrt{1-s_c^2},\, b s_c).
\]
Both points are distinct for the allowed c interval. Relative to its center their vectors are
\[
z_c^\pm-O_c=(\pm A_c,-H_c),\qquad
A_c=a\sqrt{1-b^2c^2/D^2}>0,\quad
H_c=c-b s_c=c\,a^2/D\ge0.
\]
Thus the minor angular separation of these two contact directions is
\[
\vartheta(c)=2\arctan(A_c/H_c)\quad (c>0),\qquad \vartheta(0)=\pi.
\]
The formula follows by resolving the two vectors symmetrically around the downward axis. It is continuous on the half-open c interval (extend continuously at zero). It is strictly decreasing from π to 0, because A_c strictly decreases and H_c strictly increases for c>0, with A_c tending to 0 and H_c to a positive value at the upper endpoint. So every minor separation θ∈(0,π] occurs at a valid c with exactly two contacts.

Let the sample circle center/radius be O,r, and θ be the minor angular separation of p−O and q−O. Choose the corresponding c. A positive direct similarity taking O_c to O and scaling by r/R_c maps the entire enclosing disk onto the sample disk. Choose its rotation to send the two contact directions onto the unordered pair {p−O,q−O}, normalized by r. Such a planar rotation exists: equality of the minor angular separation permits the cyclic ordering of the contact pair to be chosen to match that of the target; the antipodal case is also immediate. Denote the similarity by S. Then S(E) is inside the sample disk and its circle intersection is precisely S({z_c^+,z_c^-})={p,q}. As every sample point lies on that circle, no other point of P is in S(E). The two contact points lie on ∂S(E) because their preimages are boundary points. This proves the theorem.

The fixed ellipse may have semiaxis ratio a/b as close to one as desired, but cannot equal one (D=0), consistent with disk results. The proof is elementary exact geometry, not an approximate shape limit. It does not assert the rotation-only version for ellipses (translations and scaling are used), nor any claim for every general analytic convex body.

## Prior scope and current screening

Bárány–Larman, *A combinatorial property of points and ellipsoids*, Discrete Comput. Geom. 5 (1990) 375–382, DOI10.1007/BF02187798, is cited by the source for ellipses/ellipsoids with unrestricted shapes and larger selected subsets. It is not automatically a result about one fixed eccentricity under similarities; our theorem is specifically that every noncircular fixed ellipse suffices for pair isolation on any circle. Direct primary text of Bárány–Larman should be checked before making priority assertions, along with older related point containment work. Focused search combinations of rotated ellipse, fixed eccentricity, enclosing circle pair, Bose/Miraftab/Tuttle source produced no identified exact fixed-noncircular-ellipse pair-isolation theorem; the earlier TrueTuring triangle theorem is expressly credited and outside this shape class. Root's current repo exact source-ID query had no direct BMT packet at initial check; recheck at publication time. No priority certification. Independent audit required.
