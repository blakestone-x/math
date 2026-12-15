# Rigidity at the shortest-pair eccentricity threshold (3170)

**Abstract.** Consider the endpoints of a planar shortest-pair graph whose squared eccentricity is at least \(\Delta^2-\Delta d+d^2\), including equality. A degree of at least three in the induced graph forces an equilateral diameter triangle, with two prescribed points cutting off an equilateral corner of side \(d\). The graph has at most three more edges than vertices, sharply. Without a diameter triangle it has maximum degree two. In particular a counterexample to two rare distances needs a shortest-pair endpoint **strictly below** the threshold.

Let \(S\) be a finite set of distinct planar sites, \(\Delta\) its diameter and \(d\) its shortest distance, with \(0<d<\Delta\). Define
\[
 E(x)=\max_{p\in S}|x-p|,\qquad
 H=\{x\in S:E(x)^2\ge\Delta^2-\Delta d+d^2\}.
\]
Let \(G\) join pairs in \(H\) at distance \(d\). This is the induced graph on \(H\), using the **original** minimum and eccentricities.

**Theorem.** If \(y\in H\) has degree at least three in \(G\), then \(d\le\Delta/2\) and there are sites \(u,w,t\) forming an equilateral triangle of side \(\Delta\), and a site \(x\in H\), such that
\[
          x=(1-\varepsilon)u+\varepsilon w,\qquad
          y=(1-\varepsilon)u+\varepsilon t,\qquad
          \varepsilon=d/\Delta .
\]
Both \(x,y\) have squared eccentricity exactly \(\Delta^2-\Delta d+d^2\). In particular if there is no such diameter triangle, \(G\) has maximum degree at most two. In general
\[
 e(G)\le
 \begin{cases}
 |H| & d>\Delta/2,\\
 |H|+1 & \Delta/3<d<\Delta/2,\\
 |H|+3 & \text{otherwise}.
 \end{cases}
\]
The additive constant three is attained at \(d/\Delta=1/2\) and \(1/3\).

**Rarity corollary.** For \(|S|\ge5\), if every endpoint of a shortest pair belongs to \(H\), then two distinct distances are each realized on at most \(|S|\) unordered pairs. Thus a failure forces a shortest-pair endpoint \(x\) with
\[
                            E(x)^2<\Delta^2-\Delta d+d^2 .
\]
If every shortest-pair endpoint meets a top-two distance and the second largest realized length is normalized to one, a failure necessarily has \(d(\Delta-d)<\Delta^2-1\).

This extends the strict test in [3168][3168] to a rigidity statement at equality. The splitting of a neighborhood by a farthest direction was motivated by [Cinna Davis’s shorter-pair argument][davis]. The proof of rigidity below is self-contained. It does not assume that any particular second length is realized at an endpoint.

## 1. Choosing a collision and an orientation

Rescale to \(\Delta=1\) and keep \(d\) for the normalized minimum. Write \(b=1-d+d^2\). Fix \(y\in H\) of degree at least three, take any farthest site \(w\) from \(y\), and write \(W=E(y)\). For any \(d\)-neighbor \(u\) of \(y\),
\[
    \cos\angle wyu\ge\frac{W^2+d^2-1}{2Wd}\ge\frac{d-1/2}{W}.
\]
Since \(W^2\ge b>\max\{d^2,(1-d)^2,(2d-1)^2\}\), the cone half-angle \(\beta=\arccos((d-1/2)/W)\) lies strictly between \(\pi/3\) and \(2\pi/3\). In particular there is no backward-ray neighbor.

If two neighbors in \(G\) lie on one **open** side of \(yw\), choose any such pair \(x,u\), with \(x\) closer in angle to the ray \(yw\). Otherwise the three or more neighbors must be precisely a forward-ray neighbor \(x\) and one neighbor on each open side. Take a farthest point \(t\) of \(x\); in this second case choose \(u\) on a side opposite to \(t\) across the line \(yw\), with either choice allowed if \(t\) lies on the line. In the first case \(t\) is any farthest point of \(x\).

Let \(\theta,\theta+\lambda\) be the angles of \(x,u\) from \(yw\). We have \(\lambda\ge\pi/3\) by \(|xu|\ge d\), and \(\theta+\lambda\le\beta\). Set
\[
 v_*=\beta-\pi/3,\qquad \delta=(\pi-\lambda)/2,\qquad T=E(x).
\]
Thus \(0\le\theta\le v_*\), \(v_*-\theta\ge\lambda-\pi/3\), \(0<\delta\le\pi/3\), and \(T^2\ge b\). Translate, rotate and reflect to take
\[
  x=(0,0),\qquad y=(d,0),\qquad
  w=(d-W\cos\theta,W\sin\theta),\qquad
  u=(d-d\cos\lambda,-d\sin\lambda).
\]
The argument of \(u\) is \(-\delta\). In the forward-ray case \(\theta=0\), the choice of \(u\) gives \(t\) nonnegative second coordinate. We will rule out that case, rather than silently assigning a forward neighbor to a convenient side after choosing the axes.

## 2. The first angular estimate

For \(0\le v\le v_*\) define
\[
          r(v)=|We^{\mathrm i v}-d|,\qquad f(v)=\arg(We^{\mathrm i v}-d).
\]
Writing \(L=\sqrt{W^2-(d-1/2)^2}\ge\sqrt3/2\), we have
\[
 \begin{aligned}
 W\cos v&\ge W\cos v_*=(d-1/2)/2+(\sqrt3/2)L
                               \ge(1+d)/2>d,\\
 W\sin(\pi/3-v_*)&=(\sqrt3/2)(d-1/2)+L/2\ge (\sqrt3/2)d .
 \end{aligned}
\]
Thus the real part in \(f\) is positive, and the vector at \(v_*\) lies on or below the ray of argument \(\pi/3\). In particular \(f(v_*)\le\pi/3\), with equality exactly when \(W^2=b\). Since
\[
       f'(v)=\frac{W(W-d\cos v)}{r(v)^2}
             =\frac12+\frac{W^2-d^2}{2r(v)^2}>1 ,
\]
we obtain
\[
          0\le f(\theta)\le\pi/3-(v_*-\theta)
                       \le 2\pi/3-\lambda\le\delta .                 \tag{1}
\]
Equality \(f(\theta)=\delta\) forces \(W^2=b,\ \theta=v_*,\ \lambda=\pi/3\). This is the only possible equality case, since the derivative is strictly above one, and the final comparison uses \(\lambda\ge\pi/3\).

## 3. The second angular estimate

Write \(r=r(\theta)=|xw|\). Since \(W>d\), \(x\ne w\), and \(d\le r\le T\). Put
\[
 B=C(d),\qquad C(l)=\arccos\frac{T^2+l^2-1}{2Tl}\quad(d\le l\le T),
 \qquad B_y=\arccos\frac{T^2+d^2-W^2}{2Td}.
\]
These angles are defined by \(T+d>1,\ T\le1,\ |yt|\le W\le1\). The cosine rule gives \(B_y\le B<2\pi/3\) as in §1. Every site at distance \(l\ge d\) from \(x\) makes angle at most \(C(l)\le B\) with the ray \(xt\), since \((T^2+l^2-1)/l\) is increasing. Let \(\xi\in[-\pi,\pi]\) be the argument of \(t\). Then \(|\xi|\le B_y\), and \(\xi\ge0\) if \(\theta=0\) in the chosen collision.

First, \(B_y+C(r)\le\pi\), strictly if \(W<1\). In fact
\[
 2T\big(\cos B_y+\cos C(r)\big)
   =\frac{(d+r)(dr+T^2-1)}{dr}+\frac{1-W^2}{d}.
\]
The first term is at least \((d+r)(r-1+d)/r\ge-2(1-W)\), using \(r\ge W-d,\ r\ge d\). The second is at least \(2(1-W)\), strictly if \(W<1\), since \(1+W>2d\).

Second,
\[
                     f(\theta)+C(r)\le\pi-B+\delta,                 \tag{2}
\]
with equality only if \(f(\theta)=\delta,\ r=1-d,\ T^2=b\). For \(r\ge1-d\), this follows from (1) and \(B+C(r)\le\pi\): the latter results from \(dr+T^2\ge1\) by the same cosine sum, with equality only when \(r=1-d\) and \(T^2=b\).

We verify strictness for \(r<1-d\). Necessarily \(d<1/2\). The endpoint satisfies
\[
   r(v_*)^2=W^2+d/2-\sqrt3\,d\sqrt{W^2-(d-1/2)^2}\ge(1-d)^2 .
\]
The expression is \((1-d)^2\) at \(W^2=b\), and its derivative in \(W^2\) is at least \(1-d>0\) above that value. Therefore \(\theta<v_*\).

For \(\theta\le v\le v_*\), let \(l=r(v)\). It increases, and
\[
                d\le r\le l,\qquad
                l^2\le W^2-d\le1-d<T^2
\]
by the first cosine bound in §2. Thus \(\pi/3\le C(l)\le B<2\pi/3\) since \(\cos C(l)\le l/(2T)\). Using \(r'(v)=d\sin f(v)\),
\[
 \frac{d}{dv}\big(f(v)+C(r(v))\big)
   =\frac12+
     \frac{W^2-d^2-d\sin f(v)(l^2+1-T^2)/(T\sin C(l))}{2l^2}
   >\frac12.
\]
Indeed \(W^2-d^2\ge1-d,\ l^2+1-T^2\le1-d^2\), and
\(\sin f(v)\le\sqrt3/2\le\sin C(l)\). Also \(d(1+d)<3/4<\sqrt3/2\le T\), so \(d(1-d^2)/T<1-d\).
At \(v_*\) we have \(B+C(r(v_*))\le\pi\) and \(f(v_*)\le\pi/3\). Integrating backwards now gives
\[
       f(\theta)+C(r)<\pi-B+\pi/3-(v_*-\theta)/2\le\pi-B+\delta .
\]
This proves (2), with equality restricted as claimed.

## 4. Equality reconstructs the diameter triangle

The argument of \(w\) is \(\pi-f(\theta)\). The real difference
\[
                         \pi-f(\theta)-\xi
\]
is positive, since \(f(\theta)\le\pi/3\) and \(\xi\le B<2\pi/3\). If \(\theta>0\), it is strictly less than \(\pi+B_y\le2\pi-C(r)\). If \(\theta=0\), it is at most \(\pi<2\pi-C(r)\) by the choice of sign of \(\xi\). The smaller circular angle is at most \(C(r)\). Therefore the wrapped alternative is impossible, and (2) yields
\[
               \xi\ge\pi-f(\theta)-C(r)\ge B-\delta .
\]
But \(0<B\le\xi+\delta<\pi\), and \(\xi+\delta\) is the angle between \(xu\) and \(xt\), hence at most \(B\). Both inequalities are equalities.

By (1) and (2),
\[
  W^2=T^2=b,\quad \lambda=\delta=\pi/3,\quad
  \theta=v_*>0,\quad r=1-d,\quad \xi=B-\pi/3=\theta .
\]
In the last equation \(B=\beta\) follows from \(W^2=T^2=b\). In particular the forward-ray case with no open-side pair cannot have arisen. Since \(r\ge d\), \(d\le1/2\). Substitution gives
\[
 u=(d/2,-\sqrt3\,d/2),\quad
 w=((d-1)/2,\sqrt3(1-d)/2),\quad
 t=((d+1)/2,\sqrt3(1-d)/2).
\]
These form an equilateral diameter triangle. Moreover \(x=(1-d)u+dw\) and \(y=(1-d)u+dt\), proving the reconstruction.

For later counting, observe that for this center \(W=\sqrt b<1\). Hence \(B_y+C(r)<\pi\) strictly for any further same-side pair of its neighbors in \(G\) (using the corresponding \(T,r\) for that pair). The wrap is then impossible even without choosing a sign in the forward case. Thus **every** pair on one closed side must satisfy the same reconstruction, in particular \(\theta>0\) and \(\lambda=\pi/3\). No forward neighbor can coexist with another, and no open side can contain three neighbors: their pairwise angle differences could not all equal \(\pi/3\). The degree is at most four.

## 5. Uniqueness, counting and sharpness

The equilateral diameter triangle, when present, is unique. Indeed all sites lie in the intersection \(K\) of the three closed unit disks centered at the corners. A boundary point not a corner lies on the open minor arc between two corners centered at the third: the unit-circle condition about one corner and the two other disk conditions give exactly the angle interval between the two rays. Translate that third corner to the origin and write the others as \(A,B\). Such an arc point is \(P=\alpha A+\gamma B\) with \(\alpha,\gamma>0\) and \(\alpha+\gamma>1\), the strict inequality following from \(|P|=|A|=|B|=1\) and distinct directions. For any \(Q\in K\setminus\{0\}\),
\[
          2Q\cdot A,\ 2Q\cdot B\ge |Q|^2,\qquad
          2Q\cdot P>|Q|^2 ,
\]
so \(|P-Q|<1\). Thus such a point has at most one diameter mate. Every corner is within distance one of every point of \(K\). If \(P\) is interior and \(Q\ne P\) is in \(K\), extend the ray from \(Q\) through \(P\) to a boundary point \(P'\). Then \(|P-Q|<|P'-Q|\le1\). Hence only the three original corners can belong to any diameter triangle.

For \(d<1/2\), every degree-at-least-three vertex lies at one of at most six positions, at distance \(d\) from a corner along an incident side. Each such position determines a **unique** corner at distance \(d\): the other endpoint is at \(1-d>d\) and the opposite corner at \(\sqrt b>d\). In the reconstruction that uniquely determined corner is the outer angular neighbor \(u\). A vertex of degree four would have two neighbors on each open side, so two distinct outer neighbors, impossible. Thus at most six vertices have degree three, none higher.

If \(1/3<d<1/2\), even two different corners cannot both support such a reconstruction. Each requires both cut points at distance \(d\) along its two incident sides; on the side joining the two corners these distinct points would be at distance \(1-2d<d\). Thus there are at most two degree-three sites. For \(d=1/2\) the only possible exceptional positions are the three midpoints, with degree at most four. For \(d>1/2\) there are none. Summing degrees in \(G\) proves all three bounds, with no assumption on sites outside \(H\).

For the two sharp examples subdivide each side of an equilateral triangle of side one into \(k=2\) or \(3\) equal segments and take all boundary subdivision sites, including the corners. The shortest length is \(1/k\): in the triangular lattice of this spacing nonzero squared lengths are positive integers times \(1/k^2\). The diameter is one, and every noncorner site has distance \(\sqrt{1-1/k+1/k^2}\) to the opposite corner. Thus all \(3k\) sites are in \(H\). The \(3k\) boundary segments and the three cross-corner chords give at least \(3k+3\) shortest pairs, attaining the upper bound.

## 6. Application to rare distances

Now assume \(|S|\ge5\) and every shortest-pair endpoint lies in \(H\). If there is no equilateral diameter triangle, \(G\) has maximum degree at most two. It contains **all** shortest edges, hence the minimum occurs on at most \(|H|\le|S|\) pairs. The diameter is rare by the usual planar diameter bound (a projection proof is included in [3168, §4][3168]). These are different lengths.

If there is an equilateral diameter triangle, the theorem of [1985][1985] applies directly to the original set: it requires only at least five distinct planar sites and the three pairwise diameter distances, allowing all other sites. Equivalently [2199, §2][2199] covers every cyclic diameter graph at these orders. This gives two rare lengths, **not** necessarily the shortest and largest, as illustrated by the sharp examples. No appeal to a forest theorem on a restricted set is needed.

For a failure there must therefore be a shortest-pair endpoint with \(E(x)^2<\Delta^2-\Delta d+d^2\) in the original units. If every such endpoint meets a top-two distance, then \(E(x)\ge1\) after normalizing the second largest length to one. Rearranging gives the asserted strict inequality. \(\square\)

**Scope and attribution.** This is a sufficient condition for two rare distances, not a solution for configurations with a low-eccentricity shortest-pair endpoint. The minimum graph and all high-site degrees are evaluated in the original set. The [Davis argument][davis] is cited for context, not imported as a proof step. [Immutable repository statements and hashes](antecedents.tsv).

[davis]: https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/shorter-pair/
[1985]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/equilateral-diameter-triangle-classification-1985/theorem.md
[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[3168]: https://github.com/blakestone-x/math/blob/664706a5ddd305a0ce0f24abab9e10e2850bc6a5/Erdos-132-convex-lattice/eccentricity-shortest-graph-3168/theorem.md
