# A one- or two-arc outer crosscut cannot enclose a quarter pocket in a rectangle minimum (2831)

Let \(Q\) be an open rectangle, with internal partition perimeter counted once and no wall length. Place one corner \(O\) at the origin with its two adjacent walls along the positive axes. Let \(U\subset Q\) be an open Jordan domain whose boundary consists of the two wall segments \(OP,OQ_0\), where \(P=(w,0)\), \(Q_0=(0,v)\), \(w,v>0\), and one of the following outer crosscuts:
* one regular circular or straight arc from \(P\) to \(Q_0\);
* two regular circular or straight arcs from \(P\) to \(T\) and from \(T\) to \(Q_0\), with one interior junction \(T\) whose \(U\)-side angle is \(\omega\in(\pi/2,\pi)\). In a regular unit-tension partition \(\omega=2\pi/3\).

All open crosscut arcs and \(T\), where applicable, lie in \(Q\); their interiors are disjoint. The tips are perpendicular to their walls and are not rectangle corners. Thus the closure of \(U\) has no contact with the other rectangle sides. Suppose that for some \(r>0\) the open quarter disk \(D=\{x,y>0:x^2+y^2<r^2\}\) lies in \(U\), and its open quarter-circle arc lies wholly in \(U\). Write \(A=|D|=\pi r^2/4\); assume \(0<A<|U|\).

**Theorem.** There is a measurable \(F\subset U\) with \(|F|=A\) and
\[
                     P(F;U)<\frac{\pi r}{2},
\]
where \(P(\,\cdot\,;U)\) is the relative BV perimeter in the open domain. In particular, a rectangle global perimeter minimizer with any positive prescribed label areas has no such quarter pocket \(D\) if the rest of \(U\) is a single exterior geometric chamber and the outer crosscut is already an interface. This does not require the two labels to be connected elsewhere. It excludes neither arbitrary outer-crosscut geometry nor all fragmented minimizers.

## 1. A curved supporting tip and radial chords

First take the two-arc case. Orient the bottom-to-junction arc from \(P\) toward \(T\) and the left-to-junction arc from \(Q_0\) toward \(T\). Write \(a,b\) for their signed tangent turns in those directions, positive for a counterclockwise turn. A curved arc starting perpendicular to its wall has its circle center on the wall. Starting into \(Q\), it cannot reach absolute turn \(\pi\), since it would then return to that wall before or at \(T\); if it is a line its turn is zero. Thus \(-\pi<a,b<\pi\), with no winding ambiguity.

The counterclockwise boundary of \(U\) proceeds \(O,P,T,Q_0,O\); it uses the second arc in reverse. Its right angles contribute \(3\pi/2\) of exterior turn and its junction contributes \(\pi-\omega\). The turning theorem for this piecewise smooth Jordan boundary therefore gives
\[
                 a-b=\delta=\omega-\pi/2\in(0,\pi/2).
\]
If needed reflect through the diagonal, which interchanges the two oriented turns and negates both. Since \(a-b>0\), choose the resulting coordinates with \(a>0\). The first arc has radius \(R_a>0\), and at turn parameter \(\phi\in[0,a]\) its position and \(U\)-outward unit normal are
\[
 X=\big(w-R_a(1-\cos\phi),R_a\sin\phi\big),\qquad n=(\cos\phi,\sin\phi).
\]
In particular \(x_T<w\), \(y_T=R_a\sin a>0\), and
\[
                  (X-P)\cdot n=R_a(1-\cos\phi)>0\quad(\phi>0).        \tag{1}
\]
For the second arc, if \(b=0\) it is horizontal at height \(v\). Its \(U\)-outward normal is \(+e_y\), so \((X-P)\cdot n=v>0\). Otherwise let \(R_b\) be the **signed** radius (the reciprocal of its signed curvature); it has the sign of \(b\). With \(\phi\) between zero and \(b\),
\[
 X=\big(R_b\sin\phi,v+R_b(1-\cos\phi)\big),\qquad n=(-\sin\phi,\cos\phi).
\]
This normal is the left-hand normal along \(Q_0\)-to-\(T\), because the counterclockwise \(U\) boundary traverses that arc in the opposite direction. Consequently
\[
 \begin{split}
  D(\phi):=(X-P)\cdot n&=w\sin\phi+(v+R_b)\cos\phi-R_b,\\
  D(0)&=v>0,\qquad
  D(b)=R_a(\sin b+\sin\delta)>0.                                    \tag{2}
 \end{split}
\]
The last identity uses \(X_T-P=(-R_a(1-\cos a),R_a\sin a)\) and \(a-b=\delta\). For \(b<0\) we have \(b>-\delta>-\pi/2\), so the stated endpoint is indeed positive.

To check the interior of the second arc as well, consider the two signs separately.
* For \(b>0\), \(D+R_b\) is a sine-cosine function with endpoint values greater than \(R_b>0\). Its interpolation on \([0,b]\) uses coefficients \(\sin(b-\phi)/\sin b,\sin\phi/\sin b\). These are nonnegative and their sum is at least one: the numerator sum is \(2\sin(b/2)\cos(\phi-b/2)\ge\sin b\). Here \(0<b<\pi\). Thus \(D>0\).
* For \(b<0\), put \(q=-b\in(0,\pi/2)\), \(\rho=-R_b>0\), and \(z=-\phi\in[0,q]\). Then \(D(-z)=-w\sin z+(v-\rho)\cos z+\rho\). Its derivative in \(z\) is strictly negative if \(v\ge\rho\). Otherwise \(y_T=v-\rho(1-\cos q)>0\) gives \(\rho-v<\rho\cos q\), and \(w=x_T+R_a(1-\cos a)>\rho\sin q\). As \(\tan z\le\tan q\), one gets \((\rho-v)\tan z<w\), again giving a negative derivative. Hence \(D(-z)\ge D(b)>0\).

All of the crosscut except \(P\) has \(x<w\). For the second arc with \(|b|\le\pi/2\), its \(x\)-coordinate increases from 0 to \(x_T<w\) along its orientation. The only other possible case is \(b>\pi/2\). Then \(R_a\sin a=y_T=v+R_b(1-\cos b)>R_b\), so \(R_a>R_b\), and \(a=b+\delta>\pi/2\) gives \(w=x_T+R_a(1-\cos a)>R_b\); the second arc has \(x\le R_b\). Formula (1)'s position gives \(x<w\) on the first arc away from \(P\). The bounded domain is therefore contained in the tangent quadrant \(\{x<w,\ y>0\}\) based at \(P\), and \(P\) is the only point of \(\overline U\) on the line \(x=w\). Indeed the claimed bounds hold on the boundary, and a nonconstant linear coordinate cannot attain its maximum at an interior point.

The counterclockwise boundary path from \(P\) through \(T,Q_0\) to \(O\) has strictly increasing polar angle about \(P\). More precisely, keep the continuous argument in \([\pi/2,\pi]\). On each smooth piece, with unit counterclockwise tangent \(S\), its derivative in arclength is
\[
 \frac{\det(X-P,S)}{|X-P|^2}
       =\frac{(X-P)\cdot n}{|X-P|^2};
\]
it is positive by (1), (2), and the value \(w>0\) along the left wall. The argument is continuous at the junction and the left tip, begins with limit \(\pi/2\) at \(P\), and ends at \(\pi\) at \(O\). Thus each inward direction strictly between the two axes of this **tangent** quadrant meets that boundary path exactly once, and misses the remaining bottom segment. Along every such direction sufficiently small positive radii are in \(U\), by the perpendicular smooth tip at \(P\); the Jordan boundary and the unique intersection then show that the ray's part in \(U\) is an interval starting at zero. This proves the precise radial star-shaped property at the boundary point \(P\), not a claim of convexity in the concave-arc case.

In the one-arc case, a line cannot be perpendicular to both adjacent walls. The circle center is at their intersection \(O\). The only branch staying in the open quadrant between its tips is the quarter circle, so \(U\) is a quarter disk. It is convex, and therefore has the same radial interval property at its bottom tip \(P\). It is also in the same tangent quadrant, with \(P\) its only closure point on \(x=w\).

## 2. An exact relative-perimeter comparison

For \(t>0\), let \(\alpha(t)\) be the angular measure of directions in which the radius-\(t\) point about \(P\) is in \(U\). The radial property proves that \(\alpha\) is nonincreasing, with
\[
                            0\le\alpha(t)<\pi/2.
\]
Strictness for every positive \(t\) is important: the vertical radius-\(t\) point on \(x=w\) is not in the compact closure of \(U\) since it is not \(P\), so a nonzero angular interval next to that direction is absent. This does not require continuity of \(\alpha\).

For the cap \(W_t=U\cap B(P,t)\), polar integration and locality of BV perimeter give
\[
             |W_t|=\int_0^t s\,\alpha(s)\,ds,\qquad
             P(W_t;U)=\mathcal H^1(U\cap\partial B(P,t))=t\alpha(t).
\]
The perimeter equality holds for every \(t>0\): inside the open \(U\) the indicator of \(W_t\) is the indicator of the disk, whose BV boundary measure is its arclength. It imposes no transversality between the new circle and an outer interface. The same relative perimeter is charged for \(U\setminus W_t\). For target \(A_*=\min(A,|U|-A)\), choose \(t>0\) with \(|W_t|=A_*\) by continuity of the displayed integral and boundedness of \(U\). This target is positive and below \(|U|\), so \(\alpha(t)>0\) (if zero, monotonicity would make the volume already total). By monotonicity again,
\[
       P(W_t;U)^2=t^2\alpha(t)^2
               <(\pi/2)t^2\alpha(t)\le\pi |W_t|
               =\pi A_*\le\pi A.
\]
Choose \(F=W_t\) if \(A=A_*\), and the complement otherwise. Since \(\pi A=(\pi r/2)^2\), this proves the strict theorem. This is a one-sided competitor bound, not a classification or exact value of the relative isoperimetric profile of \(U\).

To apply this to a partition, use the original disk label on \(F\), the original surrounding label on \(U\setminus F\), and leave all labels outside \(U\) unchanged. Each label has exactly its original total area, even if it occurs elsewhere. The two wall segments cost no interior perimeter. Along the outer crosscut, the original partition already charges its full length. After the change its contribution is at most that same length, including if the reassigned inside label agrees locally with an outside label. This bound can be read directly from the finite circular/wall decomposition or from BV gluing along the piecewise smooth Jordan boundary; the tips, junction and other isolated coincidences have zero arclength. If the new cutting circle overlaps an outer arc, that coincident part was not counted in \(P(F;U)\) and still contributes at most once in the actual competing partition. All strict savings are internal to \(U\). No stationarity of the competitor or connectedness restriction is imposed. In particular, two innermost nested single-arc quarter circles at the same corner, enclosing just their two geometric chambers up to the outer arc, cannot occur.

## 3. Controls, context, and scope

A radius-one outer quarter disk gives the direct check \(P(W_t;U)=t\arccos(t/2)\) for \(0<t\le1\) at \(P=(1,0)\); its volume is the integral of that arclength. At \(t=1\) this cap already has area at least \(\pi/6>\pi/8\), enough to treat the smaller original mass. The two-arc diagnostics use \(\delta=\pi/6\) and include zero, negative, positive, and \(b>\pi/2\) second-arc turns, with exact symbolic checks of both radial-dot endpoints. A straight-sided right-angle tip can instead keep angular measure exactly \(\pi/2\) on a range of radii; the proof does not assert strictness for an outer rectangle by disregarding its missing strictly angled/curved hypothesis.

The flat-walled double-bubble problem studied by [Hruska, Leykekhman, Pinzon and Shay][double] includes related one-corner configurations, but charges the enclosing bubble boundary in a different optimization problem. The argument here is the explicit local two-label replacement inside an already-bounded chamber union, allowing its outer interfaces to retain at most their previous cost. No novelty-priority claim is made. For application to actual global minima use regular rectangle geometry as in [2673][regular]; where a single-corner module comes from the ten-square component structure, [2700, §1][topology] gives the exterior-crosscut context, not an automatic one- or two-arc assertion. The present geometric theorem is standalone and uses no broader quarter-fence or classification certificate.

Verification command: `sha256sum -c SHA256SUMS` then `python3 -IB verify.py | diff -u replay.txt -`. The four controls are exact symbolic diagnostics, not substitutes for the analytic proof.

[double]: https://scholarexchange.furman.edu/fuejum/vol4/iss1/3/
[regular]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[topology]: https://github.com/blakestone-x/math/blob/0e4a3162fbc2af3c3b7fed1a4d61d0e0493f065b/Square-Partitions/ten-square-pressure-corner-topology-2700/theorem.md
