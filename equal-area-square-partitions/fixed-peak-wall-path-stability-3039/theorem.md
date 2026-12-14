# Fixed peak and signed area for a rectifiable path returning to a wall (3039)

## Abstract

With free endpoints on a line, prescribe a rectifiable path's maximum absolute distance from the line and its signed area integral. A unit-vector comparison gives the exact minimum length and an integral identity for the excess. The extremal path changes from two circular arcs to two quadrants separated by a level segment. For paths staying on one side of the line, a uniform comparison with the extremal parametrization has square-root order in the length excess. The order is optimal already for one fixed lens. For paths crossing the line the same estimate holds without a plateau; in general we determine the growth order of the required constant in the relative plateau length.

The reflected lens and stadium shapes have classical precedents. For related convex-set results of Favard and Bonnesen, see [Campi, §§1–2][campi]. No historical priority or partition classification is asserted. The proof below is elementary and does not require a convexity, simplicity or regular-network theorem.

## 1. The free-endpoint problem

Use coordinates with wall \(y=0\). A rectifiable parametrized path has endpoints on that wall; their positions are free and may coincide. Take its arclength representative \((X(s),Y(s))\) on \([0,\ell]\), ignoring stationary waits. For nonconstant paths \(X'^2+Y'^2=1\) almost everywhere. Allow self-intersections, retracing, intermediate wall contacts and either or both sides of the wall. Prescribe
\[
             H=\max |Y|,\qquad A=\int_0^\ell Y X'\,ds,\qquad c=|A|.
\]
This convention fixes the sign; a horizontal reflection \(X\mapsto-X\) changes \(A\) to \(-A\). For a simple one-sided arc meeting the wall only at distinct endpoints, \(c\) is the enclosed area upon closing along the wall, by the usual Green formula. In general the integral is the definition and may include cancellation. All equalities and distances below use the traversed path, not just its image.

**Theorem 1.** Suppose \(H>0,\ c>0\). Define \(\theta,\tau\), a single arc length \(a\), and a horizontal length \(b\) as follows.

* If \(0<c/H^2\le\pi/2\), there is a unique \(0<\theta\le\pi/2\) with
  \[
         \frac{\theta-\sin\theta\cos\theta}{\sin^2\theta}
                      =\frac c{H^2}.
  \]
  Set \(\tau=H/\sin\theta,\ a=\tau\theta,\ b=0\).
* If \(c/H^2\ge\pi/2\), set \(\theta=\pi/2,\ \tau=H,\ a=\pi H/2,\ b=c/H-\pi H/2\).

The two rules give the same answer at the tie. The minimum is
\[
                \ell_* = 2a+b .                                    \tag{1}
\]
For positive \(A\) a model above the wall, starting at zero and ending to its right, is given in arclength by
\[
 Y_*(s)=\tau\sin\!\left(\frac{\min\{s,\ell_*-s,a\}}{\tau}\right),
 \qquad
 X_*(s)=\int_0^s Y_*(t)/\tau\,dt .                                 \tag{2}
\]
It consists of two radius-\(\tau\) arcs, each turning through \(\theta\) in magnitude, separated only when \(b>0\) by a horizontal segment at the peak. Its endpoint separation is \(2\tau(1-\cos\theta)+b>0\). These are all minimizers, up to horizontal translation and coordinate reflections chosen to produce the prescribed sign of \(A\). In particular, one may use either half-plane but an equality path cannot use both.

For \(H>0,c=0\) the minimum is \(2H\), given only by a perpendicular path out to distance \(H\) and retraced back. If distinct but still free endpoints are required, this value is an unattained infimum in this zero-integral case: append an arbitrarily short wall segment to the retracing path. The positive-\(c\) extremals already have distinct endpoints. If \(H=0\), only \(A=0\) is possible, the minimum is zero and only a constant path attains it; with distinct free endpoints the infimum is again zero and unattained. These assertions do not address endpoints at a fixed separation.

**Theorem 2 (stability).** Assume \(H>0,\ c>0\). Write
\[
                         D=\ell-\ell_*,\qquad \eta=\sqrt{2\ell D}.
\]
Choose any point at absolute height \(H\). Reflect coordinates as needed so the chosen height is \(+H\) and \(A>0\), and translate horizontally to \(X(0)=0\). There is a continuous nondecreasing surjection
\(\phi:[0,\ell]\to[0,\ell_*]\) such that
\[
 \sup_{0\le s\le\ell}
 \big|(X(s),Y(s))-(X_*(\phi(s)),Y_*(\phi(s)))\big|
                           \le K\eta                               \tag{3}
\]
in Euclidean norm. The following constants suffice:

* \(K=12\) if the path is in one closed half-plane bounded by the wall, **or** if \(b=0\).
* \(K=30\) whenever \(D<H/2\), even with wall crossings and a plateau.
* \(K=30\sqrt{1+b/H}\) always.

The constants are not claimed optimal. The order in \(D\) cannot be improved to little-oh of \(\sqrt D\) even for some fixed \(H,c\). In the unrestricted signed class the growth order \(\sqrt{1+b/H}\) as \(b/H\to\infty\) cannot be improved uniformly over all deficits.

## 2. An exact tangent comparison

Until §4 no one-sided assumption is made. For \(H>0\), choose any \(s_0\) with \(|Y(s_0)|=H\). Reflect in the wall if necessary so \(Y(s_0)=H\), and reflect horizontally if necessary so the area integral equals \(c\). Put \(\epsilon=+1\) before \(s_0\) and \(-1\) after it. For any finite \(\tau\ge H\) set
\[
                 f(t)=\sqrt{1-t^2/\tau^2},\qquad -H\le t\le H.
\]
The field \((Y/\tau,\epsilon f(Y))\) is a unit vector almost everywhere. Expanding a squared norm and integrating gives
\[
 \ell-\frac c\tau-2\int_0^H f(t)\,dt
      =\frac12\int_0^\ell
       \left[(X'-Y/\tau)^2+(Y'-\epsilon f(Y))^2\right]ds.           \tag{4}
\]
In fact the integral of \(\epsilon f(Y)Y'\) equals \(2\int_0^H f\) by applying a primitive on the two subintervals. No monotonicity of \(Y\) is needed, including at \(\tau=H\), where \(f\) is still continuous. The limiting field at \(\tau=\infty\) is \((0,\epsilon)\), giving the same identity with left side \(\ell-2H\).

For finite \(\tau\) put \(z=H/\tau=\sin\theta\). Then
\[
 2\int_0^H f(t)\,dt=\tau(\theta+\sin\theta\cos\theta).
\]
The function
\[
 F(z)=\frac{\arcsin z-z\sqrt{1-z^2}}{z^2},\qquad 0<z\le1,
\]
increases from limit zero to \(\pi/2\). Indeed its numerator is the integral from zero to \(z\) of \(2t^2/\sqrt{1-t^2}\), and \(F'(z)=2(z/\sqrt{1-z^2}-\arcsin z)/z^3>0\) in the open interval, by strict increase of the integrand defining the inverse sine. This proves uniqueness in Theorem 1. The derivative in \(\tau>H\) of the lower bound \(c/\tau+2\int_0^H f\) is \(z^2(F(z)-c/H^2)\). Consequently the indicated finite \(\tau\) maximizes the bound for \(c>0\), either in the interior or at \(\tau=H\); when \(c=0\) the supremum is the infinite-\(\tau\) limit.

With the chosen positive-area parameters, the lower bound is exactly \(2a+b\), so the left side of (4) is \(D\). The model (2) is unit speed since \(b=0\) or \(H/\tau=1\), and it has
\[
      \int Y_* X_*'\,ds=\frac1\tau\int Y_*^2\,ds
           =\tau^2(\theta-\sin\theta\cos\theta)+Hb=c .
\]
It attains the bound. Conversely, vanishing of the right side in (4) gives \(X'=Y/\tau,\ Y'=\epsilon f(Y)\) almost everywhere. The height increases weakly to the peak and then decreases weakly, so it is nonnegative. Before its first hit of \(H\), differentiating \(\tau\arcsin(Y/\tau)\) gives derivative one. This is legitimate on each compact subinterval before that hit and gives first hitting time \(a\) by continuity, even at \(\tau=H\). Reversing time gives last hitting time \(\ell_*-a\). Between them the height is \(H\); a positive interval there is possible only for \(\tau=H\). Integrating \(X'\) now gives (2) up to horizontal translation. This proves uniqueness in the stated coordinates, including \(c/H^2=\pi/2\) where the plateau has zero length. In the case \(H>0,c=0\), equality in the limiting identity forces \(X'=0,\ Y'=\epsilon\), giving exactly the out-and-back path. The \(H=0\) assertions are immediate.

## 3. A sharp peak credit

For \(0\le\lambda<2\), put \(\theta=\arccos(\lambda/2)\). For every path of Theorem 1, still allowing both sides,
\[
 \ell-\lambda H\ \ge\
                  2\sqrt{(\theta-\sin\theta\cos\theta)c}.          \tag{5}
\]
Use (4) at \(\tau=H/\sin\theta\) and subtract \(\lambda H\), then apply the arithmetic-geometric mean to
\(c/\tau+\tau(\theta-\sin\theta\cos\theta)\).
For \(H,c>0\) the coefficient is sharp: equality holds precisely for the two arcs of (2) with this \(\theta\), zero plateau and \(c=\tau^2(\theta-\sin\theta\cos\theta)\), up to the stated choices of coordinates. The case \(\lambda=0\) gives a semicircle. In particular
\[
                         \ell-H\ge\sqrt{(4\pi/3-\sqrt3)c}.          \tag{6}
\]
If \(c=0<H\) inequality (5) is strict; if \(H=0\) equality requires the constant path. For \(\lambda\ge2\) no positive coefficient of \(\sqrt c\) works for the signed cost \(\ell-\lambda H\). Take a triangular path of height one and base \(w\downarrow0\), so \(c=w/2,\ \ell=2\sqrt{1+w^2/4}\).

## 4. Comparison of the parametrizations

Use the normalization of Theorem 2 and call the chosen peak time \(s_0\). Let \(e_x=X'-Y/\tau,\ e_y=Y'-\epsilon f(Y)\). By (4),
\[
                 \int_0^\ell(e_x^2+e_y^2)\,ds=2D.
\]
Each error has integral of its absolute value at most \(\eta\) by Cauchy. Define
\[
  R(t)=\tau\sin(\min\{t,a\}/\tau),\qquad
  Z(s)=R(\min\{s,\ell-s\}).
\]
Put \(\kappa=1\) for paths with \(Y\ge0\), and \(\kappa=2\) otherwise. We claim
\[
                      |Y(s)-Z(s)|\le\kappa\eta.                    \tag{7}
\]

First consider \([0,s_0]\), where \(Y'=f(Y)+e_y\). Put \(E(s)=\int_0^s |e_y|\), so \(Y(s)\ge-E(s)\). As \(R'=f(R)\) up to time \(a\) and \(R=H\) afterwards, one has \(R'\le f(R)\) almost everywhere. Wherever \(R-Y>\kappa E\), necessarily \(R>|Y|\): this is immediate if \(Y\ge0\), and follows from \(Y\ge-E\) and \(\kappa=2\) otherwise. There \(f(R)\le f(Y)\), giving
\((R-Y-\kappa E)'\le0\) almost everywhere on its positive set. The expression starts at zero, so is nonpositive by absolute continuity, considering each open interval of positivity. Conversely wherever \(Y-R>E\) one has \(R<H\), and \(f(Y)\le f(R)=R'\). Thus \(Y-R\le E\) by the same argument. We have proved \(|Y(s)-R(s)|\le\kappa\eta\) on \([0,s_0]\). Reversing time gives \(|Y(s)-R(\ell-s)|\le\kappa\eta\) on \([s_0,\ell]\). No division by \(f\) occurs.

On the first interval \(Z\le R(s)\), so \(Y\ge Z-\kappa\eta\). For the converse, if \(Z<R(s)\) then \(Z=R(\ell-s)\ge R(\ell-s_0)\ge H-\kappa\eta\) by the reversed estimate at the peak, whence \(Y\le Z+\kappa\eta\). The second interval is symmetric. This proves (7).

Define \(\phi(s)=s\) on \([0,a]\), \(\phi(s)=s-D\) on \([\ell-a,\ell]\), and interpolate linearly between these endpoint values on \(J=[a,\ell-a]\). If \(J\) has length zero the endpoint rules coincide. This is a continuous nondecreasing surjection since \(|J|=b+D\), and \(Z=Y_*\circ\phi\). Put \(X_0(s)=\int_0^s Z(t)/\tau\,dt\). On the middle interval \(Z=H\), and the corresponding model interval has length \(b\), so
\[
                |X_0-X_*\circ\phi|\le D.                          \tag{8}
\]
Indeed the horizontal speed of the model there, when \(b>0\), is \(H/\tau=1\); when \(b=0\) the comparison is to a point. The outer intervals have precisely matching horizontal increments.

It follows that
\[
 |X-X_*\circ\phi|\le\eta+D+\int_0^\ell |Y-Z|/\tau .
\]
The two outer intervals together have length \(2a\le\pi\tau\), so their contribution is at most \(\kappa\pi\eta\). If \(b=0\), the middle interval has length \(D\) and contributes at most \(2D\) since \(|Y|\le H\le\tau\). Thus for \(b=0\) the horizontal error is at most \((4+2\pi)\eta\) since \(D\le\eta\), and \((4+2\pi)^2+4<12^2\) proves the stated Euclidean estimate by (7).

### The long middle interval

If \(b>0\), then \(\tau=H\) and the length of \(J\) might be large. On \(J\),
\[
       f(Y)^2\le 2\epsilon f(Y)Y'+e_y^2 ,
\]
since the difference is exactly \(Y'^2\). For \(P(t)=\int_0^t f\), the integral of \(\epsilon f(Y)Y'\) on \(J\) is at most \(2\kappa\eta\): if the peak time belongs to \(J\), this integral equals
\[
        (P(H)-P(Y(a)))+(P(H)-P(Y(\ell-a))),
\]
and each term is at most \(\kappa\eta\) by (7) and \(0\le f\le1\). Otherwise it is a signed difference of the same two endpoint values and is at most \(\kappa\eta\). Hence
\[
                        \int_J f(Y)^2\le 4\kappa\eta+2D.           \tag{9}
\]

If \(Y\ge0\) then \(|Y-Z|/\tau=1-Y/H\le f(Y)^2\) on \(J\). We obtain
\[
       |X-X_*\circ\phi|\le(5+\pi)\eta+3D .
\]
This and (7) give (3) with \(K=12\) since \((8+\pi)^2+1<12^2\).

For unrestricted signs and \(D<H/2\), in fact \(Y>-H/2\). On the first interval \([0,s_0]\) use
\[
              e_y^2=(Y'+f(Y))^2-4 f(Y)Y'
\]
to see \(D\ge-2P(Y(s))\) there by integration up to \(s\); use the reversed argument on the second interval. Reaching \(-H/2\) would therefore give \(D\ge 2\int_0^{H/2} f\ge\sqrt3 H/2\). Thus \(1-Y/H\le 2 f(Y)^2\) on \(J\). By (9) the middle contribution is at most \(16\eta+4D\), and the horizontal error at most \((17+2\pi)\eta+5D\). Now \((22+2\pi)^2+4<30^2\) gives (3).

Finally, for \(b>0,\ D\ge H/2\), the two paths start at the same point and each has length at most \(\ell\). Their distance at any matched times is at most
\[
       2\ell=\sqrt{2\ell/D}\,\eta
            \le\sqrt{2+4\pi+4b/H}\,\eta
            \le30\sqrt{1+b/H}\,\eta
\]
since \(\ell_*=\pi H+b\). This completes Theorem 2.

## 5. Optimal order and a boundary of the stability statement

Fix \(H=1,\ \theta=\pi/4,\ \tau=\sqrt2\), so \(c=\pi/2-1\) and the model has no plateau. Shear this lens path to \((X_*+\varepsilon Y_*,Y_*)\) for \(0<|\varepsilon|<1\), and reparametrize by arclength. Height and signed area are unchanged because the integral of \(Y_*Y_*'\) vanishes. Its excess satisfies
\[
      0<D\le \tfrac12\varepsilon^2\ell_* .
\]
Strictness follows from uniqueness. The upper bound follows from \(\sqrt{1+t}\le1+t/2\) in the speed integral and \(\int X_*'Y_*'=\int Y_*Y_*'/\tau=0\). If the uniform error to any horizontally translated model above the wall in the normalized orientation is \(d_0\), the starting point forces the translation to have magnitude at most \(d_0\). At the sheared peak the compared model point has height at least \(1-d_0\); its abscissa differs from its own peak's by at most \(d_0\), because \(|dX_*/dY_*|\le1\) along either arc. The actual peak has moved horizontally by \(\varepsilon\), giving \(|\varepsilon|\le3d_0\). This rules out a uniform little-oh improvement at these fixed data.

In contrast, no constant in (3) independent of \(b/H\) works for **all** signed paths crossing the wall. For integers \(n\ge1\) take the polyline through
\[
                  (0,0),(0,-1),(-n,-1),(-n,1),(1,1),(1,0).
\]
Then \(H=1,\ c=2n+1,\ \ell=2n+5,\ D=4-\pi/2\). The endpoints have separation one but every minimizing model has separation \(2+2n+1-\pi/2\). Comparing endpoints alone forces uniform error at least half the difference, of order \(n\), whereas \(\sqrt{\ell D}\) grows only on the order of \(\sqrt n\). Here \(1+b/H=2n+2-\pi/2\), so a coefficient of order at least \(\sqrt{1+b/H}\) is necessary along this sequence. This does not contradict the exact signed identity (4).

## References and scope

* [S. Campi, *Three-dimensional Bonnesen type inequalities*][campi], Le Matematiche 60 (2005), 425–431, particularly the discussion of classical planar convex bodies in §§1–2. Reflecting the one-sided minimizing models across the wall gives symmetric lenses or stadia; this is context, not an input to the proof for general parametrized paths.
* [B. D. Craven, *A note on Green's theorem*][craven], theorem on p. 289, for the usual area interpretation of the rectifiable Jordan case. The signed formulation uses only one-dimensional integration.

The proof is analytic. The optional standard-library checker verifies elementary coefficient identities and the numerical margin in (3), not the path classification or the stability argument. Run `python3 -IB verify.py | diff -u replay.txt -`.

[campi]: https://www3.diism.unisi.it/~campi/files/lavori/Le%20Matematiche.pdf
[craven]: https://doi.org/10.1017/S1446788700024058
