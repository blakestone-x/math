# Three free-wall labels: the full phase diagram above the one-cut mass floor (3053)

## Abstract

Consider three prescribed areas in a rectangle, with walls free and no connectivity restriction. We classify every length minimizer when the smallest area is at least the short side squared divided by \(\pi\). Besides strips there are two competing Y configurations. Their phase boundary and the strip boundary join at a cusp in the plane of the two smaller areas. Along a fixed ray of area fractions the boundary ratio is strictly decreasing. Some rays pass through **three different minimizing geometries**, with two strict drops in the length derivative. This extends the previously classified terminal regime, not the result for arbitrarily small areas.

## 1. Problem and theorem

Scale the short side to one. In \(Q=(0,W)\times(0,1)\), \(W\ge1\), prescribe label areas
\[
               \alpha:=1/\pi\ \le\ m\le n\le l,\qquad m+n+l=W .
\]
Minimize \(L=\frac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions modulo null sets. Count interfaces once and no wall length; disconnected labels are allowed. Write \(J\) for the minimum. Put
\[
 g=\frac{\pi}{6}+\frac{\sqrt3}{4},\quad K=\sqrt{4\pi/3-\sqrt3},\quad
 m_0=K^{-2},\quad m_1=(2-g)/2,\quad U(a)=\min\{1+K\sqrt a,2\}.
\]
Thus \(.318<\alpha<.319,\ .407<m_0<.4071,\ .521<m_1<.522\).
All areas scale with the square of the short side and lengths with its first power.

Use these configurations up to **all rectangle isometries** (including exchanging the axes for the square) and assignments of labels consistent with the prescribed areas:

* **Three-side Y**, length \(\Lambda(m,n)\): one stem to the left wall and arms to the bottom and top. The left chambers have areas \(n\) below and \(m\) above; the right chamber has area \(l\). The unique chart in §§4 and 7 specifies the circular or straight arms, with no symmetry presumption.
* **Cap Y**, length \(1+K\sqrt m\), used only at \(m\le m_0\): a straight vertical stem at abscissa \(n+m/2\) from the bottom to depth \(\sqrt{3m}/K\) below the top. Two arms of radius \(2\sqrt m/K\) go to the top at abscissae \(n+m/2\pm\sqrt m/K\). Each turns through \(\pi/3\) in magnitude. The cap area is \(m\).
* **Strips**, length 2: two full-height cuts in any order of the three prescribed strip widths.

Call the configurations of cost \(U(m)\) in the last two bullets the **baseline**: the cap alone when \(m<m_0\), both at \(m=m_0\), and strips alone when \(m>m_0\).

**Theorem.** There is a continuous function \(b:[\alpha,m_1]\to\mathbb R\), determined by
\[
 \Lambda(m,b(m))=U(m),\qquad
          U(m)-g\le m+b(m)<U(m)-g+.043 .                         \tag{1}
\]
It satisfies \(b(m)>m\) except \(b(m_1)=m_1\). The complete minimizing list and value are:

1. If \(m\le m_1\) and \(n<b(m)\), only the three-side Y minimizes, at cost \(\Lambda(m,n)\).
2. If \(m\le m_1\) and \(n=b(m)\), the three-side Y and the entire baseline minimize, at cost \(U(m)\).
3. In every other case only the baseline minimizes, at cost \(U(m)\).

In particular all three labels in every minimizer have connected regular representatives. The phase curve \(b\) is strictly increasing on \([\alpha,m_0]\) and strictly decreasing on \([m_0,m_1]\), with different one-sided slopes at \(m_0\). The ratio \(R(m)=b(m)/m\) is strictly decreasing, with
\[
\begin{aligned}
 1.956343341&<R(\alpha)<1.956343342,\\
 1.580196077&<R(m_0)<1.580196078,\qquad R(m_1)=1 .
\end{aligned}                                                       \tag{2}
\]
The middle constant is precisely the strip-onset crossover of [3046]. Section 9 describes the consequences for fractions and gives a three-phase example.

**Scope relative to earlier results.** [1593, Statement][1593] gives the sharp lower bound \(\min(2,2m+g)\) in this mass range, the full equality list and a stability result when that list is nonempty. In particular the \(m=n\) and \(m\ge m_1\) cases are known. [3046, §1][3046] determines strip onset for every fraction vector and all minimizing types for \(m\ge m_0,\ m+n\ge 2-g\). Here the new range of the classification relative to these results is the remaining unequal sector, including the switch between the two Y types below strip onset. We use the pressure and geometric formulas of [3046] explicitly; its terminal-range exclusions are **not** assumed at smaller masses. No classification below \(m=1/\pi\) or stability theorem for the additional cases is asserted.

## 2. A comparison at prescribed areas

Write \(S=m+n\le 2W/3\). Then
\[
                     J\le \min\{U(m),S+g\}.                       \tag{3}
\]
For \(U\), strips are always feasible. When \(m\le m_0\), the cap in §1 fits: \(\sqrt{3m}/K\le\sqrt3\,m_0<1\) and
\(\sqrt m/K<3m/2\le n+m/2,\ l+m/2\), since \(\alpha>4m_0/9\). The area and length follow by circular segments, or [3046, §4][3046].

For the other comparison let
\[
 I(v)=\int_0^v\sqrt{1-u^2}\,du,\quad G(v)=I(v)+I(1-v),\quad
 F(v)=I(v)-v\sqrt{1-v^2}.
\]
Here \(G\) is concave with maximum \(g=G(1/2)\). For \(1/4\le v\le1/2\) put \(N_v=F(v)+F(1-v),\ D=S-N_v\). Because \(F'(v)=v^2/\sqrt{1-v^2}\) is increasing,
\[
 .09<2F(1/2)\le N_v\le F(1/4)+F(3/4)<.22 ,
\]
using \(F(v)\le v^3/(3\sqrt{1-v^2})\). In particular \(D>0\). Draw a horizontal stem of length \(D\) at height \(v\) from the left wall; join its right end to the lower and upper walls by graphs
\[
 X=D+\sqrt{1-u^2}-\sqrt{1-d^2},\quad 0\le u\le d,
\]
where \(u\) measures height from the corresponding wall and \(d=v,1-v\) respectively. They fit since \(W-D=l+N_v>1-\sqrt7/4\). The two left areas sum to \(S\), with lower area \(vD+F(v)\). At \(v=1/4\) this is at most \(S/4<m\) **if \(S\le2-g\)**, by convexity of \(F\) and \(F(0)=0\); at \(v=1/2\) it is \(S/2\ge m\). Thus for \(S\le2-g\) some \(v\) gives the prescribed pair, at length
\(D+\arcsin v+\arcsin(1-v)=S+G(v)\le S+g\).
This is only a comparison, not a stationary construction. If \(S>2-g\) the strips already give (3).

## 3. At most one triple and the spanning alternatives

Take an actual minimizer. Use [2673] for existence and regularity as a finite network with open-side perpendicular tips, regular triples of three distinct labels, and pressures common to all chambers of a label. By [2693] each connected component of the internal interfaces meets at least two different sides. Write \(\lambda_i\) for whole-label relative perimeters and \(a_i\) for actual label areas.

Each \(\lambda_i\ge1\). Indeed the trace argument of [3046, §2][3046] only needs \(a_i,W-a_i\ge1/\pi\): for \(\lambda_i<1\) no path spans opposite walls. Replacing each oriented internal boundary path by a wall route on one side or through the intervening corner, and dropping closed paths, leaves an integer number \(j\) of traversals of the rectangle boundary. By reflection and the signed planar isoperimetric inequality the area change is at most the sum of squared path lengths divided by \(\pi\). Thus \(|a_i-jW|\le\lambda_i^2/\pi<1/\pi\), impossible also at the floor.

Let \(N\) be the number of interior junctions. The stationary identity [2671, (1)][2671], grouped by label and completed in squares as in [3046, §2][3046], gives
\[
 4\sqrt3\, N \le \sum_i\lambda_i^2/a_i
      \le \frac{(2L-2)^2}{m}+\frac2n .                            \tag{4}
\]
For the first step the two normal moments \(X,Y\) have product at most \(L^2/4\); completing squares for the mean-zero pressures costs at most \((\sum_i\lambda_i^2/a_i-4L^2/W)/16\). For the second, maximize the convex sum over \(\lambda_i\ge1\), \(\sum_i\lambda_i=2L\), placing the excess at a smallest label. If \(n\ge1/2\), (3) bounds (4) above by \(4K^2+4<8\sqrt3\). On \(\alpha\le m\le n\le1/2\), use the convex upper bound
\[
           4(m+n+g-1)^2/m+2/n .
\]
Convexity follows by the perspective of the square and convexity of \(2/n\). All three vertex values are below 12. Thus \(N\le1\).

We detail the application of [3046, §3][3046]. An unbranched component is a straight span or a corner quarter-circle. A component with one triple is a Y: a loop back to that triple would leave at most one wall tip. A Y spanning no pair of opposite walls uses just two adjacent walls. The corner disks cut off by the quarters and any such adjacent Y nest at a given corner and are disjoint at different corners by the boundary order of disjoint crosscuts. For the adjacent Y take its outer path through the farthest tip on each of those walls. No spanning component can enter these disks. Filling the maximal disks into their hosts leaves the outside chambers connected. If \(P\) is the sum of corner-component lengths and \(C\) the area of the union of the disks, then
\[
 P\ge\sqrt{\pi C},\qquad
 P\ge c\sqrt\pi\sum_j\sqrt{u_j},\qquad c=\tfrac12(1+1/\sqrt2),       \tag{5}
\]
with \(u_j\) all actual geometric chamber areas inside the disks. For the first inequality reflect each maximal disk over both walls. For the second, charge each quarter to its own shell. For the adjacent Y with corner and one-wall chambers of areas \(u,v\), fill any nested disks into the corner chamber and count the three perimeters of the two filled regions and their union. Double or single reflection gives at least \(\sqrt\pi(\sqrt u+\sqrt{2v}+\sqrt{u+v})\) in twice its length, proving the charge.

Suppose no Y spans. At least two spans would force exactly two unit spans by (3), with nothing else, hence strips. With one span the outside has at most two labels, giving \(L\ge1+\sqrt{\pi m}>U(m)\) since \(K<\sqrt\pi\). With no spans only one outside chamber remains, so by (5) grouping the other labels,
\(L\ge c\sqrt\pi(\sqrt m+\sqrt n)\).
If \(n\le1/2\), this exceeds \(m+n+g\) by concavity of the difference and checking the same three vertices as in (4). For \(m\le1/2\le n\) it exceeds \(1+K\sqrt m\): replace \(n\) by \(1/2\) and check both ends of the affine difference in \(\sqrt m\). For \(m\ge1/2\) it exceeds 2. Thus only strips remain without a spanning Y.

If a Y spans, it costs more than one by its crosscut and positive third arm, so there is no additional span. The only other possible components are quarters, \(P<1,\ C\le P^2/\pi<\alpha\). No label fits in these disks; hence the Y's three exterior chambers have three distinct labels. Filling the disks into their hosts alters the area of **any subset** of the labels by at most \(C\), since both removed and reassigned mass total \(C\).

If the Y uses only the two opposite walls at distance \(H\in\{1,W\}\), the pressure balance and perpendicular tips give exactly the cap calculation of [3046, §4][3046]. Specifically the outgoing curvature sum forces a straight stem and turns of magnitude \(\pi/3\) on the other arms. For cap area \(u\) the Y cost is \(H+K\sqrt u\). Filling gives \(u\ge m-C\); one need not suppose that the cap label has no detached pieces. Hence
\[
 L\ge H+K\sqrt{m-C}+\sqrt{\pi C}\ge H+K\sqrt m ,
\]
strictly in the second inequality if \(C>0\). By (3) this forces \(P=0,\ H=1,\ u=m\le m_0\), giving precisely the cap of §1 up to the stated isometries. It remains to handle a Y meeting three walls.

## 4. Three-wall formulas and pocket exclusion

Rotate the coordinates if necessary. In the physical drawing let \(H\in\{1,W\}\) be the separation of the two opposite contacted walls. Divide both coordinates by \(H\) so the walls are \(Y=0,1\) and the third wall is \(X=0\). Write \((x,y)\) for the junction, reflecting so \(y\ge1/2\), and put
\[
 z=1-y,\quad t=2y-1,\quad \beta=\pi/6,\quad
 \delta=\arctan\frac{t}{\sqrt3+2yz/x}.
\]
We apply [3046, §5.1][3046] for arbitrary positive \(H\): the outgoing stem, bottom and top turns are \(-\delta,-\beta-\delta,\beta-\delta\) with \(0\le\delta<\beta\). The other possible arctangent branch violates the stem and top tip locations simultaneously. In particular, for
\[
 M(v)=\frac{v-\sin v\cos v}{2\sin^2v},\qquad J_0(v)=\frac v{\sin v},
 \qquad M(0)=0,\quad J_0(0)=1
\]
and subscripts \(+,-\) denoting arguments \(\beta+\delta,\beta-\delta\), the scaled filled lower and upper left areas \(A,B\) and scaled Y length \(D_Y\) are
\[
\begin{aligned}
 A&=xy+y^2M_+-x^2M(\delta),\\
 B&=xz+z^2M_-+x^2M(\delta),\\
 T&=A+B,\qquad \Delta=A-B,\\
 D_Y&=xJ_0(\delta)+yJ_{0,+}+zJ_{0,-},\qquad L=HD_Y+P.           \tag{6}
\end{aligned}
\]
Physical filled areas are \(H^2A,H^2B\). On \([0,2\beta]\), \(M\) is increasing and convex; by [3046, (8)][3046],
\[
 .18<M(\beta)<.182,\quad M(2\beta)<.41,\quad
           M'(\beta)<.38,\quad M'(2\beta)<.53 .
\]
In particular
\[
                 T-x\ge (y^2+z^2)M(\beta)>.09,                     \tag{7}
\]
by convexity and \(y\ge z\).

We strengthen [3046, (9)][3046] to
\[
 D_Y\ge T+G(y),\qquad
     G(y)\ge g-(g-\pi/4)t^2,\qquad g-\pi/4<.172 .                 \tag{8}
\]
For the first, \(J_0'=\sin v\,M'\) and \(dJ_0(v)-d^2M(v)\ge I(d)\) for \(0\le d\le1\), by minimizing at \(\arcsin d\); use \(J_0(\delta)\ge1\). For the second, \(f(t)=g-G((1+t)/2)\) satisfies \(f(0)=f'(0)=0\), and
\[
 f''(t)=\tfrac14\left(\frac y{\sqrt{1-y^2}}+\frac z{\sqrt{1-z^2}}\right)
\]
increases on \([0,1)\) by convexity of \(u/\sqrt{1-u^2}\). Thus \(f(t)/t^2=\int_0^1(1-s)f''(st)\,ds\) is increasing for \(0<t<1\), with limit \(g-\pi/4\) at one.

We now remove **all** quarters in both orientations. Since the two filled left chambers have different labels, \(H^2T\ge S-C\). From (3) and (8),
\[
 P-C/H \le S(1-1/H)+g-HG(y)
        \le g-G(y)+(H-1)(2/3-G(y))\le g-\pi/4 .                  \tag{9}
\]
For \(H=1\) the middle step is equality; for \(H=W\) use \(S\le2W/3\). Since \(P-P^2/\pi\) increases on \([0,1]\), this gives \(P<.19,\ C<.012\).

The physical pressure differences across the lower arm and stem are at most \(2/H\) and \(\sin\delta/(Hx)\), respectively. If \(H=1\) then \(x\ge S-C-.41>.214\), so their sum is less than 7. For \(H=W\), \(Wx<1\), and \(W^2B\ge m-C\). Were \(Wz\le.1\), (6) would give
\[
 m-C\le W^2B\le .1+.182(.1^2+1)<\alpha-.012,
\]
impossible. Hence
\(\sin\delta/(Wx)\le t/(2Wyz)\le 1/(2Wz)<5\),
again putting the sum below 7. The three distinct Y labels exhaust the labels, with common pressures even on detached chambers. Thus every pressure difference is below 7 in magnitude. A quarter would cost more than \(\pi/14>.19\), a contradiction. Consequently \(C=P=0\).

## 5. Why the longer orientation cannot minimize

Assume \(H=W>1\), so the physical rectangle in §4 has width 1 and height \(W\). The opposite chamber has area at least \(m\). By (7),
\[
             x<\frac{W-\alpha}{W^2}-.09<.592,\qquad
             Wx<1-\frac\alpha W-.09W<.662 .                        \tag{10}
\]
The first upper bound decreases on \(W\ge1\); for the second use the arithmetic-geometric mean. It follows that \(Wz>.32\), since otherwise
\[
 \alpha\le W^2B\le .662(.32)+.182\{.32^2+.662^2\}<\alpha .
\]
Now (9) and (8) imply
\[
         (1-.64/W)^2>t^2\ge
               \frac{g-2/3}{g-\pi/4}(1-1/W)>1.68(1-1/W).
\]
This is impossible for \(W\ge1.14\): the quadratic
\(.68W^2-.40W-.4096\) is positive and increasing there.

Suppose \(1<W<1.14\). Then \(t<.44\), and using \(2yz=(1-t^2)/2\) and (10) in the arctangent gives \(\delta<.19\). Write \(u=(u_X,u_Y)\) for the unit tangent and \(ds\) for **physical** arclength. We have the exact difference of tangent moments
\[
 \begin{aligned}
 D&=\frac1W\int_{\text{Y}}(u_Y^2-u_X^2)\,ds\\
  &=y\cos(\beta+\delta)+z\cos(\beta-\delta)-x\cos\delta\\
  &=(\sqrt3/2-x)\cos\delta-\tfrac12 t\sin\delta .                   \tag{11}
 \end{aligned}
\]
Indeed on either vertical-ending arm integrate \(\cos(2\theta)\) for the angle to the final vertical, varying linearly with arclength from the turn magnitude \(v\) to zero up to sign. The average is \(\sin(2v)/(2v)\); multiplied by scaled length \(dJ_0(v)\) this gives \(d\cos v\). The horizontal-ending stem contributes with the opposite sign. This includes the straight limit.

By (10), (11), \(D>(\sqrt3/2-.592)(1-.19^2/2)-.22(.19)>.226\). Also \(D_Y=L/W\le2/3+g/W<1.624\). Thus
\[
                      \frac{D}{D_Y}>\frac{W^2-1}{W^2+1}.            \tag{12}
\]
Apply the linear map \((X,Y)\mapsto(WX,Y/W)\) to the **physical** rectangle of size \(1\times W\). Its image has the original size \(W\times1\); its determinant is one, so it preserves every prescribed area. The image need not be stationary. By Cauchy on arclength the squared ratio of its length to \(L\) is at most
\[
       \frac{W^2+W^{-2}}2-\frac{W^2-W^{-2}}2\,\frac{D}{D_Y}<1
\]
by (12) and \(W>1\), a contradiction. When \(W=1\) the map is an isometry and there is no strict inequality. Both axis choices in that case are included as square isometries. We may henceforth use \(H=1\).

## 6. Localization that also controls the inverse

The following implication for (6) will be used twice. Suppose that for some \(a\ge.318\),
\[
     T\ge2a,\qquad B\ge a,\qquad T+g-.172t^2\le U(a).             \tag{13}
\]
Then \(t<1/2\) and \(T<U(a)-g+.043\). An actual minimizing Y with \(H=1\) satisfies (13) with \(a=m\) by (3), (8) and the absence of pockets.

Indeed \(.226<x\le T\le 2-g+.172<1.216\). As in [3046, (10)][3046],
\[
 \Delta\ge (x-.44x^2+.18)t=:h(x)t                                  \tag{14}
\]
by \(M(\delta)\le.38\delta,\ \delta\le t/\sqrt3\) and the monotonicity of \(M\). Thus \(\Delta\ge0\), strictly unless \(t=0\). The concave quadratic \(h\) exceeds .38 on \([.226,1.216]\). Suppose \(1/2\le t<1\). We have \(M_+\le.182+.307t\) and \(T=2B+\Delta\), so whenever \(h(x)\ge d\),
\[
             x\ge .636+dt-\frac{1+t^2}{2}(.182+.307t).              \tag{15}
\]
The right side is concave on \([1/2,1]\). Checking its two endpoints and the ends of the successive \(x\)-intervals for \(h\) gives
\[
 h>.38\ \Longrightarrow\ x>.527\ \Longrightarrow\ h>.584
 \ \Longrightarrow\ x>.718\ \Longrightarrow\ h>.671 .
\]
For the first strict implication use \(h>.38,\ t>0\). But (13) would then imply
\[
 U(a)-2a-g\ \ge\ \Delta-.172t^2
       \ \ge\ .671t-.172t^2\ \ge\ .2925 .
\]
This is impossible: the left side is decreasing for \(a\ge.318\) and is less than .292 there. This proves the implication, including exclusion at \(t=1/2\).

## 7. A larger inverse chart

Define the scalar function \(\Lambda(a,b)\) on the convex domain
\[
 {\cal D}=\{.318\le a\le b,\quad a+b\le U(a)-g+.043\}.               \tag{16}
\]
Concavity of \(U\) proves convexity. The small extension below \(\alpha\) is for comparison points only. Solve (6) with \(T=a+b,\ \Delta=b-a,\ x>0,\ 1/2\le y\le3/4\); set \(\Lambda=D_Y\). We verify this prescription completely.

At fixed \(y\), \(T_x\ge1\) because \(\delta_x\ge0\) and \(y^2M'_+-z^2M'_-\ge0\). The limit at \(x\downarrow0\) is at most \(.625M(\beta)<.636\); \(T\) tends to infinity with \(x\). Thus there is exactly one \(x\) for the specified \(T\) at each height. Throughout this calculation,
\[
 M_+<.336,\quad M_-<.182,\qquad
 .435<.636-.75^2(.336)-.25^2(.182)\le x\le T<1.087 .             \tag{17}
\]
Here \(.336 y^2+.182(1-y)^2\) is increasing on this height interval.

As in [3046, §6][3046], use \(0\le\delta_x\le.25/(3x^2)<.441\) and
\(0<\delta_y\le2/\sqrt3+2t^2/(3x)<1.54\), directly from the arctangent. Differentiating (6) at fixed other coordinate gives
\[
\begin{aligned}
 0\le T_y&=2yM_+-2zM_-+(y^2M'_+-z^2M'_-)\delta_y
           \le1.5(.336)+.75^2(.53)(1.54)<.964,\\
 \Delta_x&=t+(y^2M'_++z^2M'_-)\delta_x-4xM(\delta)-2x^2M'(\delta)\delta_x\\
          &\le.5+.625(.53)(.441)<.647,\\
 \Delta_y&\ge 2x-2x^2M'(\delta)\delta_y
           \ge2x(1-.38(1.54)x)>.646 .
\end{aligned}
\]
The omitted \(\Delta_y\) terms are nonnegative; check the last concave quadratic at both ends in (17). Hence
\[
           (\partial_y\Delta)_T
                   =\Delta_y-\Delta_x T_y/T_x>.646-.647(.964)>0 .
\]
At \(y=1/2\) we have \(\Delta=0\); at \(y=3/4\) we must have \(\Delta>b-a\). Otherwise \(B=(T-\Delta)/2\ge a\), and (16) would give (13) at \(t=1/2\), already excluded. This proves existence and uniqueness, and the Jacobian gives smooth local continuation, using one-sided derivatives on the boundary.

The actual drawing fits whenever the right chamber has area at least \(\alpha\). The stem ends at height \(y-x\tan(\delta/2)>0\) since \(1.087\tan(\pi/12)<.5\), and below the top. The two arms extend to the right by \(y\tan((\beta+\delta)/2)\) and \(z\tan((\beta-\delta)/2)\). Both are at most \(.75(.45)\), since \((\beta+\delta)/2<.407\) and \(\tan(.407)\le.407/(1-.407^2/2)<.45\). By (7) their rightmost coordinates are less than \(T-.09+.75(.45)<T+\alpha\). The separate arms are graphs on the two height intervals, strictly to the right of the junction abscissa away from the junction, while the stem lies to its left. Thus this is an embedded Y with the required three areas, wall tips and turns.

## 8. Pair selection and the shape of the phase curve

The algebraic differential identity [3046, §7][3046] applies throughout this inverse:
\[
 d\Lambda=P_B\,da+P_A\,db,\qquad
 P_A=\frac{\sin(\beta+\delta)}y,\quad P_B=\frac{\sin(\beta-\delta)}z,\quad
                 P_B-P_A=\frac{\sin\delta}{x}.                      \tag{18}
\]
Indeed differentiating (6) formally in \(x,y,\delta\), use \(J_0'=\sin v\,M'\) and \(2\sin v\,M(v)=J_0(v)-\cos v\) in the respective arguments, with the pressure equation at the evaluation point. Both coefficients are positive. Hence on the convex domain (16) \(\Lambda\) strictly increases under any nontrivial coordinatewise increase. At fixed \(T\) it strictly decreases as \(b-a\) increases from zero, by (18) and \(\delta>0\) off symmetry. Thus
\[
                 T+g-.043<\Lambda(a,b)\le T+g ,                   \tag{19}
\]
using (8) at the lower end and equality at symmetry. For the latter comparison the equal pair of that sum lies in (16), since \(U\) is nondecreasing.

For any actual minimizing three-side Y the sorted stem pair \((a,b)\) satisfies
\(a\ge m,\ b\ge n,\ a+b<U(m)-g+.043\) by §6. Thus **both** \((a,b)\) and \((m,n)\) belong to (16). The latter drawing is feasible by §7 and strictly cheaper if the pairs differ. Consequently every such minimizer uses \(m,n\). If \((m,n)\notin{\cal D}\), only the baseline remains; otherwise \(J=\min\{U(m),\Lambda(m,n)\}\), with all tying configurations. This follows after exhaustion of actual minimizers, not by comparison within the Y family alone.

For \(\alpha\le m\le m_1\), the interval
\[
             U(m)-g-m\le b\le U(m)-g-m+.043
\]
starts at or above \(m\), with equality only when \(m=m_1\). Indeed \(U(m)-2m-g\) decreases to zero there. At the first endpoint (19) gives \(\Lambda\le U(m)\) with strictness unless \(b=m\); at the last it gives \(\Lambda>U(m)\). The strict increase in \(b\) proves (1) and the asserted comparison either side. For \(m>m_1\), if \((m,n)\) is in the chart then
\(\Lambda(m,n)\ge\Lambda(m,m)=2m+g>2\).
This proves the stated minimizing lists.

The implicit equation and (18) show continuity of \(b(m)\), with one-sided derivatives at the endpoints and at the change of branch of \(U\). Away from \(m_0\),
\[
                  b'(m)=\frac{U'(m)-P_B}{P_A}.                    \tag{20}
\]
Thus \(b'<0\) on the strip side. On the cap side it is positive. To see this, the angle formula gives
\[
 P_B=\cos\delta\left(1+\frac{yt}{\sqrt3 x+2yz}\right).
\]
Along (1), \(x>U(m)-g-.201\) by (17). Since \(yt\le.375,\ 2yz\ge.375\), we get:

* On \(\alpha\le m\le.39\), \(x>.726\) and \(P_B<1.231<K/(2\sqrt{.39})\).
* On \(.39\le m\le m_0\), \(x>.82\) and \(P_B<1.21<K^2/2\).

These are strict up to the cusp using the corresponding one-sided derivatives. Moreover \(P_A\ge2/3,\ P_B\ge\cos\delta\ge23/24\) and on the cap side \(U'(m)=K/(2\sqrt m)<1.39\). Hence \(b'<1\) on both branches. As \(b\ge m\), \(R(m)=b(m)/m\) is strictly decreasing.

At \(m=m_0\), (1) is the same unique chart tie as in [3046, §§6–8][3046]: \(2-g<m_0+b(m_0)<1.087<1.13\), \(m_0>.4\), and both inverses take \(1/2\le y\le3/4\). This proves the middle bracket of (2). For \(m=\alpha\), put \(s_-=1.956343341,\ s_+=1.956343342\). The following rational inputs in (6) give exact strict comparisons; the checker verifies membership of all relevant sorted pairs in (16).
\[
\begin{array}{cc|ccc}
 x & y & B & A & D_Y\\ \hline
 .820262298809 & .669557314371 & >\alpha & >s_-\alpha & <U(\alpha)\\
 .820262298989 & .669557314528 & <\alpha & <s_+\alpha & >U(\alpha)
\end{array}
\]
By (18), \(\Lambda(\alpha,s_-\alpha)<U(\alpha)<\Lambda(\alpha,s_+\alpha)\). This proves (2).

## 9. Rays of fixed fractions

Let \(0<p\le q\le r,\ p+q+r=1\) and \(m=Wp,\ n=Wq,\ l=Wr\). We classify the part of the ray
\[
                W\ge W_{\rm in}:=\max(1,\alpha/p).
\]
Write \(\rho=q/p,\ \chi=R(m_0),\ \eta=R(\alpha)\). As \(W\) increases the ratio \(\rho\) stays fixed and \(R(m)\) falls, so a three-side Y, once lost, cannot reappear. A square in our domain begins strictly on the three-side branch: \(m\le1/3,\ n\le(1-\alpha)/2,\ S\le2/3\) give \(S+g<U(\alpha)\). In particular if the ray starts at \(W=1>\alpha/p\), no switch described below was skipped between the mass floor and the square: at the square \(\rho<R(p)\).

* \(1\le\rho<\chi\): three-side Y until \(Wp=R^{-1}(\rho)>m_0\), then strips.
* \(\rho=\chi\): three-side Y until \(Wp=m_0\), then strips, with the cap also tying at that one width.
* \(\chi<\rho<\eta\): three-side Y until \(Wp=R^{-1}(\rho)<m_0\), then cap Y until \(Wp=m_0\), then strips.
* \(\rho\ge\eta\): cap Y up to \(Wp=m_0\), then strips. At equality \(\rho=\eta\) the three-side Y also ties at the initial point \(Wp=\alpha\).

At each switch both neighboring types minimize, with no other type except as specified. The derivative of \(J\) with respect to \(W\) has a **strict downward jump** at each switch interior to this range. The three branch slopes in the order three-side, cap, strips are \(p(P_B+\rho P_A),\ pK/(2\sqrt m),\ 0\). The first is at least \(13p/8\); the second lies between \(pK^2/2\) and \(1.39p\) on its minimizing range. These one-sided statements use (18), not differentiability of a minimum at a tie. No two-sided derivative assertion is intended at the floor or the square.

For example take \((p,q,r)=(4,7,9)/20\). Then \(\chi<7/4<\eta\), and
\[
 W_{\rm in}=5/\pi <7/4<W_{\rm Y\to cap}<39/20<2<W_{\rm cap\to strips}=5m_0 .
\]
Indeed at \(W=7/4\), \(S+g=77/80+g<U(7/20)\), while at \(W=39/20\), \(S+g-.043=429/400+g-.043>U(39/100)\). Use (1) at both points. Each of the three phases therefore has a nonempty interval of strict optimality.

## 10. Reproduction and literature scope

Run `python3 -IB verify.py | diff -u replay.txt -`. The standard-library checker uses only rational intervals and integer square roots; the small arctangents in the two witnesses and Machin's formula are bounded by alternating series. It checks numerical guards, not the underlying regularity, exhaustion, geometry, or derivative arguments. The interval arithmetic and witness method adapt [3046]'s checker. Exact primary repository sources and their roles are in [sources.tsv](sources.tsv).

[3046, §9][3046] discusses the infinite flat strip, rectangular cylinders, disk, and lens problems, which have different boundary data. A further distinction checked 2026-12-14 is [Sroysang and Wichiramala, *Minimal enclosures by rectangles for few regions of given areas*, pp. 51–53][rects]: there the components of the planar enclosure are required to be rectangles; here the fixed container is rectangular and the free interfaces may curve. These comparisons are not an exhaustive priority search. No priority or external peer-review claim is made.

[rects]: https://thaijmath.com/index.php/thaijmath/article/view/68
[1593]: https://github.com/blakestone-x/math/blob/bca7e4b14fc549875d0556cb441a7fa4f10111eb/Square-Partitions/three-equal-areas-all-rectangles-1593/theorem.md
[2671]: https://github.com/blakestone-x/math/blob/9930c3408129eaf91ab5c6560c908d98debe597d/Square-Partitions/gradient-rectangle-stationary-identity-2671/README.md
[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[3046]: https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md
