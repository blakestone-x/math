# The unique onset of the slab lens and the tube–slab transition layer

## Statement

On the unit cubic three-torus let \(I_v(a)\) be the least area of the
interfaces of a finite-perimeter partition with labeled volumes
\[
                   a,\qquad b=1-v-a,\qquad v,
             \qquad 0<a\le(1-v)/2.
\]
Count interfaces once, and identify sets up to null sets. Define
\[
 G(s)=2\sqrt{\pi s},\qquad \sigma=3(5\pi/12)^{1/3},\qquad
                   S(v)=2+\sigma v^{2/3}.
\]
A slab lens here means the exact round construction of [S]: parallel
coordinate two-tori with a spherical lens of volume \(v\) on one wall.
It has area \(S(v)\).

**Theorem.** For every sufficiently small \(v>0\) there is a single
threshold \(a_c(v)\) with the following properties.

* For \(0<a<a_c(v)\), \(I_v(a)<S(v)\).
* At \(a=a_c(v)\), a slab lens and at least one minimizer not of
  that form coexist.
* For \(a_c(v)<a\le(1-v)/2\), every minimizer is a slab lens.

The threshold and the one-sided slopes there satisfy
\[
 a_c(v)=\frac1\pi-\frac v2+O(v^{4/3}),\qquad
 D_-I_v(a_c(v))=\pi+o(1),\qquad D_+I_v(a_c(v))=0.             \tag{1}
\]
Uniformly on \(.30\le a\le .34\),
\[
  I_v(a)=\min\{2,G(a+v/2)\}+\sigma v^{2/3}+O(v^{4/3}).        \tag{2}
\]
Every sequence of non-slab-lens minimizers at the threshold, as
\(v\downarrow0\), has a subsequence whose chamber of volume \(a\)
converges in measure to a straight round tube of volume \(1/\pi\)
about a shortest closed geodesic.

In particular **both large volumes at least \(1/\pi\)** suffice for
the slab lens, including equality, once \(v\) is small. This sharpens
the fixed-margin result [S] for Conjecture 3.4 of [A]. At the limiting
single-chamber tube–slab tie, changing the smaller bulk volume by a
quantity of order \(v\) matters. We do not classify the exact
non-slab geometry or give an exact formula for \(a_c(v)\).

### Strategy

The main estimate is a lower bound around a limiting tube. In slices
normal to its axis we use weighted planar double bubbles. The weight
is not constant: it is selected by the section area of the **small**
chamber, using the cross-sections of a three-dimensional Wulff lens.
This recovers the sharp \(v^{2/3}\) term. A separate vertical estimate
controls oscillations in the **large** chamber. Together the errors are
of order \(v^{4/3}\), small enough to see the displacement \(-v/2\).
A volume-changing deformation then rules out repeated transitions.

## 1. Upper bounds and possible limits

Write \(A,B,E\) for the chambers of volumes \(a,b,v\), respectively.
Except where indicated, \(a\in J=[.30,.34]\). The slab lens always
fits for sufficiently small \(v\), giving \(I_v(a)\le S(v)\). There is
also a comparison with a lens on a tube:
\[
              I_v(a)\le G(a+v/2)+\sigma v^{2/3}+O(v^{4/3}).
                                                               \tag{3}
\]
Let \(K\) be the intersection of two unit balls centered at distance
\(1/2\) on either side of the origin along a fixed axis. By [S, §1],
\(|K|=5\pi/12\). Write \(r=(v/|K|)^{1/3}\). On a coordinate tube of
radius \(R\) near \(\sqrt{a/\pi}\) use circumferential arclength \(s\),
axial coordinate \(t\), and outward normal distance \(z\), with metric
\[
               (1+z/R)^2 ds^2+dt^2+dz^2 .
\]
Insert \(rK\) in these coordinates with axis \(z\), centered on the
wall. This chart embeds on a fixed small neighborhood, uniformly
in the radii used here. The volume factor \(1+z/R\) gives exactly
volume \(v\) by symmetry. The amount taken from inside the tube is
\(v/2+O(r^4)\). By continuity we can choose \(R\) with the required
remaining volume \(a\) and \(\pi R^2=a+v/2+O(r^4)\): take the initial
tube volume on either side of \(a+v/2\) by a sufficiently large
constant times \(r^4\). The disk removed from the wall has its flat
area. For the spherical faces the area factor on a unit normal \(\nu\)
is
\[
       \sqrt{\nu_s^2+(1+z/R)^2(1-\nu_s^2)}
            =1+(z/R)(1-\nu_s^2)+O(r^2).
\]
The linear terms cancel on opposite caps. The flat excess is
\(\sigma v^{2/3}\) by [S], proving (3).

For any minimizer the small chamber perimeter satisfies
\[
                             P(E)=O(v^{2/3}).                 \tag{4}
\]
Indeed \(2I_v(a)=P(A)+P(B)+P(E)\); the single-volume profile [O]
at \(a,a+v\) is \(\min(2,G)\), uniformly Lipschitz on this range.
Compare with the lesser of (3) and \(S(v)\).

Take any sequence of minimizers in this window with \(v\to0\),
\(a\to a_0\), passing to subsequences as needed. By BV compactness,
lower semicontinuity, (3) and [O, Theorem 1.1], \(A\) tends in measure
to a single-volume minimizer at \(a_0\), either a coordinate slab or
a round tube about a shortest closed geodesic. The total interface
area tends to the limiting perimeter; so do \(P(A)\) and \(P(B)\)
by (4) and lower semicontinuity.

A **slab limit** forces eventual exact slab lenses. We stress that this
uses the proof of [S, §§3–4], not its fixed-margin conclusion. Once the
limit is two complementary slabs of positive widths with perimeters
converging, its two fixed interior intervals exist and its trace and
Wulff estimates apply unchanged, giving the lower bound \(S(v)\)
and rigidity at equality. The strict volume margin in [S] was used
only to force that limit. Hence a sequence of minimizers not of
slab-lens form has, after extraction, a **tube** limit. Existence of
minimizers throughout follows from the direct method in BV.

## 2. A weighted planar estimate with vanishing contact angle

For \(0\le q\le q_*=\sqrt3/2\), put \(p=\sqrt{1-q^2}\) and
\[
 K_q=\overline B_p((1/2,0))\cap\overline B_p((-1/2,0))
                \subset\mathbb R^2,\qquad k(q)=|K_q|,\quad k_0=k(0).
\]
These are precisely the sections of \(K\) normal to a direction
perpendicular to its axis. The area decreases continuously and
strictly from \(k_0\) to zero and \(2\int_0^{q_*}k(q)\,dq=|K|\).
For \(p>1/2\), put \(\theta=\arccos(1/(2p))\in(0,\pi/3]\).
By the two circular segments,
\[
              k(q)=2p^2(\theta-\sin\theta\cos\theta)
                                      \asymp \theta^3.        \tag{5}
\]
The comparison follows by integrating \(2\sin^2\theta\).

Consider a planar finite-perimeter partition with bounded chambers
\(A,E\) of areas \(d,e\), and exterior \(B\). Write \(L_{AB}\)
for their \(A,B\) interface length, \(L_E\) for the full perimeter
of \(E\), and \(f=d+e/2\). Given a small \(M>0\) and \(0\le e\le M\),
choose \(q=q(e)\) by
\[
                         k(q)=k_0 e/M .                     \tag{6}
\]
Uniformly for \(.28\le d\le .36\) and sufficiently small \(M\),
\[
             L_{AB}+pL_E
       \ge G(f)+2\sqrt{k(q)e}-C e\sqrt M.                    \tag{7}
\]
If \(e=0\) use ordinary isoperimetry. Otherwise \(p>1/2\), and the
standard weighted double bubble with tensions \(1,p,p\) minimizes
the left side [L]. We give details both for the degenerating angle
and for passage to finite-perimeter competitors.

Use
\[
     D(u)=\frac{u-\sin u\cos u}{2\sin^2u},\quad D(0)=0 .
\]
The segment of chord length \(l\) and half-angle \(u\) has area
\(l^2D(u)/2\). Take the chord vertical, and the three arcs to be:

* a major \(AB\) arc on the left, half-angle \(\pi-\gamma\);
* the \(AE\) cap on the left, half-angle \(\theta-\gamma\);
* the \(BE\) cap on the right, half-angle \(\theta+\gamma\).

Here \(0<\gamma<\theta\) is small and \(\theta+\gamma<\pi/2\).
The smaller left cap lies inside the major segment. At the top
endpoint the tangent vectors pointing into the three arcs are
\[
 (-\sin\gamma,\cos\gamma),\quad
 (-\sin(\theta-\gamma),-\cos(\theta-\gamma)),\quad
 (\sin(\theta+\gamma),-\cos(\theta+\gamma)).
\]
Their weighted sum is zero by \(2p\cos\theta=1\); the lower endpoint
is reflected. Thus this is a standard weighted double bubble in
[L, Definition 6.1].

We can choose these parameters to realize the prescribed areas. Their
ratio must be
\[
 \frac e d=
 \frac{D(\theta-\gamma)+D(\theta+\gamma)}
      {D(\pi-\gamma)-D(\theta-\gamma)} .
\]
The right side tends to zero at \(\gamma=0\). At
\(\gamma=C_0\sqrt{e/\theta}\), for a sufficiently large fixed \(C_0\),
it is at least \(c_0\theta\gamma^2\ge e/d\), for some absolute
\(c_0>0\). Indeed \(\gamma/\theta=O(C_0\sqrt M)\) by (5)–(6),
\(D(u)\asymp u\) for \(0<u\le\pi/2\), and
\(D(\pi-\gamma)\asymp\gamma^{-2}\) as \(\gamma\to0\).
Choose \(C_0\) first, then \(M\) sufficiently small; the denominator
stays positive on this interval. Continuity and scaling \(l\) now
give the desired bubble, with
\[
      \gamma=O(\sqrt{e/\theta}),\qquad l^2=O(e/\theta).
\]
If \(d_0\) is the major segment area, then
\[
             |f-d_0|=\tfrac{l^2}4
                |D(\theta+\gamma)-D(\theta-\gamma)|
                      =O(l^2\gamma)=O(e\sqrt M).
\]
Here \(D'\) is bounded on \([0,\pi/2]\) and \(e/\theta^3=O(M)\).

Ordinary isoperimetry yields \(L_{AB}+l\ge G(d_0)\).
The support function of \(K_q\) is at most \(p-|\nu_1|/2\) on
unit vectors, and \(\int_{\partial E}|\nu_1|=2l\) for this lens
since each small cap projects monotonically onto the chord.
Planar Wulff [W] gives \(pL_E-l\ge2\sqrt{k(q)e}\).
Adding proves (7) for the standard competitor.

Lawlor's theorem [L, Theorem 9.1] is stated for piecewise smooth
competitors. To pass to BV use [D, Theorem 2.1 and Corollary 2.4]
in a large square containing the bounded chambers with a collar
of exterior. Approximate by polyhedral partitions with converging
areas and weighted interface measures. In this collar truncate on
an intermediate square where the trace length of the two bounded
labels is \(o(1)\), possible by averaging and \(L^1\) convergence;
extend by exterior outside. This adds only \(o(1)\) to the cost.
The smooth-class inequality just proved passes to the limit: for
the approximating areas \(e_j,d_j\) keep \(p,q\) fixed and take
\(M_j=e_j k_0/k(q)\to M\) in the estimates. The stated compact
range of \(d\) can plainly be enlarged slightly in this argument
(the estimates only require positive lower and finite upper bounds).
This proves (7) in full.

## 3. Cutting a tube neighborhood without losing the sharp order

Continue the sequence of **non-slab-lens** minimizers from §1, with
tube limit. Use coordinates \((x,t)\in T^2\times T^1\), with \(t\)
along the axis and the limiting disk centered at \(x=0\).
We may cut \(A,E\) down to \(|x|<s\) for a suitable
\(s\in(.38,.45)\), assigning everything else to \(B\).
Let \(P_0\) be the resulting cluster perimeter and
\(w=w(s)=|(A\cup E)\cap\{|x|>s\}|\).
We can achieve
\[
                      I_v(a)\ge P_0+c_0 w^{2/3},
                         \qquad c_0>\sigma.                 \tag{8}
\]
Indeed \(w(.38)=o(1)\) since the limiting tube radius is at most
\(\sqrt{.34/\pi}<.38\). The function \(w\) is absolutely continuous,
and \(-w'\) is the trace area of the union on the cut almost everywhere.
Choose a regular cut with \(2(-w')\le w^{2/3}\). Otherwise, while
positive, \(w^{1/3}\) would decrease at speed at least \(1/6\)
throughout a fixed width, impossible; if \(w\) vanishes early choose
a later regular cut. The perimeter of the removed union on the torus
is at least \((36\pi)^{1/3}w^{2/3}\) by [O] for small \(w\). Adding
that perimeter to \(P_0\) counts original interfaces at most once
away from the cut, and adds at most two trace areas. This proves
(8) with \(c_0=(36\pi)^{1/3}-1>\sigma\).

Write \(A',E'\) for the retained sets and \(a',v'\) for their volumes.
By the single-volume bounds on \(A'\) and \(A'\cup E'\),
\[
               P_0\ge\min(2,G(a))-C(w+v)+P(E')/2.
\]
Together with (3), the slab comparison and (8), this gives
\(w=O(v)\), \(P(E')=O(v^{2/3})\): absorb \(Cw\) in the \(w^{2/3}\)
term since \(w=o(1)\).

Now set
\[
 e(t)=|E'_t|,\quad f(t)=|A'_t|+e(t)/2,\quad
 \bar f=\int f=a'+v'/2,\quad H=\int(f-\bar f)^2 .
\]
All integrals in \(t\) are over the unit circle unless otherwise
specified. The slice area of \(A'\) tends uniformly in essential
supremum to \(a_0\). Indeed the horizontal variation of \(\chi_A\)
has lower limit at least the full limiting tube perimeter by
lower semicontinuity, since that tube is constant along \(t\).
The full perimeter tends to the same limit. Hence its vertical
variation tends to zero, by the Euclidean triangle inequality on
integrating the two component norms of the unit normal. Cutting
does not increase the vertical variation, since the cutting wall
has horizontal normal. Thus \(|D(|A'_t|)|(T^1)\to0\), and the mean
tends to \(a_0\).

Also, by variation and planar isoperimetry on the lifted bounded
slices of the cut chamber,
\[
 \begin{gathered}
  M=\operatorname*{ess\,sup}e\le v'+P(E')=O(v^{2/3}),\qquad
               \int\sqrt e\le P(E')/(2\sqrt\pi),\\
       m=\operatorname*{ess\,inf}e=O(v^{4/3}).               \tag{9}
 \end{gathered}
\]
Consequently \(H\to0\), and \(f,|A'_t|\) lie in \([.28,.36]\)
almost everywhere eventually. Each slice may indeed be viewed as a
partition of the plane with bounded \(A',E'\) since \(s<1/2\) and
the added boundary on the cut is included.

## 4. Slicing with two vertical terms

For \(M>0\), take \(q(e)\) from (6) and \(p(t)=\sqrt{1-q(e(t))^2}\).
If \(M=0\), simply take \(p=1,q=0\), all small-chamber terms zero.
Define \(\xi\) to be the periodic mean-zero primitive with
\(\xi'=-2\pi^2(f-\bar f)\), and \(z=\sqrt{1-\xi^2}\).
We have \(\|\xi\|_\infty\le 2\pi^2\sqrt H=o(1)\) and
\(\int\xi^2\le\pi^2 H\) by the periodic Wirtinger inequality.
With \(L_{AB},L_E\) referring to the **cut slices**, we claim
\[
\begin{aligned}
 P_0\ \ge{}&
    \int z(L_{AB}+pL_E)\,dt +\int \xi\,dDf
             -\tfrac12\|\xi\|_\infty P(E')\\
   &+\int q(e)|e'_{\rm ac}|\,dt+ q_*|D^s e|(T^1).            \tag{10}
\end{aligned}
\]
Here \(e'_{\rm ac}\) and \(D^s e\) denote the density of the
absolutely continuous part and the singular part of \(De\).

To see (10), on an \(AB\) interface use the pointwise unit-normal
bound \(1\ge z|\nu_x|+\xi(\pm\nu_t)\), choosing the sign of
the vertical derivative of \(\chi_{A'}\). On the interfaces of
\(E'\) use \(1\ge zp|\nu_x|+q|\nu_t|\). For this last bound choose
Borel representatives with \(q=q_*\), \(p=1/2\) on a Lebesgue-null
set carrying \(D^s e\). The projected absolute vertical variation of
\(\chi_{E'}\) dominates \(|De|\). The term \(\int\xi\,dDf\)
also uses interfaces of \(E'\), but the jump magnitude there of
\(\chi_{A'}+\chi_{E'}/2\) is \(1/2\), giving the stated error.
Finally the horizontal interface measures project to their slice
lengths times \(dt\) by BV slicing: apply the slicing identity to
each indicator and use twice the \(AB\) interface measure equals
the sum of the \(A,B\) perimeter measures minus the \(E\) one,
also for their horizontal components. This proves (10).

Apply (7) inside (10). We detail the two estimates that follow.

**The bulk term.** On the interval used here \(G\le2.2\) and
\(|G''|\le6\). For small \(\xi\), \(z\ge1-.6\xi^2\).
Taylor's formula, cancellation of the linear term and periodic
integration by parts give
\[
 \int zG(f)\,dt+\int \xi\,dDf
 \ge G(\bar f)+(2\pi^2-1.32\pi^2-3)H
 \ge G(\bar f)+3H .
\]
Replacing \(z\) by 1 on \(2\sqrt{k(q)e}\) costs at most
\(C H\int\sqrt e=o(H)\), interpreted as zero at \(H=0\).
The error term \(Ce\sqrt M\) in (7) integrates to \(O(v^{4/3})\)
by (9). The error in (10) is \(O(\sqrt H\,v^{2/3})\), absorbed by
\(H+O(v^{4/3})\). Thus the bulk estimate retains at least
\(G(\bar f)-O(v^{4/3})\).

**The lens term.** Suppose \(M>0\). By (6),
\(2\sqrt{k(q(e))e}=2\sqrt{k_0/M}\,e\). Put
\(Q(s)=\int_0^s q(y)\,dy\) for \(0\le s\le M\), with \(q(y)\)
defined by (6) at this fixed \(M\). Since \(Q\) is \(C^1\) and
\(0\le Q'\le q_*\), the one-dimensional BV chain rule gives
\[
 \int q(e)|e'_{\rm ac}|\,dt+q_* |D^s e|(T^1)
       \ge |D(Q\circ e)|(T^1)\ge 2[Q(M)-Q(m)] .
\]
The second step is variation around a circle. Integrating the
inverse relation (6) by layers yields
\(2Q(M)=2(M/k_0)\int_0^{q_*}k(q)\,dq=M|K|/k_0\).
Also \(Q(m)\le q_*m=O(v^{4/3})\). Therefore these vertical terms
plus the horizontal lens term are bounded below by
\[
       2\sqrt{k_0/M}\,v'+M|K|/k_0-O(v^{4/3})
                    \ge \sigma (v')^{2/3}-O(v^{4/3}),
\]
by minimizing in \(M/k_0\). The conclusion is immediate for \(M=0\).

Combining gives \(P_0\ge G(a'+v'/2)+\sigma(v')^{2/3}-O(v^{4/3})\).
To undo the cut in (8), note \(G(a'+v'/2)\ge G(a+v/2)-Cw\) and
\(v^{2/3}\le(v')^{2/3}+w^{2/3}\). Since \(c_0>\sigma\) and \(w=o(1)\),
we obtain the desired estimate whenever a non-slab-lens minimizer exists:
\[
            I_v(a)\ge G(a+v/2)+\sigma v^{2/3}-O(v^{4/3}).
                                                               \tag{11}
\]
This estimate is uniform on \(J\): a sequence violating uniformity
with error divided by \(v^{4/3}\) tending to infinity would admit the
tube-limit subsequence just analyzed, on which all error constants
are bounded. For slab-lens minimizers the exact value is \(S(v)\).
With (3) this proves (2).

## 5. A deformation with controlled slope at fixed small volume

We need to preclude repeated exchanges of optimality inside the
\(O(v^{4/3})\) layer. We show that for any fixed \(\delta>0\) there
exist \(v_\delta,h_\delta>0\) and \(C_\delta<\infty\) such that at
every \(a\in J,\ 0<v<v_\delta\) admitting a non-slab-lens minimizer,
there is a number \(p_a\) with
\[
 \begin{gathered}
       |p_a-G'(a)|\le\delta,\\
       I_v(a+h)\le I_v(a)+p_a h+C_\delta h^2
                         \quad (|h|<h_\delta).              \tag{12}
 \end{gathered}
\]
The parameter \(v\) must stay fixed **exactly**. For this step use
the original partition, not the cut one.

Take any sequence of such minimizers with \(v\to0\). Extract as
before so \(A\) tends in measure to a solid tube \(U\) of volume
\(a_0\) and radius \(R_0=\sqrt{a_0/\pi}\), axis \(t\).
The probability measures \(\chi_E\,dx\,dt/v\) have a subsequential
weak limit \(\mu\). Its marginal on the axial circle has an atom.
Here is a direct verification. Put \(g(t)=|E_t|\) for the original
chamber. By (4),
\[
     |Dg|(T^1)=O(v^{2/3}),\qquad
     \|g\|_\infty=O(v^{2/3}),\qquad
     \int\sqrt g\,dt=O(v^{2/3}).
\]
The last bound is from slicing and small-area isoperimetry on \(T^2\)
as in [S, §3]. For a sufficiently small fixed \(\tau>0\), the mass
of \(g\) on \(\{g\le2\tau v^{2/3}\}\) is at most
\(\sqrt{2\tau}\,v^{1/3}\int\sqrt g\le v/2\).
By BV coarea choose a level in
\((\tau v^{2/3},2\tau v^{2/3})\) whose superlevel set has uniformly
bounded perimeter on the circle. It is a union up to null sets of a
bounded number of intervals, of total length \(O(v^{1/3})\) and
carrying at least half the mass. After extraction some intervals
with mass at least a fixed fraction of \(v\) collapse to a point.
This gives an atom by testing closed neighborhoods of that point.

Thus there exists a smooth periodic \(\psi\) with
\(\int\psi'(t)\,d\mu\ne0\), since the axial marginal is not uniform
and every smooth function of mean zero is a periodic derivative.
Take the axial field \(Y=\psi(t)\partial_t\). Choose a smooth radial
field \(X\) pointing with speed one normally outward along
\(\partial U\), supported in a small annulus there and independent of
\(t\). Use the two-parameter diffeomorphisms \(\Psi_{s,l}\) given by
the successive time \(s,l\) flows of \(X,Y\). At zero the Jacobian
matrix of
\[
             (s,l)\longmapsto
                (|\Psi_{s,l}(A)|,\ |\Psi_{s,l}(E)|/v)
\]
tends to
\[
        \begin{pmatrix}
           2\pi R_0&0\\
           \int\operatorname{div}X\,d\mu&\int\psi'\,d\mu
        \end{pmatrix}.
\]
Indeed volume derivatives integrate the divergences, and
\(\int_U\psi'=0\). The matrices are therefore uniformly invertible.
The volume maps have uniformly bounded second derivatives near zero,
even in the second row, since one integrates the smooth volume Jacobian
against a probability measure there. Hence on a common interval of
\(h\) we can solve for volumes \((a+h,1)\) in these normalized
coordinates with parameters zero at \(h=0\) and uniformly bounded
first and second derivatives. This is the quantitative inverse
function theorem, or follows by taking a ball where the derivative
differs from its central value by less than half the reciprocal
inverse norm and using contraction, then implicit differentiation.

Interface areas of the deformed partitions also have uniformly
bounded second derivatives there, by integrating the smooth tangential
Jacobian against bounded interface measures. The first derivatives
at zero tend to \((2\pi,0)\), those of the limiting tube. To justify
this, on each chamber the indicator derivatives converge weakly as
vector measures and their total variations converge in mass, by §1.
Thus the first variation integrals of
\(\operatorname{div}X-\nu^T(DX)\nu\) and the analogous expression
for \(Y\) converge. Explicitly, the variation measures converge weakly
by localized lower semicontinuity. For the two large chambers extend
the limiting smooth outer normal to a smooth vector field bounded
by one on the torus. Expanding the squared difference from that
field and integrating against the chamber variation measure shows
that the difference tends to zero in squared integral, by the two
weak convergences. The small chamber contributes \(o(1)\).
Summing with factor \(1/2\) gives the assertion. On the tube, the
radial variation differentiates \(2\pi R\), and the axial flow
preserves \(U\).

By the chain rule the area slope along the volume correction tends
to \(1/R_0=G'(a_0)\). Taylor expansion proves (12) along the extracted
sequence, with uniform finite constants there. This implies the
global uniform statement: otherwise for fixed \(\delta\) take
successive counterexamples to \(v_\delta=h_\delta=1/j,\ C_\delta=j\)
and extract as above.

## 6. A single onset with coexistence and a corner

Take \(\delta=1/2\) in (12). For \(a\) in \(J\) having a non-slab-lens
minimizer, every sufficiently small **negative** \(h\) with \(a+h\in J\)
gives
\[
                         I_v(a+h)<I_v(a)\le S(v)
\]
because \(G'(a)>2\), with the allowed step size uniform. Consequently
the set of \(a\) in \(J\) admitting a non-slab-lens minimizer extends
downwards to the left end of \(J\), by iteration. All points strictly
below its supremum in \(J\) have strict inequality. The set is nonempty
by (3) at \(.30\), and misses a neighborhood of \(.34\) by [S].
Write \(a_c(v)\) for its supremum, in the interior for all sufficiently
small \(v\) by the same comparisons. At \(a_c(v)\) itself,
\(I_v(a_c(v))=S(v)\), since strict inequality would give a non-slab-lens
minimizer and persist to the right by (12).

A non-slab-lens minimizer really does exist at this endpoint. For all
small \(v\), the chambers \(A\) of such minimizers in \(J\) stay a
fixed positive \(L^1\) distance from the family of coordinate slabs.
If not, take \(v\to0\); the tube-limit conclusion of §1 contradicts
compactness of the slab family and the fact that a round solid tube
of these volumes is not a slab. In a slab lens the chamber \(A\)
differs from a slab by volume \(v/2\). Thus, for fixed sufficiently
small \(v\), take minimizers from below, pass to an \(L^1\) limit by
BV compactness and use lower semicontinuity. Its cost is at most
\(S(v)\), hence it minimizes at \(a_c(v)\), and the separation shows
it is not a slab lens. The slab lens also minimizes there. Outside
\(J\) the downward and upward conclusions persist: for \(a<.30\)
a disjoint tube of volume \(a\) and ball of volume \(v\) have cost
at most \(G(.30)+(36\pi)^{1/3}v^{2/3}<2\) and fit uniformly; for
\(a>.34,\ b\ge a\), apply [S].

At coexistence, (3) and (11) give \(G(a_c(v)+v/2)=2+O(v^{4/3})\).
This proves the location in (1). The tube-limit assertion follows
by §1 as well.

For the slope, (12) and the constant upper comparison \(S(v)\) at
points with slab-lens minimizers give local upper quadratic supports
with bounded slopes and common remainder bound \(C_\delta\) throughout
\(J\). Comparing at both ends of a short interval gives continuity.
The symmetric second difference is at most \(2C_\delta h^2\), hence
\(I_v(a)-C_\delta a^2\) is locally concave by midpoint concavity.
Thus both one-sided slopes at the threshold exist. Use (12) for a
non-slab-lens minimizer at \(a_c(v)\) and also at \(a_c(v)-h\)
for small \(h>0\); taking the difference quotient from the left gives
\[
                |D_-I_v(a_c(v))-G'(a_c(v))|\le\delta .
\]
This holds for every fixed \(\delta>0\) once \(v\) is small enough.
Since \(G'(1/\pi)=\pi\), it proves (1), the right slope being zero.

## Sources and scope

* [S] [The slab lens for one small chamber on the cubic three-torus](https://github.com/blakestone-x/math/blob/7a209c53fa87f82d79380a39346fa6d1b8b3869f/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md),
  especially the equality argument in §§3–4.
* [A] M. Carrión-Álvarez, J. Corneli, G. Walsh and S. Beheshti,
  [Double Bubbles in the Three-Torus](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  Conjecture 3.4, p. 84. The historical wording does not prescribe
  a numerical value for “moderate” or the transition layer in (1).
* [O] OpenAI, [The Isoperimetric Conjecture for the Cubic Flat Three-Torus](https://github.com/openai/math/blob/adc7f1241b42e322a6451854ab7e4b4c146bf78a/preprints/The-Isoperimetric-Conjecture-for-the-Cubic-Flat-Three-Torus-September-24-2026/article.pdf),
  Theorem 1.1, p. 1 (single chamber).
* [L] G. Lawlor, [Double bubbles for immiscible fluids in Euclidean space](https://arxiv.org/pdf/1212.4580),
  Definition 6.1 and Theorem 9.1, applied in dimension two.
* [D] A. Braides, S. Conti and A. Garroni,
  [Density of polyhedral partitions](https://arxiv.org/pdf/2105.14530),
  Theorem 2.1 and Corollary 2.4.
* [W] R. Neumayer, [A strong form of the quantitative Wulff inequality](https://www.math.cmu.edu/~rneumaye/StrongFormWulff%20final.pdf),
  §1.1, classical Wulff inequality for general surface tensions.
* BV conventions: L. Ambrosio, N. Fusco and D. Pallara, *Functions
  of Bounded Variation and Free Discontinuity Problems*, Oxford, 2000,
  Chapters 3–4 (compactness, slicing, chain rule, coarea, traces,
  rectifiable partitions).

A December 17, 2026 screen of slab-lens and cylinder-lens transition,
weighted double bubble, and small-chamber formulations found the
historical conjecture and the inputs above. No priority, external
peer review or formal verification is asserted. The limiting tube
is a statement about the bulk chamber in measure, not an assertion
that the precise finite-volume competitor below onset has the
conjectured topology.
