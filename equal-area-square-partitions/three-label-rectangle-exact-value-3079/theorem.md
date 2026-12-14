# The exact minimum and every minimizing geometry for three prescribed areas in a rectangle (3079)

## Abstract

A free-wall rectangular partition with three arbitrary positive label areas has an exact finite selection rule. Once the short side is scaled to one, only the two smallest areas enter the value. Compare a strip-or-cap score, a corner score and at most one three-wall Y score. The corner choice is governed by a single universal area ratio. All required inversions use strictly monotone scalar equations. We prove completeness by continuing the three-wall formulas beyond their original area range and excluding all other choices of the paired labels and axis. This is a prescription by exact comparisons, not a parametrization of all the resulting phase boundaries.

## 1. Problem and selection rule

In \(Q=(0,W)\times(0,1)\), \(W\ge1\), let
\[
                 0<m\le n\le l,\qquad m+n+l=W .
\]
Minimize \(L=\frac12\sum_i P(E_i;Q)\) over labeled finite-perimeter partitions modulo null sets with these three prescribed areas. Count interfaces once and walls not at all. There is no prior connectivity requirement. For a physical short side \(h_0\), divide both coordinates by \(h_0\), areas by \(h_0^2\) and lengths by \(h_0\).

Put
\[
 \alpha=1/\pi,\quad K=\sqrt{4\pi/3-\sqrt3},\quad m_0=K^{-2},
 \quad g=\pi/6+\sqrt3/4,\quad S=m+n,\quad \beta=\pi/6 .
\]
Here \(K<\sqrt\pi,\ .407<m_0<.408,\ .9566<g<.9567\). Use these scores:

1. **Baseline**
   \[
                    U(m)=\min\{2,1+K\sqrt m\}.
   \]
   The geometries for the two entries are strips and the cap Y of §2.
2. **Corner**. Put \(Q_2=\sqrt\pi(\sqrt m+\sqrt n)\). With the adjacent-wall length \(F\) and the unique positive crossover \(\tau\) of §3,
   \[
   \mathcal C(m,n)=
   \begin{cases}
     +\infty,& n\ge\alpha,\\
     Q_2,&n<\alpha,\quad m/n\ge\tau,\\
     F(n,m),&n<\alpha,\quad m/n<\tau .
   \end{cases}
   \quad .2920970946<\tau<.2920970947 .
   \]
   Use two separate quarters for \(Q_2\), an adjacent-wall Y for \(F(n,m)\), and **both** at \(m/n=\tau,\ n<\alpha\).
3. **Three-wall**. Use \(\Lambda(m,n)\) of §4, or \(+\infty\) if its inverse test fails. This is a Y meeting the bottom and top, with its third arm ending on the left. The left pair of areas is \(n\) below and \(m\) above.

**Theorem.** The exact minimum is
\[
                \boxed{\min\{U(m),\,\mathcal C(m,n),\,\Lambda(m,n)\}} .       \tag{1}
\]
Every minimizing regular representative is given by the drawings of **all** entries attaining (1), including their internal ties. Take all stated placements, rectangle isometries (including axis exchange on a square), and label assignments consistent with the prescribed areas. The corner drawings allow either order of the incident sides even if their lengths differ. A baseline cap that would fail to fit cannot attain (1).

In particular the minimum is independent of \(l\) subject to the displayed ordering, area sum and \(W\ge1\). This does not say that all possible placements are independent of the container length. Equation (1) compares exact real numbers, including equality. No decision of exact ties by finite-precision sampling is claimed.

We use [2673] for regularity and existence, and [3074] for the unrestricted topology theorem: every minimizer has three connected Jordan chambers and consists of two unbranched proper crosscuts or one Y. Tips are single perpendicular contacts on open sides, distinct and away from the corners; triple angles are \(120^\circ\), with common label pressures. By [2693] a component cannot contact just one side. By [3074, §1][3074], writing \(J_*\) for the minimum,
\[
                        J_*\le U(m),\qquad J_*\le Q_2 .                    \tag{2}
\]
These are global inequalities whether or not a particular comparison drawing fits. We use local calculations of [3046], [3053] and [3062] below, not a transfer of a terminal mass hypothesis to smaller areas.

## 2. Crosscuts and opposite-wall Y

An unbranched cut is a perpendicular straight span or a corner quarter-circle. Two spans must be parallel. Only length-one spans are possible by (2); these are two vertical cuts in any order of the three prescribed strip widths. One span and one quarter cost at least \(1+\sqrt{\pi m}>1+K\sqrt m\), since the quarter cuts off a chamber and cannot contain a span. Two quarters nested at one corner with inner area \(u\) and annular area \(v\) cost
\(\sqrt\pi(\sqrt u+\sqrt{u+v})>Q_2\).
At distinct corners disjoint proper cuts leave disjoint corner disks: neither disk contains the other corner. The two disk areas must be \(m,n\) by (2), and \(n<\alpha\) since \(Q_2>1+K\sqrt m\) if \(n\ge\alpha\).

For \(n<\alpha\) draw quarters of radii \(2\sqrt{m/\pi},2\sqrt{n/\pi}\). Each is less than \(2/\pi\) and the sum is less than \(\sqrt2\), so opposite corners always work. At adjacent corners the sum must be strictly less than the common side length. Indeed equality would give coincident tips, and for larger sum the circular arcs meet inside, since each radius is smaller than either side. These are precisely the allowed distinct-corner placements.

A Y using only two opposite walls at distance \(H=1\) or \(W\) has cost \(H+K\sqrt u\) for cap area \(u\) by the arm calculation of [3046, §4][3046]. There are no detached pieces by [3074]. Thus (2) forces \(H=1,\ u=m,\ m\le m_0\). Put the two cap tips on the top, the stem tip on the bottom. The straight stem at abscissa \(n+m/2\) reaches depth \(\sqrt{3m}/K\) below the top. The two arms of radius \(2\sqrt m/K\) turn through \(\pi/3\) in magnitude to reach the top at offsets \(\pm\sqrt m/K\). The cap takes area \(m/2\) on either side of the stem line, so the other areas are \(n,l\). Its depth is at most \(\sqrt3\,m_0<1\).

The only other fit test is \(n+m/2>\sqrt m/K\). If this fails then
\[
 n\le\sqrt{m m_0}-m/2\le m_0/2<\alpha,\qquad
 Q_2-K\sqrt m\le (2\sqrt\pi-K)\sqrt{m_0/2}<1 .
\]
This is the small-mass fallback of [3062, §5][3062]. Since \(\mathcal C\le Q_2\) for \(n<\alpha\) by §3, such a cap score cannot win. The entries of \(U\) tie at \(m=m_0\), when the cap fits.

## 3. The adjacent-wall choice

For \(-\pi<v<\pi\) write
\[
 J(v)=v/\sin v,\qquad M(v)=\frac{v-\sin v\cos v}{2\sin^2 v},
 \qquad J(0)=1,\quad M(0)=0 .
\]
In this section put the two incident walls at the left and bottom, the bottom having two tips. Let the junction be \(r(c,s)\), where
\[
     r>0,\quad 0<\theta<\pi/2,\quad c=\cos\theta,\quad s=\sin\theta,
     \quad h=\pi/3-\theta,\quad j=\pi/3+\theta .
\]
By [3062, §§2–3][3062] the signed turns from the junction to the left, nearer bottom and farther bottom tips are \(\pi/2-\theta,h,-j\). The corner and one-wall areas, and the length, are
\[
\begin{aligned}
 A&=r^2 a(\theta), & a(\theta)&=(\pi/2-\theta+sc)/2-s^2M(h),\\
 B&=r^2 b(\theta), & b(\theta)&=s^2(M(j)+M(h)),\\
 F(A,B)&=r\,[\pi/2-\theta+s(J(h)+J(j))].
\end{aligned}                                                            \tag{3}
\]
In particular \(a>0,\ a'<0,\ b>0,\ b'>0\). Invert by solving \(b/a=B/A\) for \(\theta\), then \(r=\sqrt{A/a}\). The ratio increases from zero to a limit greater than one (at \(\pi/2\), \(a=M(\beta)\), \(b=M(5\beta)-M(\beta)>M(\beta)\) by strict convexity). We use \(F\) on the whole resulting open cone, not just drawings that fit the original rectangle.

Indeed for every such angle the arcs embed in a sufficiently large rectangle. The left arm lies on the corner-centered circle of radius \(r\) and ends at \((0,r)\). The bottom tips have abscissae
\[
        r(c-s\tan(h/2)),\qquad r(c+s\tan(j/2)).
\]
The first is positive by \(c-s\tan(h/2)=\cos((\theta+\pi/3)/2)/\cos(h/2)>0\). Both bottom arms stay above the wall until their tips, with abscissae monotone between the junction and the respective tips, using their turns of magnitude below \(\pi\). Their supporting circles and the corner circle have centers on the same horizontal line. Any two meet above it only at the junction, because they have different tangent lines there. The vertical straight arm at \(h=0\) has the same separation property. The first variation in [3062, (4)][3062] therefore gives throughout
\[
                     F_A=1/r,\qquad F_B=\sin j/(rs).                     \tag{4}
\]

At fixed \(A\) consider
\[
 Z(\theta)=(F_B\sqrt B)^2=\sin^2 j\,\big(M(j)+M(h)\big).
\]
Here \(M'\) is even, increasing on the positive half interval, \(M'(0)=1/3\), and
\[
 .18<M(\beta)<.182,\quad .4<M(2\beta)<.41,\quad
               M'(\beta)<.38,\quad M'(2\beta)<.53                      \tag{5}
\]
by direct evaluation and [3062, §3][3062]. Differentiating gives
\[
 Z'=\sin^2j\,[1-M'(h)+2\cot j\,M(h)]>0.
\]
For \(j\le\pi/2\) the last term inside the brackets is nonnegative; for \(j>\pi/2,\ h\ge0\) use \(h<\beta,\ \cot j\ge-1/\sqrt3\) and (5); for \(h<0\) the product is positive. These estimates also give \(1-M'(h)>0\) throughout. Now \(Z(0)=K^2/4\) by continuity, and \(F(A,0)=\sqrt{\pi A}\). Integrating (4) from zero yields
\[
                     F(A,B)>\sqrt{\pi A}+K\sqrt B .                    \tag{6}
\]

The gain \(d(q)=\sqrt\pi(1+\sqrt q)-F(1,q)\) starts at zero, with
\[
                   \sqrt q\, d'(q)=\sqrt\pi/2-\sqrt{Z(\theta)}.
\]
This is positive initially and strictly decreasing. In particular the crossover can itself be inverted by a strictly monotone scalar test: \(d(q)/\sqrt q\) is strictly decreasing, since it equals
\[
          \sqrt\pi-2\int_0^1\sqrt{Z(\theta(qw^2))}\,dw ,
\]
where \(\theta(u)\) is the inverse angle for \(b/a=u\), extended by \(\theta(0)=0\). This follows by integrating \(d'\) from zero. At \(\theta=\beta\),
\[
       a=\pi/12+\sqrt3/4,\qquad b=7\pi/48-\sqrt3/8,\qquad
       F(a,b)=3\pi/4>\sqrt\pi(\sqrt a+\sqrt b).
\]
Thus \(d\) has exactly one positive zero \(\tau\), before \(q=b(\beta)/a(\beta)<.35\), and is negative thereafter. The claimed bracket for \(\tau\) follows by substituting \(\tan(\theta/2)=.24806624446,.24806624448\) in (3), obtaining respectively positive and negative gains and ratios in the bracket. The checker encloses these substitutions by rational arithmetic.

For a minimizing adjacent-wall Y, (2) implies \(F(A,B)\le\sqrt\pi(\sqrt A+\sqrt B)\), so by homogeneity \(B/A\le\tau\). By (2) and (6), \(A<\alpha\) since \(B\ge m\). Then \(B<A<\alpha<l\), forcing \(A=n,\ B=m\). Conversely if \(n<\alpha,\ m/n\le\tau\), the drawing of (3) fits in **either** orientation at any corner. Indeed \(\theta<\beta\), so the two bottom arms have turn magnitudes below \(\pi/2\) and never rise above the junction height. The whole drawing is within height \(r\) and width at most \(r(c+s)\le r\sqrt2\), where \(r^2<\alpha/a(\beta)<1/2\). These are exactly the corner choices needed for (1): compare \(F(n,m)\) with \(Q_2\) by the ratio rule when \(n<\alpha\), and retain neither at \(n\ge\alpha\).

## 4. A global inverse for the three-wall Y

Let \(H\) be the physical separation of the opposite contacted sides, either 1 or \(W\). Rotate as necessary and divide **both** coordinates by \(H\), putting these walls at heights 0 and 1 and the third wall on the left. Reflect about height \(1/2\) to put the junction at \((x,y)\), \(y\ge1/2\). Define
\[
 z=1-y,\qquad t=2y-1,\qquad
 \delta=\arctan\frac{t}{\sqrt3+2yz/x},\qquad
 v_\pm=\beta\pm\delta .
\]
Here \(0\le\delta<\beta\). From [3046, §5.1][3046], the signed turns outward to the left, bottom and top are \(-\delta,-v_+,v_-\), including the correct arctangent branch. The scaled left areas below and above the stem, their sum, and the scaled length are
\[
\begin{aligned}
 A&=xy+y^2M(v_+)-x^2M(\delta),\\
 B&=xz+z^2M(v_-)+x^2M(\delta),\\
 T&=A+B=x+y^2M(v_+)+z^2M(v_-),\\
 D&=xJ(\delta)+yJ(v_+)+zJ(v_-).
\end{aligned}                                                             \tag{7}
\]
The physical areas are \(H^2 A,H^2 B\), and length \(HD\). Since \(D>x+1\), for any minimizing Y we have \(x<1\) by (2). Work henceforth on the entire formal chart
\[
                         0<x<1,\qquad 1/2\le y<1 .
\]
On it \(A\ge B>0\), strictly \(A>B\) except at \(y=1/2\). Indeed
\[
 A-B\ge (x+.18-.44x^2)t
\]
by \(M(v_+)\ge M(\beta)\ge M(v_-)\), (5), and \(M(\delta)\le .38\delta\le .38 t/\sqrt3\).

**Inverse and score.** For \(\Lambda(m,n)\) solve \(T=S,\ B=m\) on this chart and set \(\Lambda=D\); there is at most one solution. The following test describes existence and specifies the scalar inversions for any target \(T_*>0,\ B_*>0\). For fixed \(y\), \(T(x,y)\) strictly increases from
\[
           T_0(y)=(y^2+z^2)M(\beta)\quad\text{to}\quad T_1(y)=T(1,y).
\]
Both are strictly increasing on \(1/2\le y<1\), with endpoint limits \(M(\beta)\) and \(1+M(2\beta)\) at 1. Thus the possible heights are the interval
\[
                 I_*=\{1/2\le y<1:T_0(y)<T_*<T_1(y)\}.
\]
It is empty unless \(M(\beta)/2<T_*<1+M(2\beta)\); conversely within those bounds it is nonempty because \(T_0<1<T_1\). At each such height solve \(T(x,y)=T_*\) for \(x\). Then \(B\) strictly decreases with \(y\) at this fixed sum.

When the interval is nonempty, the range test is as follows:

* At the left endpoint, if \(T_*<1+M(\beta)/2\), \(y=1/2\) is included, and the maximum \(B=T_*/2\) is included. Otherwise solve \(T_1(y)=T_*\) and take \(B(1,y)\) as the **excluded** upper endpoint.
* The lower endpoint of \(B\) is always **excluded**. When \(T_*<M(\beta)\), solve \(T_0(y)=T_*\) and take \(z^2 M(\beta)\). When \(T_*\ge M(\beta)\), take
  \[
                      M(\beta)\,\max\{0,T_*-M(2\beta)\}^2.
  \]
  In this latter case \(y\to1\). Any positive limit of \(x\) forces \(\delta\to\beta\) and \(x\to T_*-M(2\beta)\); a zero limit requires \(T_*\le M(2\beta)\) by (7) and gives \(B\to0\).

If \(B_*\) is in the indicated range, solve the unique height giving \(B=B_*\); otherwise there is no solution.

To prove the monotonicities, note that \(\delta_x\ge0,\ \delta_y>0\). Differentiating \(T\) uses \(y^2M'(v_+)-z^2M'(v_-)\ge0\), so \(T_x\ge1,\ T_y\ge0\), with \(T_y>0\) for \(y>1/2\). Also
\[
\begin{aligned}
 B_x&=z+2xM(\delta)+(x^2M'(\delta)-z^2M'(v_-))\delta_x>0,\\
 B_y&=-x-2zM(v_-)+(x^2M'(\delta)-z^2M'(v_-))\delta_y<0.
\end{aligned}
\]
Indeed differentiating the arctangent gives
\[
 z^2\delta_x\le tz/(2y)\le z/2,\qquad
 x\delta_y\le 2x/\sqrt3+2t^2/3,\qquad .38(2/\sqrt3+2/3)<1 .
\]
Use (5) in the two derivatives. Thus \((\partial_y B)_T=B_y-B_x T_y/T_x<0\), proving the test and nonsingularity of the inverse. At \(y=1/2\) the formulas extend smoothly locally, or one can just vary \(x\) for equal pairs.

**Short-axis fit.** Whenever \(T=S,\ B=m\) has a solution, the drawing with \(H=1\) fits. The left tip has height \(y-x\tan(\delta/2)>0\) since \(\tan(\beta/2)<1/2\), and is below 1. The stem is a graph to the left of the junction; the other two arms are graphs over their respective height intervals to the right. The farthest right tip has abscissa \(f=x+y\tan(v_+/2)\). For fixed \(y\),
\[
 f-T\le y\tan(v_+/2)-y^2M(v_+)
       \le y/\sqrt3-y^2 M(2\beta)\le\frac1{12M(2\beta)}<1/3 .
\]
Indeed \((\tan(v/2))'-M'(v)=\cos v\,(v-\sin v)/\sin^3 v\ge0\) for \(0<v\le2\beta\). Since \(W-S=l\ge1/3\), the tip is strictly inside. The geometry from (7) therefore realizes this score.

## 5. Continuing a putative winner to the smallest pair

We now prove that no three-wall candidate outside the single entry in (1) can minimize. On the chart (7) use the differential identity of [3046, §7][3046],
\[
 dD=p_A\,dA+p_B\,dB,\qquad
 p_A=\sin v_+/y,\quad p_B=\sin v_-/z,\quad p_B-p_A=\sin\delta/x .    \tag{8}
\]
Both coefficients are positive. This holds algebraically by \(J'=\sin v\,M'\) and \(2\sin v\,M(v)=J(v)-\cos v\); it requires no fit in a fixed rectangle. The following continuation uses formal costs, **not** an assumption that intermediate drawings are feasible competitors.

Suppose a minimizer with separation \(H\) has left pair \(a=H^2B,\ b=H^2A\), so \(m\le a\le b,\ n\le b\). At fixed \(H\) decrease \((a,b)\) linearly to \((m,n)\). The inverse continues locally by §4, and \(HD\) decreases strictly by (8) if the pairs differ. We also consider a second path, at fixed physical pair \((m,n)\), decreasing \(H\) from \(W\) to 1. We first check a common endpoint principle for both paths.

On any part on which \(HD\le J_*\), \(1\le H\le W\) and the physical left pair still dominates \((m,n)\) coordinatewise, continuation cannot fail at the chart boundary:

* At \(x\to1\), along any converging subsequence of heights, \(D\) has limit strictly above 2 (also at \(y=1\)), contradicting (2).
* At \(x\to0\) and \(y\to y_0<1\), \(\delta\to0\). The limiting physical pair is \(H^2 M(\beta)((1-y_0)^2,y_0^2)\); thus \(Q_2\le H\sqrt{\pi M(\beta)}<H J(\beta)\), strictly below the limiting cost.
* At \(y\to1,\ x\to x_0>0\), the smaller physical area tends to \(H^2 x_0^2 M(\beta)\). Then
  \[
    1+K\sqrt m\le H\big(1+K x_0\sqrt{M(\beta)}\big)
               < H\big(J(2\beta)+x_0J(\beta)\big),
  \]
  again below the limiting cost. At \(y\to1,\ x\to0\) one has \(B\to0\), impossible.

Here \(H\) in a limit denotes its limit value. Each strict cost contradiction uses (2). These are all possible losses of the inverse: take a subsequential limit in the closed chart at a first failure of continuation. The allowed boundary \(y=1/2\) means equal areas, included in the inverse; the two prescribed paths preserve the ordering and can reach equality, but cannot cross to reversed roles. Uniqueness and the local inverse therefore allow continuation up to the terminal parameter.

In particular the first path always completes. For an initial short-axis minimizer, the smaller-pair drawing now fits by §4, so any strict decrease was impossible. To handle \(H=W>1\), we retain the formal smaller-pair solution and \(WD\le J_*\), without needing its fit at this orientation.

## 6. The long-axis alternative

Suppose \(H=W>1\) initially. We show first that \(S\le .92\) is necessary, then decrease \(H\) to 1.

**Large pair.** If \(S>.92\), we have \(W\ge3S/2>1.38\). In this regime
\[
                              J_*\le S+g .                              \tag{9}
\]
To justify it even when \(m\) is very small, extend the nonstationary comparison of [3053, §2][3053] to the full height interval. Set
\[
 I(d)=\int_0^d\sqrt{1-u^2}\,du,\quad R(d)=I(d)-d\sqrt{1-d^2},
 \quad e=S-R(v)-R(1-v),\qquad 0\le v\le1/2 .
\]
The function \(R\) is convex since \(R'(d)=d^2/\sqrt{1-d^2}\) increases. Thus \(e\ge S-\pi/4>0\). Draw a horizontal stem from the left wall to abscissa \(e\) at height \(v\) and arms to the bottom and top given by
\[
        X=e+\sqrt{1-u^2}-\sqrt{1-d^2},\qquad 0\le u\le d ,
\]
with \(u\) measured from the respective wall and \(d=v,1-v\). For either arm,
\[
 e+1-\sqrt{1-d^2}\le S+1-\sqrt{1-d^2}-R(d)
                   \le S+1-\pi/4<W .
\]
The second inequality follows by differentiating the increasing function \(1-\sqrt{1-d^2}-R(d)\); the last uses \(l\ge1/3\). The two left areas sum to \(S\), and the lower one \(ve+R(v)\) varies continuously from 0 to \(S/2\). Choose \(v>0\) giving \(m\), using zero only as a limit. The length is \(S+I(v)+I(1-v)\le S+g\), proving (9).

By [3053, §4, (7)–(8)][3053], for the formal quantities of (7) one has
\[
       T-x>.09,\qquad D\ge T+g-(g-\pi/4)t^2\ge T+\pi/4 .             \tag{10}
\]
For clarity the first uses convexity of \(M\) and \(y\ge z\). For the second, \(dJ(v)-d^2M(v)\ge I(d)\) on \([0,\pi/2]\) by differentiation; \(g-I(y)-I(z)\le(g-\pi/4)t^2\) follows since its second derivative in \(t\) increases and its value and first derivative vanish at zero. Indeed the second derivative is \((y/\sqrt{1-y^2}+z/\sqrt{1-z^2})/4\).

In the smaller-pair chart of §5, \(T=S/W^2\), \(WD\le J_*\). Combining (9)–(10) and \(S/W\le2/3\) gives
\[
 t^2\ge \frac{g-2/3}{g-\pi/4}(1-1/W)>1.68(1-1/W).
\]
In particular
\[
   Wz<.221,\qquad Wx<2/3-.09W<.543 .
\]
For the first bound use \(W(1-\sqrt{1.68(1-1/W)})/2\) at \(W=1.38\); it decreases thereafter since the square-root coefficient \(1.68>1\) and \((2W-1)^2>4W(W-1)\). Hence (7) gives
\[
 m=W^2 B<.543(.221)+.182\big(.221^2+.543^2\big)<.183 .
\]
But
\[
 WD\ge S/W+W\pi/4>.92/1.38+1.38\pi/4>1+K\sqrt{.183},
\]
since \(.92/W+W\pi/4\) increases for \(W\ge1.38\). This contradicts (2).

**Remaining pair.** For \(S\le .92\) vary \(H\) at fixed physical pair \(H^2(B,A)=(m,n)\). By (8),
\[
 \frac{d(HD)}{dH}=D-2A p_A-2B p_B
             =(\sqrt3/2-x)\cos\delta-\tfrac12 t\sin\delta .         \tag{11}
\]
The last identity follows by expanding (7) with \(J(v)-2\sin v\,M(v)=\cos v\) and \(p_B-p_A=\sin\delta/x\). By the tangent line of \(M\) at \(\beta\),
\[
                 T-x\ge(1+t^2)M(\beta)/2+t\delta/3 .
\]
Now \(\delta\ge\sin\delta\ge(\sqrt3/2)\tan\delta\) and \(\tan\delta\le t/\sqrt3\). Dividing (11) by \(\cos\delta>0\) gives the lower bound
\[
       g-T+\big(.09+1/6-1/(2\sqrt3)\big)t^2>0 ,
\]
using \(\sqrt3/2+M(\beta)/2=g\) and \(T=S/H^2\le .92\). Thus as \(H\) **decreases** the cost strictly decreases, and the endpoint principle of §5 keeps the inverse available all the way to 1. By §4 the final drawing fits and is strictly cheaper than the alleged minimizer. This eliminates \(H=W>1\). At \(W=1\) the axis choices are isometric, with no strictness asserted.

## 7. Completion and scope

Every minimizing three-wall Y therefore uses the two smallest areas at the stem and \(H=1\), and §4 shows its score and geometry are unique in the stated coordinates. Sections 2–3 give the other possibilities, including all placements and ties. Every winning entry of (1) is feasible, and the existence and exhaustion of actual minimizers give the reverse inequality. This proves (1).

Run `python3 -IB verify.py | diff -u replay.txt -` for rational enclosures of all numerical guards and the two crossover witnesses. The checker does not replace the proofs of embedding, global inversion, topology or continuation. Primary repository inputs are pinned in [sources.tsv](sources.tsv).

The analytic terminal phase curves of [3053] apply when \(m\ge1/\pi\); [3046] treats strip onset. Here the finite prescription has no area floor. It does not give a closed analytic map of all tie curves, a stability theorem or a finite-precision tie oracle. For distinctions from the disk, infinite strip, cylinder and rectangle-constrained enclosure problems see [3074, §8][3074]. No historical priority or external peer review is claimed.

[2673]: https://github.com/blakestone-x/math/blob/c32173aeb4c5503249be19f01f0e4fd1abed245f/Square-Partitions/rectangle-minimizer-regularity-finite-topology-2673/theorem.md
[2693]: https://github.com/blakestone-x/math/blob/664b3fbefc0f47755ebf591cf1e520d9d1c17d3c/Square-Partitions/rectangle-single-wall-component-sliding-2693/theorem.md
[3046]: https://github.com/blakestone-x/math/blob/daf6a0e45ce4b2111a7a370e748e08b4a39a7a62/equal-area-square-partitions/three-prescribed-area-strip-onset-3046/theorem.md
[3053]: https://github.com/blakestone-x/math/blob/9206ed30b3565c7377de7b2a47da0c741bbcbe66/equal-area-square-partitions/three-area-phases-above-cut-floor-3053/theorem.md
[3062]: https://github.com/blakestone-x/math/blob/6c2f4ae613e87e02b7390b95d023c4128074c814/equal-area-square-partitions/isolated-y-three-label-3062/theorem.md
[3074]: https://github.com/blakestone-x/math/blob/e82230b705f1863704583d9199a2513ddc50cfbc/equal-area-square-partitions/three-label-rectangle-all-area-connectedness-3074/theorem.md
