# A stationary two-arc wall cap has an exact convex deletion penalty (2799)

Let a rectangle have a regular pressure-stationary Euclidean partition. Here the interfaces are embedded, positive-length circular or straight arcs, every interior triple has three distinct labels and \(120^\circ\) sectors, and wall tips are perpendicular contacts in the interiors of sides. On a directed interface, the signed curvature is the pressure on the left minus the pressure on the right. We do not assume global minimality or equal label areas.

Let \(B\) be a geometric chamber of positive area \(A\), whose boundary is a Jordan curve made of one open-side wall interval and exactly two arcs from its tips to a single interior triple \(P\); the closure of the wall interval avoids the rectangle corners. Call its two geometric neighbors \(E_L,E_R\), from left to right along the side. Count internal interfaces once, excluding wall length.

**Theorem.** The third interface of \(P\) extends smoothly backward through \(B\) to the same wall, perpendicularly and at a point strictly between the two tips; the extension has no other contact with the old boundary of \(B\). Removing the two cap arms and adding that extension divides the area \(A\) between \(E_L,E_R\), preserving every other original interface except for smoothing the artificial joint at \(P\). If \(r\) is the area transferred to \(E_R\), then \(0<r<A\), and the perimeter removed is a function \(S_A(r)\) given below. This local profile is strictly convex on the entire range \(0<r<A\). Its unique minimum is at \(r=A/2\), with value
\[
 \boxed{
 \min S_A=\sqrt A\,
 \frac{4\pi/(3\sqrt3)-1}{\sqrt{4\pi/9-\sqrt3/3}} .}
 \tag{1}
\]
At \(A=1/10\) the exact value lies strictly between \(0.495655061228\) and \(0.495655061229\). Equality in (1) means the original local cap is symmetric about the perpendicular through \(P\). The minimum is sharp for the local geometric family in a half-plane. This is an area-*changing* comparison, not an equal-area competitor or an assertion that this family fits every fixed rectangle.

## 1. The third support and embedded extension

Take coordinates with the cap's wall on \(y=0\), the partition locally above it, and \(P=(X,h)\) with \(h>0\). Orient the right and left arms from their wall tips toward \(P\); write their turns \(a,b\) and lengths \(u,v\), respectively. Set \(d=\pi/3\). With
\[
 s(t)=\sin(t)/t,\qquad k(t)=(1-\cos t)/t,
 \qquad s(0)=1,\quad k(0)=0,
\]
their displacements are \((-u k(a),u s(a))\) and \((-v k(b),v s(b))\). An open embedded circular arm from the wall to an interior point cannot run through a full turn. Positivity of its normal displacement \(h\) therefore forces \(|a|,|b|<\pi\), including straight arms by continuity. On the CCW cap boundary the right arm is forward and the left is backward; the two wall tips and the triple turn by \(\pi/2,\pi/2,\pi/3\), respectively. The turning theorem gives the real, not merely modular, relation \(a-b=2d\).

Put \(c=(a+b)/2\), so \(a=c+d\), \(b=c-d\), and \(-2\pi/3<c<2\pi/3\). The two incoming arm tangents at \(P\) are \(T_a=(-\sin a,\cos a)\) and \(T_b=(-\sin b,\cos b)\). Stationarity makes the third outgoing tangent their sum \(T_c=(-\sin c,\cos c)\). The labels left/right along that outgoing arc are \(E_L,E_R\); equivalently, the cap is to the left of the incoming right arm and to the right of the incoming left arm. Thus its curvature is
\[
 \kappa_c=p_L-p_R=(p_L-p_B)+(p_B-p_R)
     = b/v+a/u=(\sin b+\sin a)/h=\sin c/h.                \tag{2}
\]
If \(\kappa_c\ne0\), its circle center, using counterclockwise rotation \(J\) by \(\pi/2\), is
\[
      P+JT_c/\kappa_c=(X-h\cot c,0).
\]
If \(\kappa_c=0\), then \(c=0\) and the third support is the perpendicular line through \(P\). This remains true independently of where the original third arc ends.

The explicit continuation from wall to \(P\) has length \(w=h/s(c)\), turn \(c\), inward start tangent \((0,1)\), and wall point \(x_M=X+h\tan(c/2)\). Its final tangent and curvature agree with the outward third edge. The old wall points are \(x_L=X+h\tan(b/2)\) and \(x_R=X+h\tan(a/2)\), so \(x_L<x_M<x_R\). Each arm support is also a circle centered on \(y=0\) or a perpendicular line. The three supports are different because their tangent lines at \(P\) are different. Two distinct circle supports with their centers on the wall, or one such circle and a perpendicular line, meet at most once in the open half-plane by reflection across the wall; distinct perpendicular lines do not meet there. At \(P\) the backward continuation points strictly into the cap's \(120^\circ\) sector. It cannot exit the cap through either old arm, since that would be a second intersection in the open half-plane. It otherwise stays above the wall until its stipulated interior wall point: partial turns between 0 and \(c\) have normal displacement positive throughout the open arc. Therefore the extension is embedded in the cap and splits it by a proper simple crosscut from \(P\) to \(x_M\).

For clarity, the original outgoing arc and its continuation cannot overlap elsewhere: before the edit the outgoing open arc is outside the open chamber \(B\), whereas the new portion is inside \(B\). The new label interfaces therefore give a genuine embedded partition, though one with changed prescribed areas. The bookkeeping is exactly two old arms removed and one continuation added; wall segments are not included in the perimeter. Assign the portions to their incident neighbors across the disappearing arms. If one of these labels also had other geometric chambers, those chambers are unchanged.

## 2. One scalar phase gives the transfer and cost

Define
\[
   C(t)=\frac{t-\sin t\cos t}{\sin^2t},\qquad C(0)=0,\qquad -\pi<t<\pi .
\]
The odd straight-limit expression is analytic on this open interval. For two wall-to-\(P\) arcs with turns \(\theta>\psi\), the sector between them has area
\[
            \frac{h^2}{2}\big(C(\theta)-C(\psi)\big).
\]
Indeed the triangle made by their chords and wall has area \(h^2(\tan(\theta/2)-\tan(\psi/2))/2\); an oriented arc of length \(\ell\) and turn \(t\) contributes the extra signed area \(\ell^2(t-\sin t)/(2t^2)\) relative to its chord, with straight limit zero. Sum that term on the right arc and subtract it on the left, then use
\[
    \tan(t/2)+(t-\sin t)/\sin^2t=C(t)
\]
with its straight limit. No minor-angle hypothesis or choice of a sign by numerical proximity is made.

Thus, writing \(D(c)=C(c+d)-C(c-d)\), the exact quantities are
\[
 \begin{aligned}
 h(c)&=\sqrt{2A/D(c)},\\
 r(c)&=\frac{h(c)^2}{2}\big(C(c+d)-C(c)\big),
   & A-r(c)&=\frac{h(c)^2}{2}\big(C(c)-C(c-d)\big),\\
 S(c)&=h(c)\big(s(c+d)^{-1}+s(c-d)^{-1}-s(c)^{-1}\big).
 \end{aligned}                                                     \tag{3}
\]
Here \(C'(t)>0\) on \((-\pi,\pi)\), as \(C'(t)=2(\sin t-t\cos t)/\sin^3t\) away from zero, with limit \(2/3\). Also \(s\) is positive on this interval, even and strictly decreases with \(|t|\), so the last expression is positive. The phase endpoints are not actual positive embedded caps; at either phase endpoint the height tends to zero, the transfer tends to \(0\) at the lower endpoint and \(A\) at the upper endpoint, and \(S\) tends to \(\sqrt{2\pi A}\): the arm with turn tending to \(\pm\pi\) tends to that length, while the other arm and the continuation shrink to zero. A known pressure oscillation cap \(K>0\), if available, further requires \(h(c)\ge\max(|\sin a|,|\sin b|,|\sin c|)/K\), without changing any formula.

## 3. Strict convexity and equality

Use [Euler's sine product or the cotangent partial fraction][euler] on \(|t|<\pi\). Since \(C(t)=-(t\cot t)'\), local uniform differentiation gives
\[
 C'(t)=2\sum_{m\ge1}\pi m\big((\pi m-t)^{-3}+(\pi m+t)^{-3}\big).
                                                                    \tag{4}
\]
For example \(t\cot t=1-\sum_{m\ge1}[\pi m/(\pi m-t)+\pi m/(\pi m+t)-2]\); the series and the differentiated versions converge uniformly on compact subsets. Each positive reciprocal-cube term in (4) is strictly log-convex. The sum is strictly log-convex by Hölder, keeping the strict inequality in each term before summing.

Set \(I_R(c)=\int_0^d C'(c+t)\,dt\) and \(I_L(c)=\int_{-d}^0 C'(c+t)\,dt\). Then \(r/A=I_R/(I_R+I_L)\). The logarithmic derivative of each integral is the average of \((\log C')'(c+t)\) with its positive \(C'(c+t)\) weights. Strict log-convexity makes the latter strictly increasing in \(t\). Its right-interval average is therefore strictly greater than its left-interval average, implying \(r'(c)>0\). It follows from (3) or the preceding endpoint limits that \(r(c)\) parametrizes the full open interval \((0,A)\) smoothly and that \(r(0)=A/2\).

For the derivative of the saving, vary the three arcs in their smooth fixed-\(A\) model family (there is no need for a corresponding full partition at every phase). Starting endpoint motions are tangent to the wall, and hence contribute zero to arc length derivative. At \(P\), the terminal terms cancel in \(u+v-w\) because \(T_a+T_b=T_c\). Let \(F_a,F_b,F_c\) be the integrals of right-normal velocity over the three wall-to-\(P\) arcs. The Green/first-variation area formulas give \(r'=F_a-F_c\) and \((A-r)'=F_c-F_b\). With signed curvature positive for CCW bending, the interior length variation is plus curvature times right-normal velocity. Therefore, using \(\kappa_a=a/u,\ \kappa_b=b/v\),
\[
 \begin{aligned}
    S'(c)&=\kappa_a F_a+\kappa_b F_b-\kappa_c F_c\\
          &=\kappa_a r'(c)-\kappa_b(A-r(c))'=\kappa_c r'(c).
 \end{aligned}                                                       \tag{5}
\]
In particular the transfer derivative is
\[
             \frac{d S_A}{d r}=\kappa_c
                         =\sin c\,\sqrt{D(c)/(2A)}.
\]

Finally \(D(c)=\int_{-d}^{d}C'(c+t)\,dt\) is even and strictly log-convex by the integral form of Hölder, so its logarithmic derivative increases and \(D\) increases for \(c>0\). The slope \(\kappa_c\) is strictly increasing for \(0\le c\le\pi/2\). For \(\pi/2<c<2\pi/3\), its logarithmic derivative is positive since
\[
 \cot c>-\frac1{\sqrt3},\qquad
 \frac{D'(c)}{D(c)}\ge\frac{D'(\pi/2)}{D(\pi/2)}
  =\frac{8\pi\sqrt3}{8\pi/3+2\sqrt3}>\frac{2}{\sqrt3}.
\]
Oddness gives the increasing slope on the entire interval, proving strict convexity in transfer. The only vanishing slope is at \(c=0\), giving the only minimizing local phase. Substitution of \(a=d\), \(b=-d\), \(h=\sqrt{A/C(d)}\) into (3) gives (1). The reflected arms in this phase meet in a perpendicular straight continuation and realize equality as a local wall cap.

## Reproduction and scope

All geometry and the convexity result are analytic. The independent-of-fitting \(\texttt{verify.py}\) checks only the displayed numerical bracket for \(A=1/10\), by exact rational squares and standard alternating arctangent bounds for \(\pi\). Use \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\), comparing \(\texttt{replay.txt}\). No conjecture, optimality, or complete topology exclusion is asserted. The related [2747][y] applies pressure cancellation to a specified isolated corner pocket; this proof does not assume that result and makes no priority claim for the local wall-cap technique.

[euler]: https://dlmf.nist.gov/4.22#E3
[y]: https://github.com/blakestone-x/math/blob/1101b489adc5ad5cdd09d5439196092a19348749/Square-Partitions/ten-square-connected-quarter-pocket-pruning-2747/theorem.md
