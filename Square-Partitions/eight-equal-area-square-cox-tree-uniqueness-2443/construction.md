# Eight equal areas: an explicit tree with circular arms

In $Q=(-1/2,1/2)^2$ count each interior interface once and omit the walls. This is the normalization $L=\frac12\sum_i P(E_i;Q)$. Every decimal bound is rational.

**Construction.** There is a straight-edge tree partition into eight equal areas with $3.60783<L<3.60784$. There is also a pressure-balanced circular-arc tree with eight equal areas and
$$
 3.597842892054345519790824<L_{\rm tree}<3.597842892054345519790825.
$$
These are feasible lengths, not identified optima.

[Cox and Flikkema, *The minimal perimeter for N confined deformable bubbles of equal area* (2010), Fig. 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) give the numerical eight-region tree candidate. See also [Cox's table, p. 4](https://users.aber.ac.uk/sxc/MINPICS/best_candidates_1.pdf#page=4). With the exterior counted once and each cell scaled to unit area, the conversion is $\sqrt8(4+L)$. The circular construction gives a number in $(21.48994,21.48995)$, consistent with their rounded 21.490. We credit the candidate geometry to that work. The numerical table is not used to verify the area or length.

## 1. Incidence and straight comparison

Write $t=1/2$, $m=1/8$. Place
$$
 A=(a,0),\quad B=(b,c),\quad U=(p,t),\quad V=(t,q)
$$
with $0<a<p<b<t$ and $0<q<c<t$. Put the horizontal segment from $(-a,0)$ to $A$ between the two middle vertices. Use four reflected copies of each of the three arcs $AB,BU,BV$, by reflection in the coordinate axes, giving 13 edges altogether. There are four corner faces and four other faces called the top, bottom, right and left caps. The top and bottom caps share the middle segment. Each corner meets its two adjacent caps along the two arms at its $B$ vertex. Each radial link (a copy of $AB$) separates two adjacent caps.

For straight edges choose $a=.051,\ b=.165,\ c=.171$ and
$$
 p=\frac{m-(a+b)c}{t-c}-b,\qquad q=\frac{m-(b-a)c}{t-b}-c .
$$
The inequalities above hold, so the coordinate rectangles of the links and arms give an embedding, as also detailed for the arcs below. The top and right cap areas are respectively
$$
 (p+b)(t-c)+(a+b)c,\qquad (q+c)(t-b)+(b-a)c .
$$
These follow by splitting each cap at its pair of $B$ vertices into a trapezoid and a trapezoid or triangle. Both areas are exactly $m$. Reflection gives that area also for the other two caps. The four corners are congruent and together have area $1-4m=4m$. The length
$$
 2a+4\left(\sqrt{(b-a)^2+c^2}
 +\sqrt{(p-b)^2+(t-c)^2}+\sqrt{(q-c)^2+(t-b)^2}\right)
$$
gives the first claim by rational square-root enclosures in [upper.py](upper.py).

## 2. A circular system

For a counterclockwise turn take positive signed curvature. Set
$$
 S(s)=\sin(s)/s,\quad C(s)=(1-\cos(s))/s,\quad
 H(s)=(s-\sin s)/(2s^2),
$$
with continuous values at zero. A circular arc of length $r$, initial angle $\alpha$ and signed turn $s$ has displacement $rR_\alpha(S(s),C(s))$, where $R_\alpha$ is rotation by $\alpha$. The signed area added to its directed chord is $r^2 H(s)$ by sector minus triangle.

Use unknowns $(\delta,l,u,v)$, set $\gamma=\pi/6-\delta$ and specify the three arcs by

| Directed arc | Length | Initial tangent angle | Signed turn |
|:--|--:|--:|--:|
| $A\to B$ | $l$ | $\pi/3$ | $-\delta$ |
| $B\to U$ | $u$ | $\pi/2+\gamma$ | $-\gamma$ |
| $B\to V$ | $v$ | $-\delta$ | $\delta$ |

The displacements give
$$
 \begin{aligned}
 c&=\tfrac l2(\sqrt3 S(\delta)-C(\delta)),&
 b&=t-vS(\delta),\\
 a&=b-\tfrac l2(S(\delta)+\sqrt3 C(\delta)),&
 p&=b-u C(\gamma),\qquad q=c-v C(\delta).
 \end{aligned}
$$
Define $\mathcal R$ by the left sides of
$$
 \begin{aligned}
 c+uS(\gamma)-t&=0,\\
 (p+b)(t-c)+(a+b)c-2u^2H(\gamma)-2l^2H(\delta)-m&=0,\\
 (q+c)(t-b)+(b-a)c+2(l^2-v^2)H(\delta)-m&=0,\\
 \gamma lv-\delta u(l+v)&=0 .
 \end{aligned} \tag{1}
$$
The first places $U$ on its wall. The next two prescribe the actual top and right cap areas: in the positive boundary of the top cap both links and both arms have negative turn. For the right cap the two links have positive turn and both arms negative. The last equation requires $\gamma/u=\delta/l+\delta/v$.

## 3. Exact local existence

[upper.py](upper.py) records the rational vector $z_0$ named **center** and integer matrix **pre**. With $P$ the latter divided by $10^6$ and $r=10^{-30}$ the checker gives
$$
 \|P\mathcal R(z_0)\|_\infty<10^{-35},\qquad
 \sup_{\|z-z_0\|_\infty\le r}\|I-PD\mathcal R(z)\|_\infty<10^{-4}.
$$
The matrix norm is maximum absolute row sum. Hence $P$ is nonsingular, and $z\mapsto z-P\mathcal R(z)$ is a contraction from the closed cube to itself since $10^{-35}+10^{-4}r<r$. There is exactly one zero of (1) **in this cube**.

All values and first derivatives are propagated by rational intervals with the product rule. Integer square roots at scale $10^{50}$ enclose radicals, and the first 36 terms of the arctangent series and next-term bounds give $\pi$ using $16\arctan(1/5)-4\arctan(1/239)$. For $S,C,H$ use the first 18 terms indexed by $j=0,\ldots,17$ of
$$
 (-1)^j\frac{s^{2j}}{(2j+1)!},\qquad
 (-1)^j\frac{s^{2j+1}}{(2j+2)!},\qquad
 (-1)^j\frac{s^{2j+1}}{2(2j+3)!}
$$
respectively. Each argument has magnitude at most one and each first derivative of an argument at most two in magnitude. Alternating-series bounds on the tails, decreasing from the first omitted term, give errors at most $3/36!$ in each value and composed first derivative. The checker includes these intervals before further operations.

## 4. Embedding, equilibrium, areas and length

The strict bounds on that cube are
$$
 \begin{array}{c|ccccc}
 &a&b&c&p&q\\ \hline
 {\rm lower}&.055&.173&.174&.111&.150\\
 {\rm upper}&.056&.174&.175&.112&.151
 \end{array}
 \qquad
 \begin{array}{c|ccccc}
 &\delta&l&u&v&\gamma\\ \hline
 {\rm lower}&.145&.210&.333&.327&.378\\
 {\rm upper}&.146&.211&.334&.328&.379
 \end{array}
$$
In particular the middle segment has positive length. The link $AB$ travels strictly right and up in $[a,b]\times[0,c]$. Arm $BU$ travels left and up within $[p,b]\times[c,t]$; arm $BV$ travels right and down within $[b,t]\times[q,c]$. A coordinate derivative may vanish at the final wall tip, without affecting strict monotonicity. They meet only at $B$. Their copies have disjoint interiors in the other quadrants, meeting on the horizontal axis only at the prescribed middle vertices. The segment between them has no other contacts. Tips are distinct, on open sides, and all other points lie strictly inside. This proves an embedding with exactly eight faces and also shows that replacing any arms by chords preserves the incidence.

The three outgoing angles at $A$ are $\pi/3,\pi,5\pi/3$. At $B$ they are $-\delta,2\pi/3-\delta,4\pi/3-\delta$. The terminal arm tangents are vertical at $U$ and horizontal at $V$. Thus angles at junctions are $120^\circ$ and tips are orthogonal. With corner pressures zero, top and bottom pressures $-\gamma/u$, and left and right pressures $-\delta/v$, each signed curvature is the pressure on the left minus the pressure on the right. For the radial link this is exactly the last equation of (1); the middle segment separates equal pressures.

The area equations now apply to the actual faces. The top and right caps have area $m$, hence each cap does by reflection. All four corners are congruent and the remainder has area $4m$. This gives all eight masses exactly. The length is $2a+4(l+u+v)$, enclosed as claimed in [the replay](upper.txt).
