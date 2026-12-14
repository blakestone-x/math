# Exactly when three prescribed-area labels become strips in a rectangle (3046)

## Abstract

For every three positive area fractions in a free-wall rectangle, we determine the first aspect at which the two full-height strip cuts minimize total internal length. The ratio of the second-smallest fraction to the smallest selects the competing geometry. Below a universal crossover the competitor is a Y meeting three sides. Above it the competitor is a Y with a one-wall cap. At the crossover **both** Y types and the strips minimize. The proof permits disconnected labels and gives a strictly monotone scalar prescription for the three-side branch. It identifies all minimizers over a terminal range of aspects, not the entire unequal-area profile down to the square.

## 1. Statement and scope

Fix \(0<p\le q\le r,\ p+q+r=1\). For \(W\ge1\) partition \((0,W)\times(0,1)\) into three labeled sets of areas
\[
                     m=Wp,\qquad n=Wq,\qquad l=Wr.
\]
Minimize \(L=\frac12\sum_i P(E_i;Q)\) among labeled finite-perimeter partitions, allowing fragmentation and identifying labels' sets up to null sets. Internal interfaces count once and walls cost nothing. Write \(J(W)\) for the minimum. The strip onset \(W_*\) is the first \(W\) with \(J(W)=2\). By [2940], \(W_*>1\) exists, the minimum is below two before it, and above it only the three vertical strips minimize. These statements also follow for the threshold constructed here by horizontally compressing a competing nonstrip drawing, as explained below.

Set
\[
 g=\frac{\pi}{6}+\frac{\sqrt3}{4},\quad T_0=2-g,\quad
 K=\sqrt{\frac{4\pi}{3}-\sqrt3},\quad m_0=K^{-2},\quad
 W_b=\max\left\{\frac{m_0}{p},\frac{T_0}{p+q}\right\}.
\]
Here \(1.0433<T_0<1.0434,\ .407<m_0<.4071\). For physical short side \(h\), these are dimensionless formulas: divide the physical width by \(h\), areas by \(h^2\) and lengths by \(h\). In particular \(m_0\) is a normalized **area**, not an area fraction.

Use the following three geometries, including their rectangle reflections and any label assignments consistent with the areas:

* **Strips:** three vertical strips in any order with the prescribed widths.
* **Cap Y:** a vertical stem from the bottom to a single junction at depth \(\sqrt3 m_0\) below the top. Two arcs of radius \(2m_0\) go from there to the top, each turning through \(\pi/3\) in magnitude and ending perpendicular to the wall. Their top abscissae differ from the stem abscissa by \(\pm m_0\). This cap has area \(m_0\). When \(m=m_0\), take the stem abscissa \(n+m_0/2\) to put area \(n\) on its left.
* **Three-side Y:** a junction with one stem meeting the left wall and arms meeting the bottom and top. The lower and upper left areas are the two smallest areas; the largest goes on the right. In the normalization below, the larger left area lies below. Write \(\Lambda(a,b)\) for the length with left areas \(a\le b\), defined uniquely on
  \[
        a\ge .4,\quad a\le b,\quad T_0\le a+b\le1.13             \tag{1}
  \]
  by the inverse in §6 of the explicit mass formulas (7). This is an actual drawing for the input pairs at which we use it.

**Theorem.** Define \(\chi\) by the unique solution
\[
 \Lambda(m_0,\chi m_0)=2,\qquad T_0<(1+\chi)m_0<1.13.
\]
It satisfies
\[
                       1.580196077<\chi<1.580196078.              \tag{2}
\]
The strip onset and the complete list of nonstrip minimizers **at onset** are as follows; strips also minimize there.

1. If \(q/p<\chi\), then \(W_*\) is the unique root of
   \[
              \Lambda(Wp,Wq)=2,\qquad W_b\le W\le 1.13/(p+q).
   \]
   Only the three-side Y joins the strips. For \(p=q\) this recovers \(W_*=T_0/(2p)\).
2. If \(q/p>\chi\), then \(W_*=m_0/p\). Only the cap Y joins the strips.
3. If \(q/p=\chi\), then \(W_*=m_0/p\) and both Y types join the strips.

In particular, when \(p<q\),
\[
                  \frac{T_0}{p+q}<W_*<\frac{T_0}{2p}.            \tag{3}
\]
Neither strict sign in (3) is asserted when \(p=q\).

More generally the following gives the **whole minimum and equality list on \(W\ge W_b\)**. If \(m+n\le1.13\), take \(J(W)=\min\{2,\Lambda(m,n)\}\); if \(m+n>1.13\), take \(J(W)=2\). Include the strips exactly when \(J(W)=2\), the cap Y exactly when \(J(W)=2\) and \(m=m_0\), and the three-side Y exactly when \(m+n\le1.13\) and \(\Lambda(m,n)=J(W)\).

### Relation to earlier results

[1593, Statement][1593] already gives the full equal-thirds result and a prescribed-area comparison for minimum area at least \(1/\pi\), including its equality cases. Together with onset coexistence from [2940], it yields the \(p=q\) onset and the strict upper side of (3) when \(p<q\); [2951] gives a separate equal-thirds proof. Those are not claimed as new conclusions. Here the additional question is the location and competitor selection of the transition when the two smallest areas differ, including a second sort of Y and a crossover. The two-tip cap constant is also not new: [1593, §1][1593] gives a one-wall lens estimate for bounded faces, while [3039, §§1–5][3039] treats the signed wall-path problem with fixed peak, exact length, equality and path stability, including its peak-credit special case (6). We calculate the cap geometry directly. See §9 for related literature.

## 2. A weighted pressure bound

Fix \(W\ge W_b\) and a true minimizer. Throughout,
\[
 m\ge m_0,\qquad n,l\ge T_0/2,\qquad
                W\ge W_{\min}:=3T_0/2>1.565,\qquad L\le2.        \tag{4}
\]
The width bound follows from \(m+n\ge T_0\) and \(l\ge n\). Use [2673] for the finite regular network, distinct labels on the three sectors at each \(120^\circ\) triple, open-side perpendicular wall tips, and pressures shared by all chambers of the same label. By [2693] every component of the internal graph meets at least two different walls.

Write \(a_i\) for the three actual label areas and \(\lambda_i\) for the whole-label relative perimeters. Each \(\lambda_i\ge1\). In fact if \(\lambda_i<1\), decompose the oriented interior boundary of that label into closed curves and wall-to-wall paths. At each interior vertex the oriented edges pair, and wall portions are kept separately. No path of that total length can span opposing walls. Replace each remaining path by the direct segment on the same wall or the two wall segments through the common corner, and discard closed curves. The resulting integer chain on the boundary has zero boundary, hence equals \(j\) complete wall traversals for an integer \(j\). Each change of signed area is at most the squared piece length divided by \(\pi\): close by reflection across one wall or both adjacent walls, as in [2987, §1][2987]. Explicitly the signed area is multiplied by two or four in the closed reflected curve of two or four copies, so the closed-curve bound \(s^2/(4\pi)\) at length \(s\) suffices. That bound follows by applying periodic Wirtinger and Cauchy to the arclength Green integral after subtracting the mean. Thus
\[
                 |a_i-jW|\le\lambda_i^2/\pi<1/\pi,
\]
impossible since both \(a_i\) and \(W-a_i\) are at least \(m_0>1/\pi\).

Let \(N\) be the number of interior triples, \(P_i\) the label pressures and \(Q_i=P_i-\sum_j a_jP_j/W\). Apply [2671, (1)][2671] to the geometric chambers and group by label:
\[
 \frac{XY}{W}=\sum_i a_iQ_i^2-\frac12\sum_i\lambda_i Q_i+
                           N\frac{\sqrt3}{4},\qquad X+Y=L .
\]
Here \(X,Y\) are the sums of the integrals of the squared normal components. Replace \(\lambda_i\) in the linear term by \(\lambda_i-2La_i/W\), using \(\sum_i a_iQ_i=0\). Completing squares deducts at most \((\sum_i\lambda_i^2/a_i-4L^2/W)/16\) since \(\sum_i\lambda_i=2L\). With \(XY\le L^2/4\),
\[
    4\sqrt3\,N\le\sum_i\frac{\lambda_i^2}{a_i}
                   \le\frac4{m_0}+\frac4{T_0}<8\sqrt3.            \tag{5}
\]
For the second inequality, \(\lambda_i\ge1,\ \sum_i\lambda_i\le4\); the convex maximum puts one unit of excess on a smallest-area label, leaving the other two at one. Thus \(N\le1\), also for unequal areas.

## 3. Components and the mass outside corner disks

An unbranched component is a perpendicular straight span or a corner quarter-circle: the center of an orthogonal circular arc must lie on both wall lines. Parallel lines force a straight span; for adjacent walls only the interior quadrant occurs. A one-triple component is a Y: a loop back to its own vertex would leave at most one wall tip, contrary to [2693]. Any Y either spans two opposite walls or touches only a pair of adjacent sides.

For clarity we detail the corner charges for unequal labels, using the same proper-crosscut observations as [2978, §§1–2][2978]. At each corner take the disks cut off by its quarters and, in the adjacent-only Y case, the disk cut off by the Y path between its farthest tip on each of the two walls. The third arm of that Y is on the corner side by wall order. It separates a corner chamber from a one-wall chamber. At a common corner the disks nest by the order of the endpoints; at distinct corners their interiors are disjoint, since their two wall routes cannot contain one another or cover the entire boundary and partial overlap would alternate endpoints of disjoint crosscuts. A spanning component cannot enter a disk: it cannot be contained there with opposite-wall tips and cannot cross the limiting path. Removing any maximal disk leaves its exterior host chamber connected by crosscut separation. Nested quarters inside an adjacent-only Y must lie in its corner chamber, not the chamber meeting only one wall.

Let \(C\) denote the area of the union of maximal corner disks and \(P\) the total length of all corner components, including the adjacent-only Y if present and any descendants. For each maximal disk reflect twice across its two walls and use planar isoperimetry on the filled disk. Its outer path costs at least the square root of \(\pi\) times its area, i.e. \(\sqrt{\pi\,\mathrm{area}}\). Summing gives \(P\ge\sqrt{\pi C}\). We also have
\[
  P\ \ge\ \frac{1+1/\sqrt2}{2}\sqrt\pi\sum_j\sqrt{u_j},          \tag{6}
\]
where the \(u_j\) are the actual geometric chamber areas in the union. For a quarter enclosing another disk, charge its arc to the single shell in between: its length is at least \(\sqrt\pi\) times the square root of that shell area. The same applies to a quarter with no descendant. For the adjacent Y let \(u,v\) be its two actual chamber areas, corner and one-wall respectively, excluding any inner disks. Fill the inner disks into the corner region. The relative perimeters of the two filled regions and the entire Y disk sum to twice the Y length. Double reflection of the corner region and the full disk and single reflection of the one-wall region give a total of at least
\(\sqrt\pi(\sqrt u+\sqrt{2v}+\sqrt{u+v})\).
Use \(\sqrt{u+v}\ge(\sqrt u+\sqrt v)/\sqrt2\) to obtain (6). Every nested piece is charged once.

If no Y spans, let \(s\) be the number of straight spans. For \(s\ge2\) the length budget forces just two vertical cuts and no other component, hence strips. For \(s=1\), at most two labels occur outside the disks, so \(C\ge m_0\) and \(L\ge1+\sqrt{\pi m_0}>2\). For \(s=0\), only one outside chamber remains. At least two labels are wholly captured; group the square roots in (6) by these two labels, using subadditivity of the square root. Then
\[
       L\ge\frac{1+1/\sqrt2}{2}\sqrt\pi
                      (\sqrt{m_0}+\sqrt{T_0/2})>2.
\]

If a Y spans, its length exceeds one because of its crosscut and positive third arm. There is no separate span. Henceforth \(C,P\) concern only quarters and \(P<1,\ C\le P^2/\pi<1/\pi<m_0\). The Y alone cuts out three Jordan chambers by two successive crosscuts. As no label can fit in the disks, these exterior chambers carry the three labels distinctly. Filling all the disks with their host chamber labels changes the area of **any subset** of the three labels by at most \(C\): the removed mass and the reassigned mass each total \(C\). It does not change the Y arms or their pressures.

## 4. A Y meeting only two opposite walls

Write \(H\) for their distance (\(1\) or \(W\)). Orient so one tip is on the bottom and two on top. For any arm oriented from the junction to its wall, its turn \(\tau\) satisfies \(|\tau|<\pi\): a simple circle arc has \(|\tau|<2\pi\), and the positive normal displacement \(d\) equals the length times \(\sin\tau/\tau\) by integration, with the straight limit. Its curvature is \(\sin\tau/d\).

Let the single stem start at bearing \(-\pi/2+\delta\), with turn \(-\delta\). By cyclic order the two other turns are congruent to \(\pi/3-\delta,-\pi/3-\delta\). Outgoing curvatures sum to zero by the common pressure differences. With \(h\) the depth from the top, this says
\[
     -\sin\delta/h-\sin\delta/(H-h)=0 .
\]
Thus \(\delta=0\), the stem is straight and the actual upper turns are \(\pm\pi/3\). The cap area and Y length are
\[
        a_{\rm cap}=\frac{K^2}{3}h^2,\qquad
        L_Y=H+\frac{K^2}{\sqrt3}h=H+K\sqrt{a_{\rm cap}} .
\]
Indeed the arcs have radius \(2h/\sqrt3\); add their two circular segments to the triangle of base \(2h/\sqrt3\) and depth \(h\), as in [2951, §3][2951]. The cap meets only one wall, so is untouched by corner disks and has area at least \(m_0\). Even the weaker filled-area estimate gives
\[
 L\ge H+K\sqrt{m_0-C}+\sqrt{\pi C}\ge H+K\sqrt{m_0}\ge2
\]
strictly if \(C>0\), since \(\sqrt\pi>K\). Equality requires \(H=1,\ C=0,\ a_{\rm cap}=m_0\), giving exactly the cap Y. It fits for every \(m=m_0\) in (4): \(\sqrt3m_0<1\) and each outside label has area at least \(m_0\), so both upper tips are strictly inside the wall. The left and right portions of the cap each take area \(m_0/2\), proving the placement in §1.

## 5. A Y meeting three different walls

### 5.1. Local coordinates and exact formulas

Call the distance of the two opposite contacted walls \(H\), and divide **both** coordinates by \(H\) after rotating if needed. The contacted walls are now \(y=0,1\) and the stem wall \(x=0\). Let the junction be \((x,y)\) in these scaled coordinates, reflecting so \(y\ge1/2\). Use \(\beta=\pi/6,\ t=2y-1\). Let the stem bearing outward from the triple be \(\pi+\delta\) with turn \(-\delta\), \(|\delta|<\pi\). In cyclic order the top and bottom arm turns are congruent to \(\beta-\delta,-\beta-\delta\). The pressure equation gives
\[
  0=\frac{\sin(\beta-\delta)}{1-y}
      -\frac{\sin(\beta+\delta)}{y}-\frac{\sin\delta}{x},
  \qquad
  \tan\delta=\frac{t}{\sqrt3+2y(1-y)/x}.
\]
The first equation rules out \(\cos\delta=0\). Besides \(0\le\delta<\beta\), the congruence allows \(-\pi<\delta<-5\pi/6\) when \(t>0\). That branch is impossible by the actual wall tips as in [2978, §3][2978]. Indeed the stem wall tip has ordinate \(y-x\tan(\delta/2)<1\), so \(1-y>(2+\sqrt3)x\). The upper arm's minor turn is \(\tau=\beta-\delta-2\pi<-5\pi/6\). Its top tip has abscissa \(x+(1-y)\tan(\tau/2)>0\), so \(x>(2+\sqrt3)(1-y)\), a contradiction. These are the half-angle chord ratios for circular turns ending normally at a wall. For \(t=0\) the only possibility is \(\delta=0\).

Put \(J_0(z)=z/\sin z,\ M(z)=(z-\sin z\cos z)/(2\sin^2z)\), continuously \(J_0(0)=1,\ M(0)=0\). Let \(A,B\) be the scaled filled lower-left and upper-left areas, \(T=A+B,\ \Delta=A-B\). Then
\[
 \begin{aligned}
 A&=xy+y^2M(\beta+\delta)-x^2 M(\delta),\\
 B&=x(1-y)+(1-y)^2M(\beta-\delta)+x^2 M(\delta),\\
 L_Y/H&=xJ_0(\delta)+yJ_0(\beta+\delta)+(1-y)J_0(\beta-\delta).
 \end{aligned}                                                       \tag{7}
\]
For an arm of normal rise \(d\) and turn magnitude \(z\), the length is \(dJ_0(z)\). The excess area of its outward graph beyond the junction abscissa is \(d^2M(z)\) by integration of a circle: the integral is
\(d^2\int_0^1(\sqrt{1-u^2\sin^2z}-\cos z)\,du/\sin z\).
Apply this to the two arms and, with axes interchanged, the stem. The latter lies below the junction height and deducts the excess from the lower left. These are the local formulas of [2978, §3][2978], not a transfer of that paper's aspect-specific conclusion.

On \(0\le z\le\pi/3\), \(M'\) is positive increasing, with \(M'(0)=1/3\). Indeed
\[
 M'(z)=\frac{\sin z-z\cos z}{\sin^3 z},\qquad
 M''(z)=\frac{z(1+2\cos^2 z)-3\sin z\cos z}{\sin^4 z}.
\]
The numerator in the second formula starts at zero and has derivative \(4\sin z(\sin z-z\cos z)>0\) for \(0<z<\pi/2\). We use
\[
 .18<M(\beta)<.182,\quad M(2\beta)<.41,\quad
                 M'(\beta)<.38,\quad M'(2\beta)<.53.               \tag{8}
\]
As \(J_0'=\sin z\,M'\), for \(0\le d\le1\) the function \(dJ_0(z)-d^2 M(z)\) on \([0,\pi/2]\) has minimum \(I(d)=\int_0^d\sqrt{1-u^2}\,du\) at \(z=\arcsin d\); for \(d=0\) it is constant. Define \(G(y)=I(y)+I(1-y)\). Equation (7) and \(J_0(\delta)\ge1\) give
\[
  L_Y/H\ \ge\ T+G(y),\qquad
  G(y)\ge g-(g-\pi/4)t\ge\pi/4,\qquad g-\pi/4<.172 .               \tag{9}
\]
The second bound is the concave chord from \(y=1/2\) to \(1\).

### 5.2. The long orientation is impossible

Suppose \(H=W\). The scaled transverse width is \(1/W\) and \(T\ge(T_0-C)/W^2\). By (9),
\[
         L\ge \frac{\pi W}{4}+\frac{T_0}{W}+P-\frac CW.
\]
For \(W\ge W_{\min}\) the first two terms increase from a value above \(1.895\), and their sum exceeds two at \(1.82\). Since \(P-C/W\ge(1-1/(\pi W_{\min}))P\ge.79P\), we have \(W<1.82,\ P<.134,\ C<.006\). In particular \(W^2 B\ge m_0-C>.4\). Write \(z=1-y\). If \(z\le.11\), then \(Wx<1\) and (7)–(8) give
\[
  W^2 B\le 1.82(.11)+.182\{(1.82\cdot.11)^2+1\}<.4 ,
\]
impossible. Hence \(G(y)\ge G(.11)>.8525\). For this numerical lower bound integrate
\(\sqrt{1-u^2}\ge1-u^2/(1+s)\)
where \(s\) is a lower bound for that square root. Use \(s=.86\) up to .11 for \(I(.11)\); for \(I(.89)\) use \(s=.86,.66,.45\) on the successive subintervals with right endpoints \(.5,.75,.89\). Now
\[
  L\ge .8525 W+T_0/W\ge .8525\,W_{\min}+2/3>2.
\]
The middle inequality again follows by positive derivative on \(W\ge W_{\min}\). This excludes the long orientation.

### 5.3. No pockets and localization in the short orientation

Let \(H=1\), so the scaled areas are actual filled areas. By (9)
\[
 P-C\le2-T_0-\pi/4<.172 .
\]
Since \(C\le P/\pi\), this yields \(P<.26,\ C<.022\), and (7) gives
\(x\ge T-.41\ge T_0-C-.41>.61\).
The stem separates labels with pressure difference \(\sin\delta/x\le .5/.61\) in magnitude, and the lower arm separates one of those labels from the third with difference \(\sin(\beta+\delta)/y\le2\). Thus all pressure differences are strictly less than three. Every quarter would cost \(\pi/(2|\kappa|)>\pi/6>.26\) with its own curvature \(\kappa\), impossible. There are no pockets.

Consequently \(T\ge T_0,\ A,B\ge m_0\). By (7)–(9)
\[
       .63<x\le T\le2-\pi/4<1.215 .
\]
Using \(0\le\delta\le t/\sqrt3\), monotonicity and (8),
\[
 \begin{split}
 \Delta&\ge xt+tM(\beta)-2x^2 M(\delta)\\
       &\ge (x-.44x^2+.18)t\ge .635t .                            \tag{10}
 \end{split}
\]
Indeed \(y^2-(1-y)^2=t\), \(M(\delta)\le .38\delta\), and the quadratic is concave with both endpoint values above .635. Thus the larger left area is \(A\), with equality exactly at the symmetric point. We have
\[
     2\ge L\ge T+g-.172t\ge 2m_0+g+(.635-.172)t .
\]
It follows that \(t<1/2,\ y<.75\) and
\[
                       T\le T_0+.172t<1.13 .                       \tag{11}
\]
This completes localization for every possible nonstrip minimizer other than the cap Y.

## 6. Inverting the two stem areas

For prescribed smaller and larger areas \(a,b\) in (1), solve (7) for
\[
          T=a+b,\qquad \Delta=b-a,\qquad
          \frac12\le y\le\frac34,\quad x>0,\quad H=1,
\]
using \(\delta=\arctan(t/(\sqrt3+2y(1-y)/x))\) with \(t=2y-1\). In this section \(A,B,T,\Delta\) also denote the functions of \(x,y\) in (7). We prove existence, uniqueness on this window and validity of the drawing at any width \(W\ge W_{\min}\).

First fix \(y\). Then \(T_x\ge1\), since \(\delta_x\ge0\) and
\(y^2M'(\beta+\delta)-(1-y)^2M'(\beta-\delta)\ge0\).
As \(x\downarrow0\), the limiting sum is at most \(.625M(\beta)<T_0\), and as \(x\to\infty\) it tends to infinity. Hence the unique \(x\) depends smoothly on \(T,y\), and
\[
                    .78<T_0-.625(.41)\le x\le T\le1.13.
\]
Here \(y^2+(1-y)^2\le.625\).

The fixed-\(T\) derivative of \(\Delta\) is strictly positive. To spell out the estimates, differentiation of the arctangent gives
\[
   0\le\delta_x\le .25/(3x^2)<.14,\qquad
   0<\delta_y\le 2/\sqrt3+2t^2/(3x)<1.37 .
\]
For the first bound use \(2t y(1-y)\le.25\). Denote \(M(\beta\pm\delta)\) by \(M_\pm\), and likewise for \(M'\). The partial derivatives at fixed other coordinate satisfy
\[
 \begin{aligned}
 0\le T_y
   &=2yM_+-2(1-y)M_-+
                    (y^2M'_+-(1-y)^2M'_-)\delta_y\\
   &\le1.5(.41)+.75^2(.53)(1.37)<1.03,\\
 \Delta_x
   &=t+(y^2M'_++(1-y)^2M'_-)\delta_x
                   -4xM(\delta)-2x^2M'(\delta)\delta_x\\
   &\le .5+.625(.53)(.14)<.55,\\
 \Delta_y
   &\ge 2x-2x^2 M'(\delta)\delta_y
           \ge2x(1-.38(1.37)x)>.9 .
 \end{aligned}
\]
For \(\Delta_y\) the omitted terms \(2yM_++2(1-y)M_-\) and \((y^2M'_++(1-y)^2M'_-)\delta_y\) are nonnegative. Check the last concave quadratic at \(.78,1.13\). Thus
\[
              \left.\frac{d\Delta}{dy}\right|_T
               =\Delta_y-\Delta_xT_y/T_x>.9-.55(1.03)>0 .       \tag{12}
\]
At \(y=1/2\) the difference is zero. At \(y=.75\), (10)'s quadratic exceeds .69 on the narrower \(x\)-interval, so \(\Delta\ge .69/2>1.13-2(.4)\). This covers the entire requested range of \(b-a\). The inverse is smooth up to the indicated endpoints by the nonzero Jacobian, taking one-sided restrictions as needed.

The stem ends at ordinate \(y-x\tan(\delta/2)\), strictly between zero and one since \(1.13\tan(\pi/12)<.5\). The top and bottom arms extend to the right by \((1-y)\tan((\beta-\delta)/2)\) and \(y\tan((\beta+\delta)/2)\). Their rightmost coordinate is bounded by
\(1.13+.75/\sqrt3<W_{\min}\).
The two arms are graphs over the disjoint height intervals on their respective sides of the junction and have abscissa greater than \(x\) except at it; the stem has abscissa smaller than \(x\) in its interior. Thus the three circular or straight arcs are embedded and perpendicular to their walls, with the required \(120^\circ\) angles and the exact areas. For fixed \(W\ge W_{\min}\) the remaining label has area \(W-a-b>0\). Define \(\Lambda(a,b)\) to be their length from (7).

## 7. Strict monotonicity and selection of the pair

Put
\[
         P_A=\frac{\sin(\beta+\delta)}y,\qquad
         P_B=\frac{\sin(\beta-\delta)}{1-y}.
\]
Both are positive and \(P_B-P_A=\sin\delta/x\) by the pressure equation. On the chart
\[
                d\Lambda=P_A\,dA+P_B\,dB=P_A\,db+P_B\,da .       \tag{13}
\]
One direct verification is to differentiate (7) treating \(x,y,\delta\) as formal variables and compare coefficients at a point satisfying the pressure equation. Use
\(J_0'=\sin z\,M'(z)\) and \(2\sin z\,M(z)=J_0(z)-\cos z\).
The \(dx\) coefficient on the right is \(\cos\delta+2\sin\delta\,M(\delta)=J_0(\delta)\); the \(dy\) coefficient is
\[
   -\sin\delta+2\sin(\beta+\delta)M_+
                 -2\sin(\beta-\delta)M_-
       =J_0(\beta+\delta)-J_0(\beta-\delta).
\]
The \(d\delta\) coefficient is \(xJ_0'(\delta)+yJ_0'(\beta+\delta)-(1-y)J_0'(\beta-\delta)\). These are exactly the length derivatives, also in the continuous limit at \(\delta=0\).

Hence \(\Lambda\) strictly increases under any nontrivial coordinatewise increase between sorted pairs in (1), by the connecting segment in this convex domain. A three-side Y minimizer must use the two smallest areas: if it used a different sorted pair of values, the pair \(m,n\) is coordinatewise smaller or equal, strictly so in at least one coordinate, and is itself in (1) by (4) and (11). Its embedded comparison would be shorter. At fixed \(T\), (13) gives \(d\Lambda/d\Delta=(P_A-P_B)/2<0\) for \(\Delta>0\). At the symmetric point the value is \(T+g\) by equality in (9). In particular
\[
 \begin{array}{ll}
  T=T_0:&\Lambda\le2,\quad\text{strict for }a<b;\\
  T=1.13:&\Lambda\ge1.13+g-.172/2>2.
 \end{array}                                                       \tag{14}
\]
For the second use only the constructed window \(y\le.75\). Now §2 through §5 exhaust all actual minimizers; the strips, cap at \(m_0\), and the chart Y whenever called for are genuine competitors. This proves the claimed minimum and full equality list on \(W\ge W_b\).

## 8. Determining the first strip aspect

For the fixed smaller argument \(m_0\), let \(b\) increase from \(T_0-m_0\) to \(1.13-m_0\). It starts strictly above \(m_0\), so (14) gives a value strictly below two at the lower end and above two at the upper end. By (13) there is exactly one tie \(b=\chi m_0\). In particular \(\chi>T_0/m_0-1>1\).

If \(q/p\ge\chi\), then \(W_b=m_0/p\) and the stem-pair total there is at least \((1+\chi)m_0>T_0\). If this total exceeds \(1.13\), the only possibilities at the budget are strips and the cap. Otherwise the chart value is at least two by (13), with equality exactly at \(q/p=\chi\). Thus \(J(W_b)=2\) with the cap Y always tying and the three-side Y tying only at the crossover.

If \(q/p<\chi\), then \(W_b(p+q)\le (1+\chi)m_0<1.13\). At \(W_b=T_0/(p+q)\), (14) gives \(\Lambda(m,n)\le2\), strictly if \(p<q\). At \(W_b=m_0/p\) use \(n<\chi m_0\) and (13) to obtain strict inequality. These arguments agree if the two baselines coincide. At \(W=1.13/(p+q)\), (14) puts the chart strictly above two. As both arguments increase along the ray, (13) proves a unique root, with \(m>m_0\) there: if \(p=q\) then \(m=T_0/2>m_0\), and otherwise a tie at \(m=m_0\) was excluded. The corresponding Y and the strips are therefore the exact minimizing list at this root.

In each case the proposed onset has a nonstrip drawing of length two and no shorter partition. Compressing it horizontally to **any** smaller aspect \(W\ge1\) preserves the prescribed fractions and strictly shortens its curved arcs. For any larger aspect, horizontal compression of a minimizer back to the proposed onset instead gives
\[
                        2\le L_{\rm compressed}\le J(W)\le2.
\]
Equality under strict horizontal compression requires vertical tangent almost everywhere on every internal arc. The regular representative then has only vertical straight spans and no triples, hence exactly the strips. This establishes the first aspect of strip optimality without presuming a minimizer stays stationary at a different aspect.

For the strict lower inequality in (3) use \((1+\chi)m_0>T_0\) in the cap regime and strictness at the lower baseline in the other regime. The upper inequality follows in the cap regime from \(m_0<T_0/2\). At a three-side tie with \(p<q\), if \(m\ge T_0/2\) the pair \(m,m\) is also in (1), and (13) would give
\(2=\Lambda(m,n)>\Lambda(m,m)=2m+g\ge2\).
This proves (3). On the balanced ray \(p=q\), the symmetric equation immediately gives \(W_*=T_0/(2p)\).

### A rational bracket for the crossover

For \(s_-=1.580196077,\ s_+=1.580196078\) the pairs \((m_0,s_\pm m_0)\) are in (1). The following rational junction coordinates give inequalities by (7), with \(H=1\). Both resulting sorted pairs \(B,A\) lie in (1); the extension of the chart down to .4 was deliberate.
\[
\begin{array}{cc|ccc}
 x & y & B & A & L_Y\\ \hline
 .943189728419 & .624493751176 & >m_0 & >s_-m_0 & <2\\
 .943189728539 & .624493751296 & <m_0 & <s_+m_0 & >2
\end{array}
\]
The first row and (13) imply \(\Lambda(m_0,s_-m_0)<2\), and the second implies \(\Lambda(m_0,s_+m_0)>2\). This proves (2), not by assuming an approximate root, but by enclosing two explicit comparisons on a proved monotone inverse.

## 9. Verification, dependencies and related work

Run `python3 -IB verify.py | diff -u replay.txt -`. The standard-library arithmetic companion uses closed rational intervals, integer square roots rounded outward and alternating arctangent bounds. It checks all numerical gates above and the final two comparisons. For those points \(w=\tan\delta\) lies in \((0,1/5)\); use \(\delta=\arctan w,\ \cos\delta=1/\sqrt{1+w^2},\ \sin\delta=w\cos\delta\), then the exact angle addition formulas. For \(\pi\) use Machin's identity. The checker does **not** certify regularity, case completeness or the inverse-function arguments; they are mathematical inputs and proofs as indicated.

Primary repository sources are linked below with exact bytes and role recorded in [sources.tsv](sources.tsv). The key global inputs are [2673], [2693] and [2671]. The width-specific conclusions of other packets are not applied at changed widths. In particular this proof does not assume any known four-label onset. The comparison with [1593] distinguishes the already sharp prescribed-area slices from the question of general unequal-area **strip onset**; the present result does not evaluate the whole unrestricted function \(J(W)\) when \(1\le W<W_b\).

Related sources checked 2026-12-14:

* [Corneli, Holt, Lee, Leger, Schoenfeld and Steinhurst, Corollary 6.5 and Remark 6.6][corneli] concern the flat infinite strip and rectangular cylinders. Those boundary identifications or infinite ends differ from four free walls of a finite rectangle.
* [Cañete and Ritoré][disk] classify three prescribed areas in the disk. [Cox and Flikkema][cox] report confined equal-area candidates, including square examples.
* [Alama, Bronsard and Vriend][lens] treat a planar lens with one finite and two infinite chambers. [Bonacini, Cristoferi and Topaloglu][stability] study its stability. The half-lens geometry of the cap Y and the constant in its cost are not claimed as discoveries here.

These comparisons are not an exhaustive priority search. No historical priority or external peer review is claimed.

[corneli]: https://arxiv.org/pdf/math/0308262
[disk]: https://arxiv.org/abs/math/0307207
[cox]: https://www.combinatorics.org/ojs/index.php/eljc/article/view/v17i1r45
[lens]: https://arxiv.org/abs/2307.12200
[stability]: https://arxiv.org/abs/2407.21677
[1593]: https://github.com/blakestone-x/math/blob/bca7e4b14fc549875d0556cb441a7fa4f10111eb/Square-Partitions/three-equal-areas-all-rectangles-1593/theorem.md
[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[2940]: https://github.com/blakestone-x/math/blob/d076a9ea92d367d9c4101561c5ba7a5e1ee56ede/Square-Partitions/rectangle-metric-concavity-strip-transition-2940/theorem.md
[2951]: https://github.com/blakestone-x/math/blob/024cfa1acadee45f91ca33ffe8a15572b8a87b2e/Square-Partitions/three-equal-rectangle-global-minimum-2951/theorem.md
[2978]: https://github.com/blakestone-x/math/blob/fb991416a6e46c95f2140d4962540b443049130e/Square-Partitions/four-label-W0-no-one-junction-2978/theorem.md
[2987]: https://github.com/blakestone-x/math/blob/4be50115e29243c96a197915163d1ac985cadb45/Square-Partitions/four-label-short-wall-two-junction-2987/theorem.md
[3039]: https://github.com/blakestone-x/math/blob/bbefb8136a81efcd18694a031fdcfb52097212cb/equal-area-square-partitions/fixed-peak-wall-path-stability-3039/theorem.md
