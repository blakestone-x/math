# Sharp strip stability: circular waves and a distant half-lens

## 1. Statement

In $R=(0,1)\times(0,H)$ prescribe $n\ge2$ areas $A_i\ge 63/100$
summing to $H$. Use measurable partitions $E=(E_1,\ldots,E_n)$ with
those labeled areas, modulo null sets. Write
$$
N=n-1,\qquad L=\tfrac12\sum_i P(E_i;R),\qquad
\varepsilon=L-N,\qquad
d=\min_S\sum_i |E_i\triangle S_i|,
$$
where $P$ denotes relative perimeter and $S$ ranges over the horizontal
strip partitions with the prescribed areas in all possible orders.
By the [uniform strip theorem](../uniform-many-area-rectangle-strips-1601/theorem.md),
$N$ is the minimum of $L$ and precisely these strips realize it.

A chamber is **indecomposable** if it cannot be split modulo null sets
into two disjoint positive-area sets whose relative perimeters sum to
its relative perimeter. This is a measure-theoretic condition; adding
null connecting threads does not enforce it.

Put
$$
c_0=\frac{\pi}{3}-\frac{\sqrt3}{4},\qquad \kappa=2\sqrt{c_0}.
$$
For $0<e<10^{-4}$ define $\lambda=\lambda(e)$ and $B(e)$ by
$$
\frac{\arcsin(\lambda/2)}{\lambda/2}=1+e,\qquad
B(e)=\frac{1+e-\sqrt{1-\lambda^2/4}}{2\lambda},
\qquad 0<\lambda<1/20.
$$
Set $B(0)=0$. These definitions give $B(e)\sim\sqrt{e/6}$ at zero.

**Theorem.** For $0<\varepsilon<10^{-4}$ set $e=\varepsilon/N$.

1. For **indecomposable chambers**, for every $n$ and every choice of
   the areas, the exact maximum of $d/2$ at this excess is $NB(e)$.
2. For **arbitrary chambers**, including disconnected ones,
   $$
   \frac d2\le
   \max\left\{NB(e),\left(\frac N{\kappa^2}+50\right)\varepsilon^2\right\}.
   \tag{1}
   $$
   Whenever the first term is at least the second, the exact maximum
   is $NB(e)$. In particular this holds for $N\varepsilon^3\le1$.
3. In both exact-maximum statements, all maximizers are as follows.
   Choose any strip order and move its $j$th cut $y=H_j$ to
   $$
   y=H_j+\sigma_j u_\lambda(x),\qquad
   \sigma_j\in\{-1,1\},\qquad H_j=\sum_{i\le j} A_i
   \tag{2}
   $$
   with labels indexed in this order. The signs are independent.
   Here $u_\lambda$ is given on $0\le x\le 1/2$ by
   $$
   u_\lambda(x)=
   \frac{\sqrt{1-\lambda^2x^2}-\sqrt{1-\lambda^2/4}}{\lambda},
   \qquad u_\lambda(1-x)=-u_\lambda(x).
   $$
   Each profile consists of two circular arcs.
4. For **equal prescribed areas**, the supremum of $d/2$ over arbitrary
   chambers at this excess is at least
   $$
   \max\left\{NB(e),\frac N{\kappa^2}\varepsilon^2\right\}.
   \tag{3}
   $$
   Thus (1) and (3) differ by at most $50\varepsilon^2$ uniformly in
   $n$ and the common area. The transition of the leading terms occurs
   at $N\varepsilon^3\sim\kappa^4/6$. We do not determine the exact
   maximum throughout the second regime or claim the second lower
   example is sharp for each unequal area vector.

The distance is divided by two because then it measures the area
assigned the wrong label in the best strip comparison. With shorter
side $w$, apply the theorem after dividing areas and $d$ by $w^2$ and
lengths by $w$. Zero excess is the strip theorem.

The two effects are different. Nearly flat cuts can all oscillate;
the best such disturbance is (2). A small half-lens cut from the first
interface can instead carry part of the **last** label. Its area is
quadratic in the extra length, but replacing that area in the other
labels shifts almost every cut. The proof allocates perimeter between
these effects rather than summing their separate worst cases.

## 2. A one-dimensional calibration

In integrals over $0<x<1$ put $\tau(x)=\min(x,1-x)$ and
$$
G(t)=\int_0^1\sqrt{1-t^2\tau^2}\,dx,\qquad
E(t)=\int_0^1(1-t^2\tau^2)^{-1/2}\,dx-1.
$$
Then $E(t)=\arcsin(t/2)/(t/2)-1$ for $0<t\le1$ and
$2G(t)=1+E(t)+\sqrt{1-t^2/4}$. Since $\int\tau^2=1/12$,
$E(t)\ge t^2/24$; it increases strictly from zero. This proves existence
and uniqueness of $\lambda$ and $\lambda\le\sqrt{24e}<1/20$. Write
$$
\rho=\sqrt{1-\lambda^2/4},\qquad U=\frac{1-G(\lambda)}{\lambda},
\qquad V=\frac e\lambda.
$$
Pointwise comparison of $1-\sqrt{1-z}$ and
$(1-z)^{-1/2}-1$ for $0\le z\le\lambda^2/4$ gives
$$
\tfrac34 V\le\rho V\le U\le V,\qquad
B(e)=U+V\ge e/\lambda+\lambda/24\ge\sqrt{e/6}.
\tag{4}
$$
Expansion at zero gives $E(t)\sim t^2/24$ and $B(e)\sim\sqrt{e/6}$.

For a measurable $s:[0,1]\to[-1,1]$ let
$$
m=\int_0^1s,\quad a=|m|,\quad \beta=1-a^2,\qquad
S(x)=\int_0^x(s(t)-m)\,dt.
$$
Then $S(0)=S(1)=0$, and $|S|$ is stochastically bounded above by
$\beta\tau$: for $b\ge0$ and $\beta>0$,
$$
|\{x:|S(x)|>b\}|\le(1-2b/\beta)_+.
\tag{5}
$$
On each excursion interval of length $\ell$, the absolute value is
bounded by a tent with up and down speeds $1-m,1+m$ in some order.
The superlevel length there is at most $(\ell-2b/\beta)_+$. Sum over
the disjoint excursions. If $\beta=0$, $S=0$ throughout. In particular
$\|S\|_\infty\le\beta/2$ and
$$
\int_0^1\sqrt{1-\lambda^2 S^2}\,dx
\ge G(\lambda\beta)\ge1-\lambda\beta^2 U.
\tag{6}
$$
The second inequality uses convexity in $z$ of $1-\sqrt{1-z}$ and its
value zero at zero.

## 3. Cores and the price of the other faces

First work with the finite polygonal networks and exact areas in
[the strip theorem, §§1–5](../uniform-many-area-rectangle-strips-1601/theorem.md).
Only this step needs its charge certificate. We use the following facts
from that proof for $\varepsilon<10^{-4}$:

* Every label has a unique face spanning the two walls $x=0,1$, its
  **core**. Spanning means incident to an open interval of each wall.
* The sum of the perimeters of the other faces, **including** the ends
  $y=0,H$ but omitting the two walls, is at most $2\varepsilon$.

Choose simple interior paths spanning the width in the cores, with
endpoints on the walls. They are disjoint and order the cores from
bottom to top. Call the bands between paths $j$ and $j+1$ middle bands;
there are two outer bands as well. Group all noncore faces, called
satellites, by edge adjacency, irrespective of label. Each group $F$
lies in a single band and is adjacent to at least one core. Indeed
generic paths transverse to edges connect the entire adjacency graph.
No core can cross another core's path. Hence in a middle band a group
can meet only the two corresponding cores along edges, and in an outer
band only the end core. These separation statements use simple
crosscuts, not monotonicity in $x$.

Write $v_F$ for the area of a group, $p_F$ for its **relative**
perimeter after merging its faces, and $w_F$ for the length of its
horizontal projection. Its interior after merging is connected. The
perimeter including the ends is at least $2w_F$ by vertical slicing
and at most $2\varepsilon$ by the second fact above. Thus no group
meets both walls. Define
$$
T_F=\begin{cases}
p_F-w_F,&F\text{ in a middle band},\\
p_F,&F\text{ in an outer band}.
\end{cases}
$$
We claim
$$
p_F\le2T_F,\qquad T_F\ge\kappa\sqrt{v_F}.
\tag{7}
$$
For a middle group incident to neither wall the second bound improves
by a factor $\sqrt2$.

A middle group meets neither end, so $p_F\ge2w_F$. For its second
bound use the lens argument of
[the three-area theorem](../three-equal-areas-all-rectangles-1593/theorem.md).
Measure $x$ from the possible free wall or a projection endpoint, and
choose $\eta w_F=\sqrt3/2$. Integrate
$1\ge\eta x\nu_x+\sqrt{1-\eta^2 x^2}|\nu_y|$ with outward unit normal
$\nu$ on the paid boundary. Divergence and vertical slicing give
$$
p_F-w_F\ge \eta v_F+2\int_0^{w_F}\sqrt{1-\eta^2 x^2}\,dx-w_F
=\frac{\sqrt3\,v_F}{2w_F}
+\left(\frac{2\pi}{3\sqrt3}-\frac12\right)w_F\ge\kappa\sqrt{v_F}.
$$
If neither wall is met, center $x$ at the projection midpoint and
double $\eta$; this doubles the area term while preserving the integral,
proving the improvement. For an outer group reflection in at most two
adjacent free sides and planar isoperimetry give
$p_F\ge\sqrt{\pi v_F}\ge\kappa\sqrt{v_F}$.

Give every group to one of its adjacent cores. The repaired chambers
are connected and have no new edges. Only consecutive chambers can
share an edge and the ends see only the corresponding end chambers,
again by separation. Put
$$
\delta=\sum_F v_F,\qquad r=\sum_F\kappa\sqrt{v_F},
\qquad T=\sum_F T_F,\qquad \delta\le r^2/\kappa^2.
$$
For middle band $j$ let $w_j=\sum_{F\text{ there}}w_F$,
$T_j=\sum_{F\text{ there}}T_F$; in particular $w_j\le T_j$.
Let $D_j$ be the original direct edges between cores $j,j+1$ and set
$z_j=\operatorname{length}(D_j)-1+w_j$. The interface of the repaired
prefix of the first $j$ chambers consists of $D_j$ and some group
boundary arcs in band $j$. Every generic vertical line cuts the prefix
boundary, so outside the group projections the cut must be direct.
Thus $z_j\ge0$. Counting all original direct edges and all group
exteriors once, ignoring internal edges of groups, yields
$$
0\le r\le T\le\varepsilon,\qquad \sum_j z_j\le\varepsilon-T.
\tag{8}
$$

For a cut let its vertical variation be the integral of $|\nu_x|$
over its length; its horizontal variation uses $|\nu_y|$. These two
variations have Euclidean norm at most the length by the triangle
inequality. The direct part has horizontal variation at least $1-w_j$,
so vertical variation at most
$\sqrt{(1-w_j+z_j)^2-(1-w_j)^2}\le\sqrt{3z_j}$.
Including group arcs, the vertical variation $Y_j$ of the repaired
prefix boundary satisfies
$$
Y_j\le\sqrt{3z_j}+2T_j<.02.
\tag{9}
$$

## 4. Estimating the distance without assuming graph interfaces

For $1\le j\le N$ let $P_j$ be the repaired prefix, $\Gamma_j$ its
interior boundary, and $M_j$ its symmetric-difference area from
$(0,1)\times(0,H_j)$, in the repaired order. The repair changes at most
$\delta$ area and the difference of two consecutive prefixes is a
chamber. Consequently
$$
d/2\le\delta+\sum_j M_j.
\tag{10}
$$
For a single prefix suppress subscripts when harmless. Let $f(x)$ be
its vertical slice length, $k(x)$ the number of crossings of $\Gamma_j$
on this slice. At generic abscissas $k$ is positive and odd, since the
prefix contains the bottom and excludes the top. The cuts partition the
repaired network up to vertices; each costs at least one and the total
is at most $N+\varepsilon$. Thus $\int k\le1+\varepsilon$ for each
prefix. Call a slice bad if $k>1$. There exists a good slice. Every
generic slice differs from this fixed good one in length of symmetric
difference at most $Y_j$: membership can change only at ordinates in the
vertical projection of the boundary. Since the good slice is a bottom
interval, the symmetric difference of any slice with its own bottom
interval of length $f(x)$ is at most $2Y_j$, and zero on good slices.
Therefore
$$
M_j\le\int_0^1|f-H_j|\,dx+2Y_j|\{k>1\}|.
\tag{11}
$$

Take $s=\operatorname{sign}(f-H_j)$ in §2. With outward prefix normal
$\nu$, the divergence formula applied to $(S(x),0)$ gives
$$
\int_0^1|f-H_j|\,dx
=m\left(\int_0^1 f\,dx-H_j\right)+\int_{\Gamma_j} S\nu_x\,ds
\le a\delta+\int_{\Gamma_j}S\nu_x\,ds.
\tag{12}
$$
The area difference of a prefix is at most $\delta$ and the horizontal
field has zero flux on the rectangle boundary. Lipschitz $S$ suffices
by ordinary polygonal integration.

Let $b_j$ be the measure of bad abscissas outside the projections of
groups in this band. On $D_j$ integrate the inequality
$$
1\ge\lambda S\nu_x+\sqrt{1-\lambda^2 S^2}\,|\nu_y|.
\tag{13}
$$
In the projection term outside the group projections, every slice counts
at least once, bad ones at least three times. Dropping the projections
costs at most $w_j$ in the one-copy integral. By (6),
$$
\int_{D_j}S\nu_x\,ds
\le z_j/\lambda+\beta_j^2 U-2\rho b_j/\lambda.
\tag{14}
$$
Here $a_j,\beta_j$ refer to this prefix. The negative term absorbs
$2Y_j b_j$ in (11) by (9). The remaining bad slices cost in total at most
$$
\sum_j 2Y_j w_j
\le 2\sqrt3\,T\sqrt{\varepsilon-T}+4T^2
\tag{15}
$$
by (8)–(9) and $\sum_j w_j\le T$.

The remaining flux in (12) comes from parts of group exteriors in middle
bands. If $F$ meets a wall, $|S|\le2w_F$ on its boundary by the endpoint
values and $|S'|\le2$. Such terms sum in absolute value to at most
$\sum_F 2w_Fp_F\le4T^2$, the sum here over these middle groups.
For a middle group meeting neither wall use $|S|\le1/2$ and
$$
T_F-\kappa\sqrt{v_F}\ge(1-1/\sqrt2)T_F
\ge(1-1/\sqrt2)p_F/2.
$$
Their total contribution is at most $4(T-r)$. No group exterior is paid
twice because distinct prefix cuts have no common edge. Combining
(8), (10)–(15), and $\delta\le T^2/\kappa^2\le T^2$, we obtain
$$
\frac d2\le
\sum_{j=1}^N\left(a_j\frac{r^2}{\kappa^2}+\beta_j^2 U\right)
+\frac{\varepsilon-T}{\lambda}
+2\sqrt3\,T\sqrt{\varepsilon-T}+9T^2+4(T-r).
\tag{16}
$$

## 5. Comparing the two effects

Set
$$
D=\max\left\{B(e),\frac{\varepsilon^2}{\kappa^2}
+\frac{50\varepsilon^2}{N}\right\},\qquad
g=D-\frac{\varepsilon^2}{\kappa^2},\qquad q=\frac r\varepsilon.
$$
For one prefix, $a\in[0,1]$ and $\beta=1-a^2$. Since $q^2\le q$,
$D\ge U+V\ge2U$, and $1-\beta^2\ge a^2$,
$$
\begin{aligned}
D-\big((1-q)V+a q^2\varepsilon^2/\kappa^2+\beta^2 U\big)
&\ge(1-q)Ua^2+q\big((1-a)D-\beta^2U+a g\big)\\
&\ge(1-q)Ua^2+q\big(\tfrac25(1-a)U+g/5\big)\\
&\ge q(1-q)U/3+qg/5.
\end{aligned}
\tag{17}
$$
Indeed $\beta^2=(1-a)(1-a)(1+a)^2$ and
$\max_{0\le a\le1}(1-a)(1+a)^2=32/27<6/5$.
It follows that $(1-a)D-\beta^2U\ge(2/5)(1-a)D$.
Use $D\ge2U$ and $D\ge g$ on half of this bound each. For the last line
$a^2+(2/5)(1-a)\ge9/25>1/3$.

Summing (17) and using (4), the margin of $ND$ over the main terms
of (16), **including** $4(T-r)$ but **excluding** the square-root
error and $9T^2$, is at least
$$
\frac{r(\varepsilon-r)}{4\varepsilon\lambda}
+10r\varepsilon+(T-r)(1/\lambda-4)
\ \ge\
\frac{T(\varepsilon-T)}{4\varepsilon\lambda}+10T\varepsilon.
$$
The replacement of $r$ by $T$ costs at most
$(T-r)(1/(4\lambda)+10\varepsilon)$, covered since
$\lambda<1/20$ and $\varepsilon<10^{-4}$. Finally
$$
2\sqrt3\,T\sqrt{\varepsilon-T}
\le\frac{T(\varepsilon-T)}{4\varepsilon\lambda}
+12\varepsilon\lambda T.
$$
As $T\le\varepsilon$, this proves the slightly stronger finite estimate
$$
d/2\le ND-\tfrac25\varepsilon T .
\tag{18}
$$
In particular, (1) follows. If $N\varepsilon^3\le1$, then
$$
\frac{\sqrt{N\varepsilon^3}}{\kappa^2}
+50\sqrt{\varepsilon^3/N}<.40805<1/\sqrt6
$$
using $1/\kappa^2<.408$ from $\pi>3.14$ and $\sqrt3<1.733$.
By (4) the first branch then dominates.

## 6. Measurable chambers and equality

By the [exact-area bridge, §6](../uniform-many-area-rectangle-strips-1601/theorem.md),
every finite-perimeter partition under consideration admits finite
networks with exactly its prescribed areas converging in measure, with
lengths converging to $L$. This uses the polyhedral density theorem of
[Braides, Conti and Garroni](https://arxiv.org/abs/2105.14530) and
the local area and vertex corrections in the strip theorem. We fix $n$ and
the data when taking limits. The approximating excesses converge to
$\varepsilon$ and eventually lie in $(0,10^{-4})$. Since $d$ is a
minimum over finitely many orders it is continuous in measure. This
proves (1) in the full class. If $D=B(e)$ and $d/2=NB(e)$, (18) forces
$T\to0$ and hence $\delta\to0$ in these approximations. No strict gap
between the branches is needed.

For **indecomposable** chambers, $\delta\to0$ regardless of the branches.
Indeed, otherwise pass to a subsequence with some original label's
satellite area bounded below. Split that approximating label into its
core and the rest. Their relative perimeters add, since faces of a label
have no shared edges. By bounded variation compactness both parts
converge along a further subsequence in measure, and the limiting core
has positive area by $A_i\ge.63$ and (8). For clarity, compactness here
also follows by extending the polygonal sets by zero. Their full
perimeters are bounded by their relative perimeters plus the rectangle
boundary length. Translation by a vector $h$ changes each indicator in
$L^1$ by at most $|h|$ times this bound by slicing parallel to $h$.
Averaging on a grid of mesh $b$ therefore approximates all of them in
$L^1$ to $O(b)$ by integration over the possible displacements in a cell.
The averages lie in a bounded finite-dimensional set at each fixed mesh.
This gives compactness, with indicator limits by a.e. subsequences.
Lower semicontinuity holds for each part and all other labels. Since
the total perimeter sums converge, and the original label's perimeter
is at most the sum for the two limits, equality is forced. This
contradicts indecomposability.

It remains to analyze **any** such approximations with $\delta\to0$.
Pass to a subsequence with a single repaired strip order. In this
paragraph use the same $\lambda=\lambda(\varepsilon/N)$, fixed at the
limiting data, on every approximant. Apply (13) to each **whole**
repaired cut $\Gamma_j$; no group projections are removed. With
$h(x)=\sqrt{1-\lambda^2 S(x)^2}$ define three nonnegative errors
$$
\mathcal A_j=\int_{\Gamma_j}(1-\lambda S\nu_x-h|\nu_y|)\,ds,\qquad
\mathcal B_j=\int_0^1 h\,dx-G(\lambda\beta_j),\qquad
\mathcal C_j=\int_0^1 (k-1)\,dx.
$$
Here $S,h,k$ depend on the cut and approximant. Equations (6), (11),
(12) and projection on the whole cut give, with
$e_j=\operatorname{length}(\Gamma_j)-1$,
$$
M_j\le\delta+e_j/\lambda+\beta_j^2 U
-\frac{\mathcal A_j+\mathcal B_j}{\lambda}
-(\rho/\lambda-Y_j)\mathcal C_j .
\tag{19}
$$
Indeed the extra projected copies contribute at least $\rho\mathcal C_j$
and $2|\{k>1\}|\le\mathcal C_j$. The coefficient of $\mathcal C_j$
in the subtracted term is bounded away from zero by (9).
Sum (19) and use (10) and $\sum e_j\le\varepsilon+o(1)$ to get
$d/2\le NB(e)$ in the limit.

If equality holds, (19) forces all three errors and $m_j$ to tend to
zero for every cut, the latter because $1-\beta_j^2\ge m_j^2$.
Pass to uniformly convergent subsequences of the primitives $S$ by
their common Lipschitz bound and endpoint conditions. Each limit is
1-Lipschitz since $m_j\to0$. Thus its absolute value is at most $\tau$;
$\mathcal B_j\to0$ and $\lambda>0$ force equality with $\tau$ in
absolute value everywhere. A continuous such function is
$\sigma_j\tau$ for one sign $\sigma_j$.

On each cut the integral of
$|(\nu_x,|\nu_y|)-(\lambda S,h)|^2$ is $2\mathcal A_j\to0$.
Lengths are bounded and $h\ge\rho>0$. Thus for any smooth test
function $\psi$ compactly supported in $(0,1)$,
$$
\begin{aligned}
\int_0^1 f\psi'\,dx
&=\int_{\Gamma_j}\psi\nu_x\,ds
=\int_{\Gamma_j}\psi\,\frac{\lambda S}{h}|\nu_y|\,ds+o(1)\\
&\longrightarrow \int_0^1\psi\,
\frac{\sigma_j\lambda\tau}{\sqrt{1-\lambda^2\tau^2}}\,dx,
\end{aligned}
$$
by projection and $\mathcal C_j\to0$. The prefix slice lengths converge
in $L^1$ because the repaired prefixes converge in measure to the
corresponding original prefixes. Their limit has mean $H_j$ and the
distributional derivative just determined, so it equals
$H_j+\sigma_j u_\lambda$. Each limiting prefix is the subgraph of
this height: the error from bottom rearrangement is at most
$Y_j\mathcal C_j\to0$ as in (11). This proves necessity in (2).

## 7. Realizing both scales

**Circular waves.** For (2), $\|u_\lambda\|_\infty=
\lambda/(4(1+\rho))<.01$ and the mean vanishes. Hence all cuts are
disjoint and all areas exact. The chambers are connected open regions
up to null sets and are indecomposable: in a perimeter-additive split,
the triangle inequality for derivative measures has equality on every
Borel set. Both parts therefore have zero variation in the open region,
so their indicators are constant there, as is also seen by mollifying
on interior balls and using connectedness.
The derivative of $u_\lambda$ is
$-\lambda\tau/\sqrt{1-\lambda^2\tau^2}$. Thus each cut has length
$1+e$ and
$$
\int_0^1 |u_\lambda|\,dx=(G(\lambda)-\rho)/\lambda=B(e).
$$
The moved area compared with the original order is $NB(e)$ since the
disturbed neighborhoods of distinct cuts are disjoint.

No other order improves this distance, even for unequal prescribed
areas. A competing strip for a given label translates its original
slot $[b,b+A_i]$ by some $t$. Write $u_-,u_+$ for the lower and upper
endpoint displacements of that chamber, each either zero or a signed
wave, hence each with median zero. For $|t|\le A_i/2$ the vertical
overlap is positive on every column and equals
$$
A_i+(u_+-u_-)/2-(|u_+-t|+|u_--t|)/2 .
$$
Its integral is maximized at $t=0$ by the median property. If
$|t|>A_i/2$ the overlap is at most $A_i/2+.01<A_i-.02$, smaller than
at zero. Thus the original strips maximize every overlap separately,
proving (2) is sufficient.

**Remote half-lens.** Take equal areas $A\ge.63$ and $n\ge3$. Set
$$
R_0=\frac{\varepsilon}{2c_0},\qquad
w_0=\sqrt3 R_0/2,\qquad v=c_0 R_0^2=\frac{\varepsilon^2}{\kappa^2}.
$$
Move the first cut to $y=A+v/2$. On $0\le x\le w_0$ replace this cut by
the two arcs
$$
y=A+v/2\ \pm\big(\sqrt{R_0^2-x^2}-R_0/2\big)
$$
and give the enclosed half-lens to label $n$. Move all later cuts
to $y=jA+v$. The lens has area $v$ by integration, half on each
side of its midline. The first two areas are restored exactly, as are
the translated intermediate areas and the last area including the lens.
The excess is $2\pi R_0/3-w_0=2c_0R_0=\varepsilon$.

With equal areas the slots are fixed and each label occupies more than
half its own slot, so the original order maximizes every overlap. Each
label from $2$ through $n$ has area $v$ outside its own slot: the
second protrudes above its slot, intermediate labels translate, and the
last has the lens. The first protrudes by at least $(1-w_0)v/2$ in
area on the straight part. In particular $d/2\ge Nv$.
When $n=2$, (3) already follows from the waves and (4). This finishes
the theorem.

For the numerical constants, the extremal profile and the scope of the
two branches, see [the supplementary diagnostics](check.py) and
[their replay](replay.txt). The proof uses inequalities, not numerical
optimization. See [sources and limitations](prior-art.md).
