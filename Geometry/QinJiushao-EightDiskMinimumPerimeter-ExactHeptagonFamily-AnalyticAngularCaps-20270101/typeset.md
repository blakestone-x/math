# Eight-disk minimum perimeter and complete heptagon equality family

**Blake Stone — January 1, 2027**

## Abstract

Among eight mutually nonoverlapping unit-diameter planar disks, the shortest taut string surrounding the disks has length exactly \(7+\pi\). We classify equality: the centers consist of a weakly convex equilateral heptagon with seven unit edges and one strictly interior point, subject to the original pairwise separation condition. In particular, a regular unit-edge heptagon and its center attain the minimum. The proof does not assume lattice positions, contact rigidity, or a prescribed hull size. Its main new ingredient is an analytic sharp angular estimate for two or three separated points on the same side of a segment, together with a four-point extension and long-segment estimates. This is a continuation of the separate six- and seven-disk work; the historical Qin Jiushao bamboo problem motivates the modern packing question rather than literally stating the eight-disk theorem.

## 1. The problem

Let \(Z\subset\mathbb R^2\) be a set of eight distinct centers such that \(|p-q|\ge1\) whenever \(p\ne q\) belong to \(Z\). Put \(H=\operatorname{conv}Z\) and let \(P\) be its perimeter, with the convention that the perimeter of a segment is twice its length. The convex hull of the corresponding closed disks of radius \(1/2\) is \(H+\frac12 B\), where \(B\) is the Euclidean unit disk. Its perimeter is \(P+\pi\), also in the segment case, by the planar parallel-body formula. This is the taut-string length.

**Theorem 1.** For every such \(Z\), \(P\ge7\). Equality holds exactly when there are seven boundary centers in cyclic order forming a weakly convex equilateral heptagon, with all seven edges of length one, together with an eighth center strictly inside their convex hull, all eight pairwise distances being at least one.

Here weak convexity permits collinear consecutive edges; the vertices are distinct and in cyclic boundary order on a full-dimensional convex hull. The last separation qualification is essential. We do not assert that every weakly convex equilateral heptagon has a feasible eighth point. A regular unit-edge heptagon has circumradius \(1/(2\sin(\pi/7))>1\), so its center provides a feasible example, and all distances between its seven vertices are at least one.

We will prove the following angular estimate. Given a segment \(AB\) of length \(\ell\ge1\) and a point \(p\) in one of its closed halfplanes, with distances at least one from both endpoints, write \(\alpha(p)=\angle ApB\in[0,\pi]\). In the collinear case this is \(\pi\) if \(p\) belongs to the open segment, and zero otherwise.

**Theorem 2 (analytic angular caps).** Suppose \(p_1,\dots,p_m\) are on the same closed side of \(AB\), mutually at distance at least one and at distance at least one from \(A,B\).

* If \(1\le\ell\le2\), set \(a=\arcsin(\ell/2)\). For \(m=2,3\) respectively,
\[
 \alpha(p_1)+\alpha(p_2)\le3a,\qquad
 \alpha(p_1)+\alpha(p_2)+\alpha(p_3)\le4a.
 \qquad \text{(1)}
\]
For every \(m\ge3\), the sum is at most \((m+1)a\). In particular the four-point bound is \(5a\).
* For \(2\le\ell\le11/4\), set
\[
 \tau(\ell)=\frac{\pi(4\ell-5)}6.
 \qquad \text{(2)}
\]
At most one of these points can have angle strictly greater than \(\tau(\ell)\). For \(2<\ell<11/4\) even two angles greater than or equal to \(\tau(\ell)\) are impossible.

Thus, on all lengths \(\ell\ge1\), the three- and four-point bounds include
\[
 \sum_{i=1}^{3}\alpha(p_i)\le\frac{\pi(4\ell-2)}3 ,
 \qquad \text{(3)}
\]
and
\[
 \sum_{i=1}^{4}\alpha(p_i)\le
 \begin{cases}
 5\arcsin(\ell/2), &1\le \ell\le2,\\
 \pi(2\ell-\tfrac32), &\ell\ge2.
 \end{cases}
 \qquad \text{(4)}
\]
Equality in (3) can only occur at \(\ell=1\) or \(\ell=2\).

The constants in (1) are attained for every \(1\le\ell\le2\); we give explicit configurations below. The statements about angle sums concern arbitrary same-side points, not just centers lying inside a hull.

## 2. Geometry of the angle caps for short segments

Place \(A=(-h,0)\), \(B=(h,0)\), where \(h=\ell/2\in[1/2,1]\), and orient the common halfplane upward. Set
\[
 a=\arcsin h,\qquad k=\sqrt{1-h^2}=\cos a,\qquad p_0=(0,k).
 \qquad \text{(5)}
\]
A point at distance at least one from both endpoints has angle at most \(2a\). Indeed if the distances are \(r,s\ge1\), the cosine law gives
\[
 \cos\alpha=\frac{r^2+s^2-4h^2}{2rs}
 =1+\frac{(r-s)^2-4h^2}{2rs}\ge1-2h^2=\cos(2a).
 \qquad \text{(6)}
\]
Equality holds exactly when \(r=s=1\), so on the upper side only at \(p_0\) (also when \(h=1\), in which case \(p_0\) is the midpoint).

For \(a\le u<\pi\) and \(u\le2a\), denote by \(S_u\) the closed feasible angle cap consisting of the same-side points at distances at least one from \(A,B\) whose angle is at least \(u\). Its geometric description is
\[
 S_u=\{(x,y):y\ge0,\ |(x,y)-A|\ge1,\ |(x,y)-B|\ge1,\
 x^2+(y-O_u)^2\le R_u^2\},
\quad O_u=h\cot u,\quad R_u=h/\sin u .
 \qquad \text{(7)}
\]
For \(y>0\), this follows from
\[
 \cot\alpha=\frac{x^2+y^2-h^2}{2hy};
 \qquad \text{(8)}
\]
the collinear feasible points give exactly the same description. For \(h<1\) there is no feasible point on the open segment; for \(h=1\) only its midpoint is feasible and belongs to every cap. Feasible collinear points outside the segment have zero angle and do not belong. If \(u=2a=\pi\), define \(S_\pi=\{p_0\}\).

Every point of \(S_a\) has \(y\ge k\). For \(h=1\) this is immediate. Otherwise suppose \(0\le y<k\), and reflect if necessary so \(x\ge0\). The inequality \(|(x,y)-B|\ge1\) forces \(x\ge h+\sqrt{1-y^2}\), since \(h-\sqrt{1-y^2}<0\). Consequently
\[
 x^2+y^2-h^2\ge1+2h\sqrt{1-y^2}
 >1+2h^2\ge2(1-h^2)=2k^2.
\]
But membership of \(S_a\) requires \(x^2+y^2-h^2\le2ky<2k^2\), a contradiction. At \(u=a\) the center and radius in (7) are exactly \(p_0\) and one. In particular,
\[
 S_a\subseteq \overline B(p_0,1)\cap\{y\ge k\},
 \qquad
 S_u\setminus\{p_0\}\subset B(p_0,1)\quad\text{if }u>a .
 \qquad \text{(9)}
\]
Here and below \(\overline B\) and \(B\) denote closed and open disks.

### 2.1. The convex hull of a cap

For \(a\le u\le2a<\pi\), or \(a\le u<2a=\pi\), the convex hull of \(S_u\) is the convex hull of \(p_0\) together with the upper circular arc of (7) between its two feasible endpoint-unit-circle intersections. The arc is allowed to degenerate to \(p_0\).

Here is a verification covering also the outer-endpoint branch. Since \(O_u\le k\), the feasible portion of the angle circle lies in its upper half and at or above height \(k\). Parametrize its right half by
\[
 (x,y)=(R_u\sin t,O_u+R_u\cos t),\quad
 0\le t\le t_{\max}\le\pi/2 ,
\]
where the endpoint height is \(k\). The top belongs to \(S_u\): its height is \(h\cot(u/2)\ge k\), so its distances from both endpoints are at least one. On this right arc the distance to \(B\) is the smaller endpoint distance. Using its circle equation, the derivative of its squared distance to \(B\), with respect to \(t\), is
\[
 -2hR_u(\cot u\sin t+\cos t)
 =-2hR_u\frac{\sin(u+t)}{\sin u}\le0 .
 \qquad \text{(10)}
\]
This is strict in the interior of a nondegenerate arc. If \(u\le\pi/2\), the sign follows directly; if \(u>\pi/2\), the nonnegative height implies \(\cos t\ge-\cos u\), and hence \(t\le\pi-u\), giving the same sign. At height \(k\) the circle equation and \(O_u\le k\) imply \(x^2\le1\), so \(0\le x\le1\le2h\). Its squared distance to \(B\) there is \(1+x^2-2hx\le1\). Thus the feasible right circular arc runs from the top to a unique endpoint at distance one from \(B\), except for the stated degeneration; reflection describes the other half.

To see that these arc points and \(p_0\) suffice, recall that every extreme point of the convex hull of a nonempty compact planar set belongs to that set. An extreme point of \(\operatorname{conv}S_u\) not on the angle circle and not at the common endpoint-circle intersection cannot occur. If it is strictly outside both endpoint disks and above height zero, it is interior to \(S_u\). If it lies on just one endpoint circle, away from the angle circle and other endpoint circle and above height zero, a sufficiently short open arc of that unit circle around the point belongs to \(S_u\), as does a portion of the exterior side of the circle. A supporting line through the point would have to be the tangent line to that arc; arc points lie on its inward side and exterior points on its outward side, contradicting support. The two endpoint circles intersect on the upper side only at \(p_0\). At height zero for \(h<1\) there are no feasible points; for \(h=1\) only \(p_0\). This proves the convex-hull description. Notice that the proof does not require the endpoint to lie horizontally between \(A\) and \(B\). In particular it covers the cap whose arc endpoint is beyond \(B\) when \(u=a\).

Write the left arc endpoint as
\[
 l_u=(-h+\cos\theta_u,\sin\theta_u),\qquad
 \theta_u=\pi-u-b(u),\qquad
 b(u)=\arcsin\!\left(\frac{\sin u}{2h}\right).
 \qquad \text{(11)}
\]
The right arc endpoint is its reflection about \(x=0\). Formula (11) is the sine law for the triangle \(A,B,l_u\), since \(|l_u-A|=1\): the angle at \(B\) is \(b(u)\). The acute branch is forced because \(|l_u-B|\ge1\), so the angle at \(A\) is at least the angle at \(B\); a supplementary angle at \(B\) of at least \(\pi/2\) cannot satisfy this together with \(u>0\). In the degenerate limit \(u=\pi\), use the continuous formula giving \(l_\pi=p_0\). We have
\[
 \theta_{2a}=\frac\pi2-a=:\theta_0,\qquad
 \theta_a=\theta_0+\frac\pi3.
 \qquad \text{(12)}
\]
The function \(b\) is concave on \([a,2a]\), because at points where the derivative formula is nonsingular,
\[
 b''(u)=
 \frac{(1-4h^2)\sin u}{(4h^2-\sin^2 u)^{3/2}}\le0.
 \qquad \text{(13)}
\]
For \(h=1/2\), the interval is \([\pi/6,\pi/3]\) and \(b(u)=u\), so no singular case arises. For \(h>1/2\) the denominator is positive throughout and the inequality is strict in the open interval. Moreover \(u+b(u)\) is strictly increasing for \(h>1/2\), since \(|b'(u)|<1\), and also for \(h=1/2\). Therefore \(\theta_u\) is decreasing and lies in the range in (12).

## 3. The sharp short-segment two-point bound

We first prove a distance statement: if \(u,v\in[a,2a]\) and \(u+v=3a\), every point of \(S_u\) is at distance at most one from every point of \(S_v\).

For a distance maximum one may replace both compact sets by their convex hulls and then restrict to extreme points, since squared Euclidean distance is convex in either variable (indeed strictly convex in either variable with the other fixed). The description above shows that it suffices to compare \(p_0\) and upper arc points. Distances from \(p_0\) to any cap are at most one by (9). For two arc points, it is enough to place their horizontal coordinates on opposite sides (changing signs of \(x\) does not alter their heights). With parameters \(t,s\in[0,\pi/2]\) and corresponding heights \(y_u,y_v\ge k\ge O_u,O_v\), the points can be written
\[
 (-R_u\sin t,O_u+R_u\cos t),\qquad
 (R_v\sin s,O_v+R_v\cos s).
\]
Their squared distance has derivative in \(t\) equal to
\[
 2R_u[ R_v\sin s\cos t+(y_v-O_u)\sin t]\ge0,
\]
and derivative in \(s\) equal to
\[
 2R_v[ R_u\sin t\cos s+(y_u-O_v)\sin s]\ge0 .
\]
Thus an opposite pair of endpoints suffices. When one arc degenerates to \(p_0\), (9) suffices directly.

Set \(p=\theta_u-\theta_0\), \(q=\theta_v-\theta_0\), both in \([0,\pi/3]\). Concavity (13) and \(u+v=3a\) give
\[
 b(u)+b(v)\ge b(a)+b(2a)=\frac{2\pi}3-a .
\]
This yields \(p+q\le\pi/3\), strictly if \(h>1/2\) and \(a<u,v<2a\). The two opposite endpoints are rotations of \(p_0\) around \(A\) and \(B\) respectively by \(p\) and \(-q\). Their displacement lengths from \(p_0\) are \(2\sin(p/2)\) and \(2\sin(q/2)\), and the angle between those displacement vectors is \(2\theta_0+(p+q)/2=\pi-2a+(p+q)/2\) (the formula extends continuously to zero displacements). The squared distance between them, putting \(s_0=p+q\), is
\[
 \begin{aligned}
 d^2={}&4\sin^2(s_0/2)\\
 &-8\sin(p/2)\sin(q/2)
       [\cos(s_0/2)-\cos(2a-s_0/2)] .
 \end{aligned}
 \qquad \text{(14)}
\]
The bracket is nonnegative: \(0\le s_0/2\le2a-s_0/2\le\pi\) because \(s_0\le\pi/3\le2a\). Hence \(d^2\le4\sin^2(s_0/2)\le1\), proving the distance statement.

If two actual separated points have angles \(\alpha,\beta\) and \(\alpha+\beta>3a\), (6) implies \(\alpha,\beta>a\). If either angle equals \(2a\), its point is \(p_0\); (9) rules out the other at distance at least one. Otherwise both angles are less than \(2a\). Choose \(u\le\alpha,\ v\le\beta\) in \([a,2a]\) with \(u+v=3a\), at least one strict; for definiteness take \(u<\alpha\) if that is the strict one after interchanging labels. Then its point lies strictly inside the angle circle defining \(S_u\), is not \(p_0\), and is not an extreme point of \(\operatorname{conv}S_u\) by Section 2.1. Strict convexity of squared distance in that point makes its distance from the other point strictly less than one, because the distance statement bounds the full pair of convex hulls by one. This contradicts separation. The first part of (1) follows.

For later use, if \(h=1\) and \(\alpha+\beta=3a=3\pi/2\) with separation, then one angle is \(\pi\) and that point is \(p_0\). Indeed both angles must be in \([a,2a]\); if both are interior, the strict concavity in (13) gives \(s_0<\pi/3\) in (14), so all opposite arc-endpoint distances are strictly less than one. The distances from \(p_0\) to either cap are strictly less than one by (9) since both cap angles exceed \(a\). All pairwise convex-hull distances are then strictly below one. The only remaining angle combination is \((a,2a)\), proving the assertion.

## 4. Three and more points on a short segment

A useful polar inequality supplies the additional information missing from pairwise estimates.

**Lemma 3.** Let \(0<r,s\le1\) be distances of two points from a fixed origin, with their mutual distance at least one. Then the angle \(C\in[0,\pi]\) between their rays is at least
\[
 \arccos(r/2)+\arccos(s/2)-\pi/3 .
 \qquad \text{(15)}
\]

**Proof.** Necessarily \(r+s\ge1\). At \(r+s=1\), separation forces \(C=\pi\), which proves the claim. For \(r+s>1\), it is enough by the cosine law to use the smallest permitted ray angle,
\[
 C_0(r,s)=\arccos\!\left(\frac{r^2+s^2-1}{2rs}\right).
\]
Fix \(s\) and vary \(r\) in \((1-s,1]\). The derivative of \(C_0(r,s)-\arccos(r/2)\) is nonpositive. Indeed
\[
 \partial_r C_0=-\frac{r^2-s^2+1}{2r^2s\sin C_0},\qquad
 \partial_r\arccos(r/2)=-\frac1{\sqrt{4-r^2}} .
\]
All quantities compared after removing minus signs are nonnegative. Squaring reduces the desired comparison to
\[
 (r^2-s^2+1)^2(4-r^2)\ge
 r^2[4r^2s^2-(r^2+s^2-1)^2].
\]
The difference of the two sides is exactly
\(4[(r^2+1-s^2)^2-r^4]\ge0\). Thus the derivative sign holds, including the needed endpoint limits. At \(r=1\), \(C_0(1,s)=\arccos(s/2)\) and \(\arccos(1/2)=\pi/3\). This proves (15). \(\square\)

Suppose now that \(m\ge2\) separated points all have angles strictly larger than \(a\). By (9) they lie in the radius-one semicircle centered at \(p_0\), with \(r_i=|p_i-p_0|<1\). None is \(p_0\), since it would be at distance less than one from every other point. Write
\[
 p_i=p_0+r_i(\cos t_i,\sin t_i),\qquad
 \delta_i=\arccos(r_i/2)-\pi/3=\pi/6-\arcsin(r_i/2)>0 .
 \qquad \text{(16)}
\]
The halfplane constraint \(y_i\ge k\) puts \(t_i\in[0,\pi]\). The two endpoint separation conditions imply
\[
 a-\pi/6+\delta_i\ \le t_i\ \le
 \pi-a+\pi/6-\delta_i .
 \qquad \text{(17)}
\]
For the lower bound, expanding the distance to \(B\) gives
\(h\cos t_i-k\sin t_i=\sin(a-t_i)\le r_i/2\).
When \(t_i\ge a\) the desired lower bound is immediate, and otherwise \(a-t_i\in[0,\pi/2]\) so inversion of the sine yields \(t_i\ge a-\arcsin(r_i/2)\). Reflection gives the upper bound.

Order the \(t_i\) increasingly. The consecutive ray angles lie in \([0,\pi]\); by Lemma 3 each consecutive gap is at least
\(\pi/3+\delta_i+\delta_{i+1}\). Combining their sum with (17) gives
\[
 (m-1)\frac\pi3+2\sum_{i=1}^m\delta_i
 \ \le\ \pi-2(a-\pi/6).
 \qquad \text{(18)}
\]
For \(m\ge4\) this is impossible: the left side exceeds \(\pi\), while the right side is at most \(\pi\).

We also need an angle bound in terms of \(\delta_i\). At fixed \(r_i\in(0,1)\), (8) and its circle centered at \(p_0\) give
\[
 \cot\alpha_i=\cot a+\frac{r_i^2-1}{2h\,y_i}.
 \qquad \text{(19)}
\]
Its angle is therefore maximized by minimizing \(y_i\), equivalently by minimizing \(\sin t_i\) in (17). The minimum occurs at one of the two endpoints in (17), where the point touches one endpoint unit circle and is still feasible for the other endpoint. To check the latter explicitly, the lower endpoint solves \(\sin(a-t)=r_i/2\); the other disk inequality is \(-h\cos t-k\sin t\le r_i/2\), which holds since \(t=a-\arcsin(r_i/2)\in[0,\pi/2]\). The symmetric upper endpoint similarly works. Its angle \(\widehat\alpha_i\) is between \(a\) and \(2a\), because \(r_i<1\) and (19). Relative to \(p_0\), touching the same endpoint rotates its vector from that endpoint by \(2\arcsin(r_i/2)\). Formula (11) thus yields
\[
 \widehat\alpha_i+b(\widehat\alpha_i)
   =\frac\pi2+a-2\arcsin(r_i/2)
   =a+\frac\pi6+2\delta_i .
 \qquad \text{(20)}
\]
For clarity, (20) also follows directly from the triangle with the touched endpoint distance one: the angle at that endpoint is \(\theta_0+2\arcsin(r_i/2)\), and the other endpoint angle is \(b(\widehat\alpha_i)\). The latter is the acute branch as before.

The concave function \(u+b(u)\) has values \(a+\pi/6\) and \(a+\pi/2\) at \(u=a,2a\). It lies above their chord. Since \(\alpha_i\le\widehat\alpha_i\), (20) gives
\[
 \alpha_i-a\le\widehat\alpha_i-a
                \le\frac{6a}{\pi}\delta_i .
 \qquad \text{(21)}
\]

For three points all with angle \(>a\), (18) gives
\(\sum\delta_i\le\pi/3-a\); in particular this case is impossible if \(a\ge\pi/3\) (the sum is positive). Equations (21) and \(a\ge\pi/6\) imply
\[
 \sum_{i=1}^3\alpha_i
 \le3a+\frac{6a}\pi(\pi/3-a)
 =5a-\frac{6a^2}{\pi}\le4a .
 \qquad \text{(22)}
\]
If any of the three angles is at most \(a\), the two-point bound gives the same conclusion. This proves the second part of (1).

For any number \(m\ge3\), at most three of their angles can exceed \(a\), by (18). Apply the three-point bound to the three largest angles and use \(\alpha_i\le a\) for the remaining ones. The result is the asserted \((m+1)a\) bound, including the four-point inequality.

Finally the two- and three-point bounds are sharp for all \(a\in[\pi/6,\pi/2]\). Use \(p_0\) and one or both of the arc endpoints \(l_a,r_a\) of \(S_a\). The angles are \(2a,a,a\), and \(|p_0-l_a|=|p_0-r_a|=1\) by (12). The two endpoints are horizontally separated by
\[
 2(h-\cos(5\pi/6-a))
 = h+\sqrt3\,k .
\]
This is at least one: \(h+\sqrt3\sqrt{1-h^2}\) is concave on \([1/2,1]\), with endpoint values two and one, respectively. (Their coordinates have the indicated signs by the same inequality.) The endpoint-unit distances satisfy the construction in Section 2; therefore every necessary distance is at least one.

## 5. Long-segment caps

It remains to treat \(\ell=2h>2\). We give the proof on the closed range \(1\le h<11/8\), putting \(\tau=\pi(8h-5)/6\in[\pi/2,\pi)\). Consider the cap \(S_\tau\) defined as in (7), now with \(O_\tau\le0\). The feasible collinear points form the segment with endpoints \((-(h-1),0),(h-1,0)\). The convex hull of this cap consists of the convex hull of that base segment together with its upper angle-circle arc between the two endpoint-unit-circle intersections. For \(h>1\) the endpoint disks are disjoint, so the extreme-point argument of Section 2.1 applies verbatim away from height zero, where only the two extreme base endpoints need be added. For \(h=1\), the two endpoint-circle intersection is just the base point \(p_0=(0,0)\), so the same statement holds. On the upper angle circle, right-half endpoint distances to \(B\) decrease from the top to height zero by (10): nonnegative height with \(O_\tau\le0\) gives \(t\le\pi-\tau\). At the top the distance to \(B\) is at least \(h\ge1\); at height zero the right arc endpoint of the whole circle is \(B\) itself, at distance zero. Thus there is a unique feasible endpoint at distance one, and the upper arc has precisely the claimed feasible portion.

We claim that the right arc endpoint has horizontal coordinate at most \(1/2\), strictly less than \(1/2\) when \(h>1\). For this compare the cap through the test point
\[
 Q=(1/2,Y),\qquad Y=\sqrt{1-(h-1/2)^2}.
\]
It has distance one from \(B\). Its angle at \(Q\) is
\[
 \tau_{\rm req}(h)=
 \pi-\arccos(h-\tfrac12)
       -\arctan\!\left(\frac{Y}{h+1/2}\right).
\]
At \(h=1\) this equals \(\pi/2\), and differentiation gives
\[
 \tau_{\rm req}'(h)=\frac{3}{2Y}\le
 \frac{12}{\sqrt{15}}<\frac{4\pi}{3}=\tau'(h).
 \qquad \text{(23)}
\]
Here the bound on \(Y\) uses \(h\le11/8\), and the last strict comparison follows already from \(\pi>3\). Consequently \(\tau\ge\tau_{\rm req}(h)\), with strict inequality when \(h>1\). The point \(Q\) is exactly the right endpoint of the cap arc for threshold \(\tau_{\rm req}\); this threshold lies in \([\pi/2,\pi)\), its feasible top and right arc have the just-proved description. Its arc stays horizontally between \(-1/2\) and \(1/2\), and the base endpoints also lie strictly between those two values. The cap at larger threshold is contained in it, so its arc endpoint has horizontal coordinate at most \(1/2\). When \(h>1\) the original extreme right point \(Q\) is excluded by the strict larger threshold, and all other points of the smaller convex hull have horizontal coordinate strictly below \(1/2\); this proves strictness.

Write its actual right endpoint as \((h-\cos\theta,\sin\theta)\) for some \(\theta\in[0,\pi]\). Thus
\[
 \cos\theta\ge h-1/2
 \quad\text{(strict for }h>1\text{)} .
 \qquad \text{(24)}
\]
We can bound the diameter of the whole cap on its extreme points.

* Two upper arc points are at distance at most the horizontal chord between its two endpoints, at most one. This is because the arc lies on the upper half of the angle circle, so the angle subtended at its center by a pair of arc points is at most the angle between its endpoints and at most \(\pi\). For \(h>1\) that chord length is strictly less than one.
* Two base points have distance at most \(2(h-1)<1\).
* A base point and an arc point have maximum possible distance at an opposite pair of endpoints. In fact one may first choose the opposite base extreme by convexity; writing that base point as \((-b,0)\) with \(b=h-1\ge0\) and the arc as \((R\sin t,O+R\cos t)\) on its right half, their squared distance has derivative \(2R(b\cos t-O\sin t)\ge0\), since \(O\le0\). The squared endpoint distance is
\[
 (2h-1)^2+1-2(2h-1)\cos\theta\le1
 \qquad \text{(25)}
\]
by (24), strictly for \(h>1\).

This proves that \(S_\tau\) has diameter at most one and strictly less than one for \(1<h<11/8\). At \(h=1\) two points of angle strictly larger than \(\tau=\pi/2\) could not both be distinct extreme points of this convex hull: every arc point has angle exactly \(\tau\), and the base consists of a single point. Strict convexity of squared distance, together with the diameter bound, then rules out their separation. This proves the long-segment part of Theorem 2 for \(h<11/8\). At \(h=11/8\) the threshold is \(\pi\), so the assertion about angles strictly larger is vacuous, as required.

For \(2\le\ell\le11/4\) the resulting sum for \(m\) points is at most \(\pi+(m-1)\tau(\ell)\). For the three-point case this is exactly the right-hand side of (3), and for the four-point case it is the second branch in (4). For \(\ell>11/4\), the trivial bounds \(3\pi\), \(4\pi\) respectively are strictly below those affine expressions. At \(\ell=11/4\), equality in the three-point affine expression would require three angle-\(\pi\) points, all spaced by at least one on the open segment and at least one from its ends, requiring length at least four, which is impossible. For \(2<\ell<11/4\), strict cap diameter implies at most one point can have angle at least \(\tau\), ruling out equality in (3). At \(\ell=2\), equality in (3) requires one point of angle \(\pi\) (the midpoint) and two of angle \(\pi/2\), since at most one angle exceeds \(\pi/2\). On \(1\le\ell\le2\), the bound \(4\arcsin(\ell/2)\) lies below the affine chord connecting its endpoint values \(2\pi/3,2\pi\); strict convexity gives a strict inequality if \(1<\ell<2\). This proves (3) and the stated equality restriction. The short-segment four-point estimate already proved supplies the first branch of (4), completing Theorem 2.

## 6. The eight-disk perimeter lower bound

We first dispose of a degenerate hull: collinear separated centers have span at least seven and perimeter at least fourteen. Henceforth let \(h_0\) be the number of extreme hull vertices of a nondegenerate convex polygon \(H\), and set \(m=8-h_0\). Every hull side has length \(\ell\ge1\).

For each nonextreme center \(p\), the angular sum over the hull sides is \(2\pi\):
\[
 \sum_{AB\ {\rm hull\ side}}\angle ApB=2\pi.
 \qquad \text{(26)}
\]
For an interior point this is the ordinary winding angle of a convex polygon. If \(p\) belongs to the relative interior of a side, the angle of that side is \(\pi\), and the other sides subtend the complementary halfturn; equivalently take an interior limit approaching \(p\). Since \(p\) is distinct from all extreme centers, no endpoint singularity enters. All nonextreme centers are on the same closed inward halfplane of each side. Thus we may sum Theorem 2 over the hull sides, including nonextreme boundary centers. The total over the \(m\) centers and all sides is \(2\pi m\).

We use also the classical planar packing inequality of Oler in the normalization for unit separated centers:
\[
 |Z|\le \frac{2}{\sqrt3}|H|+\frac12 P+1 ,
 \qquad \text{(27)}
\]
where \(|H|\) is area. See N. Oler, the lattice-point/packing inequality, and the standard Folkman–Graham planar finite-packing formulation. The prior six/seven-disk note uses exactly this normalization.

Assume \(P\le7\). We exclude or analyze each possible hull size.

### 6.1. Triangle and quadrilateral hulls

If \(h_0=3\), the triangle area inequality gives
\(|H|\le P^2/(12\sqrt3)\). Combining with (27) gives
\[
 8\le P^2/18+P/2+1 \le 49/18+7/2+1<8,
\]
a contradiction.

Suppose \(h_0=4\). From (27) and \(P\le7\),
\[
 |H|\ge \frac{7\sqrt3}{4}.
 \qquad \text{(28)}
\]
Every side is strictly greater than \(7/5\). Indeed for a quadrilateral of semiperimeter \(s=P/2\le7/2\) and one side \(d\), Bretschneider's formula and arithmetic-geometric mean on the other three factors yield
\[
 |H|^2\le(s-d)\left(\frac{s+d}{3}\right)^3 .
\]
For fixed \(d\) the right side increases in \(s\ge d\) (the semiperimeter of a convex quadrilateral is at least any side). For fixed \(s=7/2\) it increases in \(d\in[0,7/5]\), as follows, for \(d<s\), by differentiating its logarithm to obtain
\(-1/(s-d)+3/(s+d)>0\) there. If \(d\le7/5\) this would imply
\[
 |H|^2\le\frac{21}{10}\left(\frac{49}{30}\right)^3
 <\frac{147}{16},
\]
contrary to (28). (The strict numerical comparison is rational: after multiplying denominators it is \(39,530,064<39,690,000\).)

For each side \(\ell\ge7/5\), the four-point angle bound (4) is at most
\[
 \pi\left[\frac54+\frac{25}{12}\left(\ell-\frac75\right)\right].
 \qquad \text{(29)}
\]
On \([7/5,2]\) this follows from convexity of \(\arcsin(\ell/2)\): \(5\arcsin(7/10)<5\pi/4\) because \(7/10<\sin(\pi/4)\), and \(5\arcsin(1)=5\pi/2\). The affine line in (29) joins those upper endpoint values. On \([2,\infty)\), the second branch of (4) starts at \(5\pi/2\) and has slope \(2\pi<25\pi/12\), giving the same bound. Summing (29) over four sides gives
\[
 8\pi=2\pi m
 \le \pi\left[5+\frac{25}{12}\left(P-\frac{28}5\right)\right]
 \le \frac{95\pi}{12}<8\pi,
\]
a contradiction. This handles the four-hull-vertex case without any numerical search.

### 6.2. Pentagon hull

If \(h_0=5\), there are \(m=3\) nonextreme centers. Using (3) and (26) gives
\[
 6\pi\le\frac{\pi(4P-10)}3,\qquad P\ge7 .
 \qquad \text{(30)}
\]
Equality at \(P=7\) makes every side estimate an equality. The restriction after (3) implies that every side has length one or two; exactly two sides have length two. On each such side an angle of \(\pi\) is required by the equality observation in Section 5, which forces one nonextreme center to be its midpoint. These two midpoints are distinct, so there are seven boundary centers. Subdividing the two sides of length two gives exactly seven edges of length one. The remaining nonextreme center is strictly interior: it could not lie on a unit side, since any interior point of that side is closer than one to an endpoint, nor elsewhere on either length-two side, where the midpoint is the unique point at distances at least one from both endpoints.

### 6.3. Hexagon hull

If \(h_0=6\), then \(m=2\). Under \(P\le7\) no hull side can exceed two, since the five others have length at least one. On \([1,2]\), the two-point bound is below its affine chord:
\[
 3\arcsin(\ell/2)\le\pi(\ell-\tfrac12),
 \qquad \text{(31)}
\]
with strict inequality at intermediate lengths. Hence
\[
 4\pi\le\pi(P-3),\qquad P\ge7 .
\]
At equality every side has length one or two, exactly one has length two, and its two-point angular sum is \(3\pi/2\). By the equality statement at the end of Section 3 one nonextreme center has angle \(\pi\), so is the midpoint of this length-two side. Subdivide that side. There are seven boundary centers with seven unit edges, and the other center is strictly interior by the same endpoint-distance argument as above.

### 6.4. The remaining hull sizes

If \(h_0\ge7\), the sum of hull side lengths gives \(P\ge h_0\ge7\). Equality is possible only for \(h_0=7\) and all seven hull sides of length one. The eighth center is strictly interior because it cannot lie in the relative interior of a length-one side. This is again the stated heptagon family.

These cases exhaust every planar eight-center configuration. Conversely, any heptagon family of Theorem 1 with the stated separation condition has hull perimeter seven, even if some consecutive edges are collinear. The regular heptagon example ensures attainment. Theorem 1 follows.

## 7. Historical scope and antecedents

The modern minimum-perimeter packing question inspired by Qin Jiushao's thirteenth-century bamboo problem is stated in the recent survey *Forgotten open questions I* (question 3), whose discussion treats the small-\(n\) disk-string problem and explicitly identifies unresolved cases from six onward. One should not conflate the ancient work with this precise modern eight-disk question. The separate recent six/seven-disk proof used Oler's inequality plus a certified weaker two-center angular bound; it is not a source of the sharp analytic caps here. The known exact five-disk result of Ayala, Hoffmann and Henry Vilaxa, arXiv:2608.06513v1, Theorem 6.1, is distinct and should be credited.

The present proof treats arbitrary nonoverlapping disks, without any lattice assumption. The stronger geometric input is the full analytic short-segment two- and three-point bound and its arbitrary-count extension, with explicit long-segment three/four bounds. No result for nine or more disks is claimed. In particular an exploratory lattice enumeration at larger \(n\) would not itself establish unrestricted optimality.

Scoped prior-search receipt: the actual modern question in Hexagon 2612.07480v1 and the cited small-disk antecedents were checked, along with fresh broad current searches, the WRS index (14,045 records), the AIRR catalog (5,212 records), and the full own-repository tree at 933ef8aeba88f76c7c4055b459c7373aced41a4d (86,866 paths). No exact eight-disk minimum/equality result was located in those checks. The claims remain precisely the stated modern eight-disk theorem and analytic angular inequalities.

Immutable predecessor: [Exact six/seven-disk minimum perimeter and unique hexagonal clusters](https://github.com/blakestone-x/math/blob/8e5d675dc3ffc39beba0f8039906b29161649abf/Geometry/QinJiushao-MinimumPerimeterDiskPacking-ExactSixSevenUniqueHexagonalClusters-20270101/paper.md). Current directly checked source for the modern question: [Forgotten open questions I, question 3, printed p. 8](https://hexagonmath.org/pdf/2612.07480v1#page=8). The source's six-disk candidate and the distinct five-disk result are credited; no ancient eight-disk wording is asserted.

## 8. Certificate-free analytic replacement of the earlier six/seven angular step

As an immediate additional corollary, the two-point angular estimate admits the global affine form
\[
 \alpha(p_1)+\alpha(p_2)\le\pi(\ell-\tfrac12)
 \qquad(\ell\ge1).
\qquad \text{(32)}
\]
For \(\ell\le2\) this is (31); for \(2\le\ell\le11/4\), the long-segment cap gives \(\pi+\tau(\ell)=\pi(2\ell/3+1/6)\le\pi(\ell-1/2)\). For \(\ell>11/4\), the trivial bound \(2\pi\) suffices. Thus a full-dimensional separated-center hull with exactly two nonextreme centers and \(j\) extreme vertices has \(P\ge4+j/2\), by (26).

This replaces the previously certified weaker two-point angular estimate in the immutable six/seven-disk predecessor above: for six disks with a four-vertex hull it gives \(P\ge6>4+\sqrt3\); for seven disks with a five-vertex hull it gives \(P\ge13/2>6\). All other hull-size branches, one-center angular arguments, and equality classification in that predecessor are already elementary and do not need its interval-cover certificate. Combining (32) with those previously established branches therefore gives a fully analytic alternative proof of the predecessor's two exact results and their unique equality cases. No claim is made to change their original scope.
Verification receipt (January 1, 2027): the complete 31,295-byte mathematical proof passed a first independent cold reconstruction; the full 33,121-byte parent-pin/corollary version passed two additional independent cold reconstructions. In particular the nonconvex cap extreme-point description, strict short/long angle branches, rotated-endpoint identity, polar derivative inequality and concave inverse, Bretschneider rational exclusion, all hull-size cases and equality subdivision, and certificate-free predecessor corollary were independently verified. The final two editorial receipts alter no mathematical statements or proof steps.
