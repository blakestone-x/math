# A sharp eccentricity test for few shortest pairs (3168)

**Abstract.** Let a finite planar set have diameter \(\Delta\) and shortest distance \(d<\Delta\). If every endpoint of a shortest pair has squared eccentricity strictly greater than \(\Delta^2-\Delta d+d^2\), the shortest-pair graph has maximum degree two. This threshold cannot in general be made non-strict. In particular the one-inactive saturation left open by the minimum-count estimate in [3165][3165] cannot occur under its near-activity condition, and no restriction to a single inactive point is needed. The argument uses only the diameter, two eccentricities and elementary planar geometry.

## 1. Statement

For a finite set \(S\) of distinct planar sites write \(R(x)=\max_{p\in S}|p-x|\) and \(\Delta=\operatorname{diam}S\). Call a site high at scale \(d\), \(0<d<\Delta\), if
\[
                       R(x)^2>\Delta^2-\Delta d+d^2.
\]

**Local theorem.** Suppose \(y\) is high at scale \(d\). Take any farthest point \(w\) of \(y\). Let \(x,u\) be distinct sites at distance \(d\) from \(y\), on the same closed side of the line \(yw\), with \(x\) closer in angle to the forward ray \(yw\). If \(x\) is high at scale \(d\), then
\[
                           \min\{|xw|,|xu|\}<d.
\]
The outer neighbor \(u\) need not be high. The local statement does not require \(d\) to be the minimum. It allows the shorter pair to be \(xw\) rather than asserting that \(xu\) itself must be shorter.

**Minimum-distance theorem.** Take \(d<\Delta\) to be the global shortest distance. In the graph joining pairs at \(d\), every high site has at most two high neighbors. In fact one per side of any farthest line suffices, assigning the forward ray to one side. On a side containing a high neighbor any other neighbor is closer in angle to the forward ray. If **every endpoint of every shortest pair** is high, then the graph has maximum degree two and
\[
                             \mu(d)\le |S|.
\]
Sites on no shortest pair are unrestricted. Together with the usual planar diameter bound this gives two distinct rare distances, meaning lengths realized on at most \(|S|\) unordered pairs each. There is no palette, graph-connectivity or order restriction.

**Comparison.** [Cinna Davis’s shorter-pair argument][davis] and the subsequent [near-active center extension][3165] motivate the split into sides of a farthest line. The latter treats a center with a near-activity threshold and an inner neighbor meeting one of the two longest distances. Here the inner neighbor can also have smaller eccentricity. The local conclusion differs for nonminimum lengths. The proof below is independent of both arguments; it uses continuous angular inequalities rather than a dichotomy between the two largest lengths.

## 2. The angle at the first center

Normalize \(\Delta=1\) throughout the proof, retaining \(d\) for the rescaled length. Suppose a local counterexample, so both \(|xw|\) and \(|xu|\) are at least \(d\). Put
\[
 W=R(y),\quad T=R(x),\qquad
               W^2,T^2>1-d+d^2 .
\]
In particular \(W,T>d,\ W,T>1-d,\ W,T>|2d-1|\). Let the angular positions about \(y\) of \(x,u\), measured on their side from \(yw\), be \(\theta,\theta+\lambda\). Since \(|xu|\ge d\) we have \(\lambda\ge\pi/3\). The bound \(|wu|\le1\) gives
\[
 \cos(\theta+\lambda)\ge\frac{W^2+d^2-1}{2Wd}>\frac{d-1/2}{W}.
\]
Consequently, writing
\[
 \beta=\arccos((d-1/2)/W),\qquad v_*=\beta-\pi/3,
\]
we have \(\pi/3<\beta<2\pi/3\), \(0\le\theta\le v_*\) and \(v_*-\theta\ge\lambda-\pi/3\). This cone bound also rules out a backward-ray neighbor at any high center.

Use coordinates
\[
 x=(0,0),\quad y=(d,0),\quad w=(d-W\cos\theta,W\sin\theta),
 \quad u=(d-d\cos\lambda,-d\sin\lambda).
\]
Reflection permits the displayed signs. In particular \(u\) has argument \(-\delta\) about \(x\), where \(\delta=(\pi-\lambda)/2\in(0,\pi/3]\).

For \(0\le v\le v_*\) define
\[
      r(v)=|W e^{\mathrm i v}-d|,\qquad f(v)=\arg(W e^{\mathrm i v}-d).
\]
Put \(r=r(\theta)=|xw|\ge d\). The real part in this definition is positive: with \(L=\sqrt{W^2-(d-1/2)^2}>\sqrt3/2\),
\[
          W\cos v\ge W\cos v_*=(d-1/2)/2+(\sqrt3/2)L>(1+d)/2>d .
\]
Thus \(0\le f(v)<\pi/2\), and \(w\) has argument \(\pi-f(\theta)\). Also
\[
          W\sin(\pi/3-v_*)=(\sqrt3/2)(d-1/2)+L/2>(\sqrt3/2)d .
\]
This says that the vector \(W e^{\mathrm i v_*}-d\) lies strictly below the ray of angle \(\pi/3\), so \(f(v_*)<\pi/3\). Differentiation gives
\[
 f'(v)=\frac{W(W-d\cos v)}{r(v)^2}
       =\frac12+\frac{W^2-d^2}{2r(v)^2}>1 ,
\]
using \(W\cos v>d\). It follows that
\[
 f(\theta)<\pi/3-(v_*-\theta)\le2\pi/3-\lambda
                     \le(\pi-\lambda)/2=\delta.                     \tag{1}
\]

## 3. The farthest direction at the second center

Choose a farthest point \(t\) of \(x\), with argument \(\xi\) about \(x\) taken in \([-\pi,\pi]\). Define
\[
 B=\arccos\frac{T^2+d^2-1}{2Td},\quad
 B_y=\arccos\frac{T^2+d^2-W^2}{2Td},\quad
 C(l)=\arccos\frac{T^2+l^2-1}{2Tl}\quad (d\le l\le T).
\]
These angles are defined: \(T+d>1\), \(T\le1\), \(W\le1\) and \(|yt|\le W\) suffice. By the cosine rule \( |\xi|\le B_y\le B<2\pi/3\); the last strict inequality is the high-center cone bound from §2 with \(T\) in place of \(W\). Every site at distance \(l\ge d\) from \(x\) makes angle at most \(C(l)\le B\) with \(xt\), since \((T^2+l^2-1)/l\) is increasing. In particular this applies to \(u,w\).

We need two inequalities:
\[
           B_y+C(r)<\pi,\qquad
           f(\theta)+C(r)<\pi-B+\delta.                              \tag{2}
\]
The first prevents an angular wrap around the negative axis. Indeed
\[
 2T\big(\cos B_y+\cos C(r)\big)
   =\frac{(d+r)(dr+T^2-1)}{dr}+\frac{1-W^2}{d}.
\]
Since \(r\ge W-d\) and \(r\ge d\), the first term is strictly greater than
\[
          \frac{(d+r)(r-1+d)}r\ge-2(1-W).
\]
The second is at least \(2(1-W)\) because \(1+W>2d\). Their sum is positive, proving the first assertion.

For the second assertion there is a direct case and a short interpolation.

**Direct case.** If \(dr+T^2\ge1\), then \(B+C(r)\le\pi\) by the same cosine sum with \(B\) instead of \(B_y\). Now (1) proves the second inequality. In particular this works under the sufficient pair condition \(T^2+d(W-d)\ge1\), since \(r\ge W-d\). It always works if \(r\ge1-d\).

**Interpolation.** It remains only to consider \(d\le r<1-d\). Since \(r(v)\) increases on \([0,v_*]\), and
\[
 r(v_*)^2=W^2+d/2-\sqrt3\,d\sqrt{W^2-(d-1/2)^2}>(1-d)^2 ,
\]
there exists \(v_0\in(\theta,v_*)\) with \(r(v_0)=1-d\). The displayed strict bound follows by evaluating the expression at \(W^2=1-d+d^2\), where it is \((1-d)^2\), and noting its derivative in \(W^2\) is at least \(1-d>0\) above that point.

For \(v\in[\theta,v_0]\), set \(l=r(v)\). Then \(d\le l\le1-d<T\), so \(\pi/3\le C(l)\le B<2\pi/3\). The lower bound follows from \(\cos C(l)\le l/(2T)\). Using \(r'(v)=d\sin f(v)\) we obtain
\[
 \frac{d}{dv}\big(f(v)+C(r(v))\big)
  =\frac12+
  \frac{W^2-d^2-
        d\sin f(v)\,(l^2+1-T^2)/(T\sin C(l))}{2l^2}
  >\frac12 .
\]
Indeed \(W^2-d^2>1-d,\ l^2+1-T^2<1-d\), and
\(d<T,\ 0\le\sin f(v)<\sqrt3/2\le\sin C(l)\).
At \(v_0\) we have \(B+C(1-d)\le\pi\) and \(f(v_0)<\pi/3-(v_*-v_0)\). Integrating backwards therefore yields
\[
 \begin{aligned}
 f(\theta)+C(r)
   &< \pi-B+\pi/3-(v_*-v_0)-(v_0-\theta)/2\\
   &\le \pi-B+\pi/3-(v_*-\theta)/2
    \le \pi-B+\delta ,
 \end{aligned}
\]
the last step using \(v_*-\theta\ge\lambda-\pi/3\). This completes (2).

## 4. No angular collision

The ordinary real difference \(\pi-f(\theta)-\xi\) is positive since \(f(\theta)<\pi/3\) and \(\xi\le B<2\pi/3\). It is also at most \(\pi+B_y<2\pi-C(r)\) by (2). Its smaller circular separation is at most \(C(r)\), so the wrapped alternative is impossible and
\[
        \xi\ge\pi-f(\theta)-C(r)>B-\delta.
\]
Hence \(B<\xi+\delta<\pi\), using \(\xi\le B<2\pi/3\) and \(\delta\le\pi/3\). The angle from \(xu\) to \(xt\) is exactly \(\xi+\delta\), contradicting the bound \(B\) for all sites at distance at least \(d\) from \(x\). This covers \(\theta=0\) as well. The local theorem follows.

At the global minimum neither possible shorter pair can occur. On a side of a farthest ray all distinct neighbors have distinct angular positions, and no high neighbor may precede another neighbor. This proves the stated degree conclusions; summing degrees proves the multiplicity claim.

For completeness, the diameter bound here follows by rotating a projection direction once around the circle. In the noncollinear case the maximizing and minimizing hull vertices change at most \(h\) times each for \(h\) hull vertices, leaving at most \(2h\) open intervals of constant ordered extrema. Each directed diameter strictly exposes its two endpoints as the ordered extrema in its own direction, by projection and the diameter bound on all lengths. These strict extrema persist on an open interval, so the number of directed diameters is at most \(2h\). For a collinear set the diameter pair is unique.

## 5. Original normalization and sharpness

Returning to any diameter \(\Delta\), a configuration with \(\mu(d)>|S|\) must have a shortest-pair endpoint \(x\) with
\[
                         R(x)^2\le\Delta^2-\Delta d+d^2 .
\]
For comparison with [3165][3165], normalize the second largest realized distance to one, let \(d\) be the shortest, and suppose
\[
        \Delta^2-1\le d(1-d).
\]
If every shortest-pair endpoint outside the two longest distance graphs has \(R(x)^2\ge\Delta^2-d(1-d)\), then all endpoints are high: the active ones have \(R(x)^2\ge1\), and
\[
               \Delta^2-d(1-d)>\Delta^2-\Delta d+d^2 .
\]
Thus \(\mu(d)\le |S|\). This rules out the \(n+1\) saturation in the single-inactive near-threshold case and works for arbitrarily many inactive sites under the endpoint condition. There is no assumption that an inactive site not on a shortest pair meets that condition.

The single-inactive application can also be checked **without the interpolation** in §3. In the second-largest-length normalization the direct case suffices on an ordered pair \(y,x\) if
\[
                      T^2+d(W-d)\ge\Delta^2,
       \qquad W=R(y),\quad T=R(x).
\]
Indeed \(r\ge W-d\). Write \(s=\Delta^2-1\). If \(W\ge1\), use \(T^2\ge\Delta^2-d(1-d)\). If \(T\ge1\), use \(W\ge d+s/d\), which follows from
\[
  W^2-(d+s/d)^2\ge 1+s-d(1-d)-(d+s/d)^2\ge0 :
\]
the right-hand polynomial is concave in \(s\in[0,d(1-d)]\) with endpoint values \(1-d,0\). With at most one inactive point, one of these two alternatives always applies. More generally the direct route works if every minimum-edge endpoint has eccentricity at least \((\sqrt{4\Delta^2+5d^2}-d)/2\) under the same second-largest-length hypothesis: this number \(\tau\) satisfies \(\tau^2+d(\tau-d)=\Delta^2\) and \(\tau\le1\), hence \(\tau^2\ge\Delta^2-d(1-d)\).

The intrinsic threshold is strict for a reason. Take an equilateral triangle of side one with its three side midpoints. Its diameter is one and the shortest length is \(1/2\), occurring on the six half-sides and the three sides of the midpoint triangle, hence on nine pairs of six points. Each midpoint has squared eccentricity \(3/4=1-d+d^2\); each corner has eccentricity one. Thus replacing the strict inequality by a weak one fails even for the multiplicity conclusion. This example concerns the intrinsic threshold, not equality in the stronger second-largest-distance hypothesis. The diameter and the altitude are both rare here; it is not a counterexample to the rare-distance conjecture.

**Sources and scope.** The [Davis page][davis] and the [immutable 3165 statement][3165] are comparison sources, not prerequisites for the local proof. See [source details](sources.md). The result is a sufficient endpoint condition, not a universal solution or a claim that the pointwise best possible threshold is known for every \(d/\Delta\).

[davis]: https://itsdavis.com/solved-conjectures/results/erdos-132-rare-distances/shorter-pair/
[3165]: https://github.com/blakestone-x/math/blob/4e1165f81a33089eb083138d4d5512e624bece3a/Erdos-132-convex-lattice/near-active-angular-shorter-pair-3165/theorem.md
