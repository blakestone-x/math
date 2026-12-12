# Uniform stability across the Y–strip transition for thirds of a rectangle

## 1. The two-family bound and its consequence

Normalize the shorter side to one. In $R=(0,1)\times(0,H)$ let $E$
be a measurable partition into three equal areas, modulo null sets, with
$L=\tfrac12\sum_i P(E_i;R)$ counting the internal interfaces once.
We impose no regularity or connectivity hypothesis. Write
$$
a=H/3,\quad C=\pi/6+\sqrt3/4,\quad H_0=3(1-C/2),\qquad
M_Y=2a+C,\quad M_S=2,\quad m=\min(M_Y,M_S).
$$
The [three-area theorem, batch 1593](../three-equal-areas-all-rectangles-1593/theorem.md)
gives the minimum $m$ and classifies the minimizers. We use its crossing,
repair, field and approximation arguments below. The two comparison
families, with **all** rectangle isometries and label permutations, are:

* $S$: the horizontal strips with cuts at $a,2a$.
* $Y$: the trunk from $(1/2,0)$ to $(1/2,h)$ with
  $h=2a-\pi/6+\sqrt3/4$, and two arms. The left one has ordinate
  $2a-C+\sqrt{1-x^2}$ for $0\le x\le1/2$; reflect it for the right arm.

Both families are admissible throughout the interval below. For
$i\in\{Y,S\}$ let $g_i=M_i-m$ and $d_i(E)$ be the minimum of
$\sum_j|E_j\triangle F_j|$ over $F$ in family $i$.

**Theorem.** For $1.560\le H\le1.569$ one has
$$
L-m\ \ge\ \min\{g_Y+c\,d_Y(E)^2,\ g_S+c\,d_S(E)^2\},
\qquad c=10^{-6}.
\tag{1}
$$
The coefficient of each family gap is **one**; the displayed $c$ is
deliberately conservative. In particular the two-family estimate is
uniform even where the minimizing family changes.

For $H\ne H_0$ let $d_{\rm opt}$ denote distance to the actual minimizing
family, and define its best reciprocal stability constant by
$$
B(H)=\sup_{E:\,0<L(E)-m<\infty}\frac{d_{\rm opt}(E)^2}{L(E)-m}.
$$
Set
$$
I=\int_C^1\sqrt{1-u^2}\,du,\quad D(H)=2a+6I,\quad
g=|M_Y-M_S|=\tfrac23|H-H_0|.
$$
Then the following bounds hold on both sides:
$$
\frac{D(H)^2}{g}\le B(H)\le\frac{D(H)^2}{g}+\frac1c.
\tag{2}
$$
In particular
$$
B(H)=\frac{\tfrac32(2-C+6I)^2}{|H-H_0|}+O(1),\qquad
\tfrac32(2-C+6I)^2=1.79584464430756\ldots .
\tag{3}
$$
At $H_0$ the distance to the **union** of the families has reciprocal
constant at most $1/c$. The singularity in (3) arises from competition
between distinct configurations, not a vanishing local estimate for
either one.

## 2. Uniform reduction, including above the crossover

First use the finite polygonal networks of 1593, §1, with distinct
labels across every edge and exact areas. Write $\eta=L-m\ge0$.
If $\eta>.001$ then the minimizing branch gives (1) immediately since
$d_i\le2H$. Suppose henceforth $\eta\le.001$. The two inequalities
we need simultaneously are
$$
L\le M_Y+\eta,\qquad L\le 2+\eta .
\tag{4}
$$
In particular, the bound $L\le2+\max(0,L-M_Y)$ would be unjustified
above the crossover.

In the scalar estimates of 1593, §§2–3, use the **actual** $a=H/3$
and $M_Y$, without truncating $a$ at $H_0/3$. All their upper budgets
are valid by the first inequality of (4). Here is a separate check.
For $.520\le a\le .523$ let
$$
D_*=.11,\quad 0\le\delta\le D_*,\quad s=\sqrt{\pi a},\quad
B_0=2M_Y-1-2s,\quad f_a(D_*)=\sqrt{\pi(a-D_*)}+\sqrt{\pi D_*}-s,
$$
$$
t=\sqrt{\pi(a-\delta)},\quad p=\min(1,t),\quad
r=\sqrt{\pi\delta}/3,\qquad \kappa=2\sqrt{\pi/3-\sqrt3/4}.
$$
Throughout this rectangle $t>1$ and
$$
\begin{array}{ll}
.45-B_0>.008,&(\sqrt2-1)s-B_0>.089,\\
f_a(D_*)-B_0>.003,&a/2-D_*>.149,\\
1+\kappa\sqrt{a-\delta}+r-M_Y>.130,&p+t+r-M_Y>.279,\\
(1+\sqrt2)t+p+2r-2M_Y>.089,&.87-(M_Y-t)>.006 .
\end{array}
\tag{5}
$$
All left sides are concave, as in 1593; in particular $f_a(D_*)-B_0$
equals $\sqrt{\pi(a-D_*)}+\sqrt{\pi D_*}+s+1-2M_Y$.
The four corner tests and all guard calculations below are included
in [check.py](check.py), with [replay](replay.txt).

For clarity, the use of the earlier reduction is as follows. A label
crosses if one face meets opposite walls in open intervals. Exactly two
crossings are excluded by the lens estimate and (5). If all three
cross, make no repair, setting $L'=L$, $\delta=r=0$. Otherwise at most
one crosses. The available excess over the one-crossing and uncrossed
perimeter baselines is at most $B_0+2\eta$. The core selection and
concave satellite budget of 1593, §2, therefore give total satellite
area $\delta<D_*$ by the first two rows of (5). Reassign each
edge-connected satellite group to a core sharing greatest boundary
length, as there. This changes at most $\delta$ area and gives connected
chambers of areas within $\delta$ of $a$, with
$$
L'\le L-r .
$$
The sum of positive losses is at most $\delta$. The last two rows
of (5) exclude exactly two crossings, an off-wall chamber, two separate
cuts, and a Y with tips on fewer than three walls, by 1593, §3.
Thus either all three labels cross or the repaired network is a Y with
tips on three distinct walls.

## 3. The crossing alternative

The crossed span is 1: span $H$ would cost at least $2H>2+\eta$ by
projection. Hence $e_S=L-2$ satisfies $0\le r\le e_S\le\eta$ and
$\delta\le9e_S^2/\pi$. Use the vertical slicing of 1593, §5. If $X,Z$
are total absolute horizontal and vertical variations of the network
in this alternative, $2\le X$ and $X^2+Z^2\le(2+e_S)^2$. Slices with
more than two cuts have abscissa measure at most $e_S$. Every other
generic slice has the same order of labels by separation of the three
crossing paths. The oscillation of each label's slice length is at most
$Z$ and its mean differs from $a$ by at most $\delta$. Thus each good
slice has both separating heights within $Z+\delta$ of the strip heights,
using the bottom and top labels. Bad slices and undoing repair then give
$$
d_S\le4(Z+\delta)+2H e_S+2\delta\le9\sqrt{e_S}.
\tag{6}
$$
This proves (1) in the crossing alternative with the full cost $g_S$.

## 4. The Y alternative: removing the field cap

Use the notation of 1593, §4. Rotate so that the tips are on the left,
right and bottom, and scale both coordinates by the reciprocal width
$1/W$, with $W=1$ or $H$. The oriented arms $U,V,T$ run from the walls
to $(x,y)$, where $x\le1/2$ by reflection. The lengths in these coordinates
satisfy
$$
(\ell_U+\ell_V)/2\le(L'-t)/W<.87,\qquad
\ell_T\le L'/W-1\le1+\eta .
$$
Use (5) for the first and the **second** inequality of (4) for the last.
Put $d_0=1/2-x$,
$$
k=\min\{2d_0,1/(2+2\eta)\},\quad
k_*=\min\{2d_0,1/2\},\quad
\alpha=1+k,\quad\beta=1-k,\quad\gamma=2k .
$$
In the horizontal coordinate $u$ from each side's own wall, the side
fields are $F=(\sqrt{1-\mu^2u^2},-\mu u)$ with $\mu=\alpha,\beta$
respectively. In left-wall coordinates the trunk field is
$F=(-\gamma v,\sqrt{1-\gamma^2v^2})$ at ordinate $v$.
They are defined throughout: $\gamma\ell_T\le1$, $\beta\le1$ and
$\alpha u_{\max}\le(1+2d_0)(.87-d_0)<.94$ on the left. Let $S_0$
be the sum of $\int(1-\tau\cdot F)\,ds$ over the arms with unit tangent
$\tau$. Write $G(z)=\int_0^1\sqrt{1-z^2q^2}\,dq$ and
$$
Q=xG(\alpha x)+(1-x)G(\beta(1-x))-C,\qquad
J=y(G(\gamma y)-1+2kd_0).
$$
Let $Q_*$ use $k_*$ in place of $k$. As in 1593,
$Q_*\ge0$, $|Q-Q_*|\le\eta/2$ and
$$
J\ge2kd_0y[1-(4-\pi)(1+\eta)^2]\ge0.
$$
Here the derivative bound for $G$ is needed only up to $.501$, since
both arguments with $k_*$ are at most $1/2$ and $|k-k_*|\le\eta/2$.
The exact field identity of 1593, equation (3), and the area-loss
bound $\alpha A+\beta B\ge2a-3\delta/2$ for the two terminal areas yield
$$
L-M_Y\ge(W-1)(C-2a/W)+.09\sqrt\delta
+W(Q_*+J+S_0)-W\eta/2 .
\tag{7}
$$
Indeed $r-3\delta/(2W)\ge(\sqrt\pi/3-1.5\sqrt{.11})\sqrt\delta$.
If $W=H$ the orientation term exceeds $.15$ since $2a/H=2/3$,
contradicting $L-M_Y\le\eta$. Thus $W=1$, and
$Q_*+J+S_0\le1.5\eta$. On every arm,
$$
\int|\tau-F|\,ds\le\sqrt{2\ell S_0}<2.5\sqrt\eta
$$
for $\eta>0$, with a non-strict inequality at zero.

**Excluding the other zero of $Q_*$.** If $x\le1/4$, the right-hand
argument of $G$ for $Q_*$ is $(1-x)/2\in[3/8,1/2]$.
Since $-G'(u)\ge u/3\ge1/8$ there, we have
$Q_*\ge(1-x)x/16\ge3x/64$. Also $J\ge.03y$ since
$k=1/(2+2\eta)$ and $d_0\ge1/4$. Thus $x\le32\eta$ and
$y\le50\eta$. The left field's horizontal component exceeds $.34$.
The trunk field's vertical component is nonnegative, so integrating
from any point to the junction gives $v\le y+2.5\sqrt\eta\le.13$.
This makes the trunk field's vertical component greater than $.99$.
Consequently
$$
\ell_U+\ell_T\le
\frac{32\eta+2.5\sqrt\eta}{.34}
+\frac{50\eta+2.5\sqrt\eta}{.99}<.47 ,
$$
contrary to the uncrossed terminal perimeter bound $\ell_U+\ell_T\ge t>1$.

We now have $x>1/4$, so $Q_*=G(1/2-2d_0^2)-G(1/2)\ge d_0^2/4$
by the same derivative bound. Hence $2d_0\le\sqrt{24\eta}<.155$,
so the cap is inactive: $k=k_*=2d_0$. In the exact identity $Q=Q_*$
with **no error**. Returning to (7) before the replacement of $Q$ gives
$$
\eta\ \ge\ e_Y:=L-M_Y\ \ge\
.09\sqrt\delta+d_0^2/4+J+S_0\ \ge0 .
\tag{8}
$$
This is the step paying the full gap even when $M_Y>2$.

## 5. Explicit distance bound for the Y

Write $b=\sqrt{e_Y}\le\sqrt{.001}$. We have $\delta\le b$,
$d_0\le2b$, $|\mu-1|\le4b$, $\gamma\le8b$ and
$\int|\tau-F|\,ds\le2.1b$ on each arm by (8) and $\ell\le2.001$.
For the right arm $u_{\max}\le.87+d_0$ by the same
horizontal-travel estimate as on the left. Thus on both sides
$\mu u\le.95$ and $.87\le\mu\le1.13$.

On a side arm of length $\ell$ put
$$
\theta=\arcsin(\mu u),\qquad Z=v-\cos\theta/\mu,\qquad
\theta_*=\theta(\ell)=\arcsin(1/2-2d_0^2).
$$
Their derivatives along the field are $\mu$ and 0. The gradients have
norm at most $1.13/\sqrt{1-.95^2}$, giving
$$
\int_0^\ell|\theta'-\mu|\,ds\le8b,\qquad
\int_0^\ell |Z'|\,ds\le8b,\qquad
|\theta_*-\pi/6|\le10b^2\le b .
\tag{9}
$$

We recover the junction height from the left terminal area $A$.
Let $\Phi(t)=(t-\sin t\cos t)/2$, so
$\Phi'(t)=\sin^2 t$ and $\Phi(\pi/6)=\pi/12-\sqrt3/8<.05$.
The second estimate in (9) implies
$$
\left|\int_U v\,du-xy-\frac{\Phi(\theta_*)}{\alpha^2}\right|
\le8b\ell_U.
$$
Indeed replace $v$ by $y+(\sqrt{1-\alpha^2u^2}-\cos\theta_*)/\alpha$
and use its antiderivative even when $u$ backtracks.
Since $y\le1.001$, $\alpha\ge1$ and $|1/\alpha^2-1|\le8b$,
$$
\left|\int_U v\,du-\frac y2-\Phi(\pi/6)\right|
\le(8\cdot2.001+2\cdot1.001+1+8\cdot.05)b<20b
$$
for $b>0$. On the trunk $\int_T|du|\le(8\cdot1.001^2+2.1)b\le11b$,
so $|\int_Tv\,du|\le12b$. Use
$A=\int_U v\,du-\int_T v\,du$, $|A-a|\le\delta$, and
$a=h/2+\Phi(\pi/6)$ to obtain $|y-h|\le66b$.
All bounds with zero right-hand side are understood non-strictly.

At normalized arclength $f\in[0,1]$,
$|\theta(f\ell)-f\theta_*|\le8b$ by integrating $\theta'-\mu$
against $\mathbf1_{[0,f\ell]}-f$. Therefore the side position is within
$100b$ of
$$
(0,h)+(\sin(f\pi/6),\cos(f\pi/6)-\sqrt3/2).
$$
Explicitly (9) gives error $8b$ from the expression
$(0,y)+(\sin\theta,\cos\theta-\cos\theta_*)/\mu$.
Removing the factor $1/\mu$ costs at most $10b$ since the vector has
norm at most 2 and $|1/\mu-1|\le5b$. Replacing the angles costs
$9b+b$ and the height costs $66b$. For the trunk,
$\int_T|\tau-(0,1)|\,ds\le(2.1+8\sqrt2\cdot1.001^2)b\le14b$.
In particular $|\ell_T-y|\le14b$. Integrating back from the junction
at normalized arclength $f$ gives distance at most
$(14+2+66+14)b$ to $(1/2,fh)$.

To convert this uniform displacement $R_*=100b$ into area, close each
chamber boundary with its wall intervals, matching the corners. For two
corresponding polygonal paths, join matching subdivision points. Each pair
of corresponding segments of lengths $l_1,l_2$ sweeps two triangles of
combined area at most $R_*(l_1+l_2)/2$: triangulate the parameter ribbon
along a diagonal and use the endpoint displacement for each altitude.
The triangles need not be disjoint. Outside their union the two closed
curves have the same winding number by this piecewise linear homotopy.
Corresponding wall segments sweep no area. For curved paths take inscribed
polygons at common refinements, including all original bends. Lengths
do not increase, and winding numbers converge off the limiting curves
by uniform convergence, so the bound passes to the limit. Each internal
arm occurs on two boundaries. Undoing repair,
$$
d_Y\le R_*(L'+M_Y)+2\delta\le405\sqrt{e_Y}
\tag{10}
$$
because $L',M_Y\le2.001$ by (4), (8).

Together (6) and (10) imply (1) for the finite networks, since
$405^2<10^6$. For any fixed $H$ in the interval use the exact-area
finite-network approximation of 1593, §7. Both comparison distances
are continuous in measure as minima over finite families. The estimate
therefore passes to every finite-perimeter partition, and infinite
perimeter is immediate.

## 6. The separation and the bounded remainder

For the bottom-trunk Y, either side chamber fills its half of the
bottom strip because $h>a$. The portion above $2a$ has area
$$
\int_0^{\sqrt{1-C^2}}\big(\sqrt{1-x^2}-C\big)\,dx
=\int_C^1\sqrt{1-u^2}\,du=I
$$
by changing the slicing direction. Here $\sqrt{1-C^2}<1/2$ and
$2a+1-C<H$. The intersections with bottom, middle and top strips have
area matrix
$$
\begin{pmatrix}
a/2 & a/2-I & I\\
a/2 & a/2-I & I\\
0 & 2I & a-2I
\end{pmatrix}.
$$
Assigning the third chamber to the top, middle or bottom gives matched
areas $2a-3I,\ a/2+3I,\ a/2$, respectively. The first is largest since
$a>4I$. The summed symmetric difference at optimal assignment is thus
$2(3a-(2a-3I))=D(H)$. By symmetry, every member of either family has
this distance to the other family.

At $H\ne H_0$ the nonminimizing model tests $B(H)$ from below with
deficit $g$ and distance $D(H)$. For the upper bound in (2), either
(1) gives $d_{\rm opt}^2/(L-m)\le1/c$, or $L-m\ge g+c t^2$ with
$t$ the distance to the other family. In the latter case the triangle
inequality and Cauchy–Schwarz give
$$
\frac{d_{\rm opt}^2}{L-m}
\le\frac{(D(H)+t)^2}{g+c t^2}
\le\frac{D(H)^2}{g}+\frac1c.
$$
This proves (2) and (3), since $D(H)=2-C+6I+2(H-H_0)/3$.
The coefficient on each gap in (1) cannot be increased while keeping
a fixed positive distance coefficient on an interval crossing $H_0$:
test the rival model as $g\downarrow0$.

There is also a localization consequence. For $0<g<cD(H)^2$,
any competitor attaining at least the rival's test quotient $D(H)^2/g$
must use the rival branch in (1). Solving the preceding comparison gives
$$
t\le\frac{2D(H)g}{cD(H)^2-g},\qquad
0\le L-m-g\le g\big(2t/D(H)+t^2/D(H)^2\big).
$$
Thus near the transition such competitors are $O(g)$ from the rival
family and have additional cost $O(g^2)$.

**Comparison.** Deng, Li and Liu,
[arXiv:2610.08644v2, §8.5](https://arxiv.org/html/2610.08644v2#S8.SS5),
give a competing-family estimate and linear degeneration for the
two-phase three-dimensional cube with varying volume. Their Theorem 8.4
has a common prefactor; their local equation (8.37) already keeps the
full model gap, and Corollary 8.5 gives two-sided linear order. We do
not claim the general idea is new. Here the data vary by planar
aspect ratio, with three equal chambers, and the explicit separation
and leading coefficient are particular to the Y and strip geometries.
See [sources and reproduction](prior-art.md).
