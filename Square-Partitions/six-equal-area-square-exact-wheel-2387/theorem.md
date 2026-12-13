# Six equal areas in a square: identifying and isolating the minimizing wheel

Let $Q=(0,1)^2$. The relative interface length of a partition into six measurable regions of area $1/6$ each is
$$
 L=\frac12\sum_{i=1}^6P(E_i;Q).
$$
The square boundary does not contribute. Write $L_6$ for the infimum.

**Wheel theorem (computer-assisted).** There exists exactly one pressure-balanced pentagonal wheel of six equal areas and length below $2.94$, up to square symmetries, relabeling and null sets. It has a reflection axis. The exact ten arc lengths are the first ten coordinates of the unique root specified in §§2–6; all are positive and their sum lies strictly between
$$
 2.939946251606914297\qquad\text{and}\qquad 2.939946251606914298.
$$
Here and below every terminating decimal used as a bound is a rational number.

**Global corollary, using the minimizer-topology theorem.** Given the [companion theorem on all minimizers](../six-equal-area-square-minimizer-topology-2383/penalty.md), this wheel uniquely minimizes $L$ among **all** measurable equal-area partitions in the above sense. In particular the interval just displayed contains $L_6$. The proof of the wheel theorem, including existence of a physical partition, does not require the companion's topology or regularity conclusions. The global corollary does.

[Cox and Flikkema, *The minimal perimeter for N confined deformable bubbles of equal area* (2010), Fig. 1, Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf) give the numerical candidate. Their convention is unit area per bubble, counting the outside once; our length gives $\sqrt6(4+L)$ in that convention, consistent with the tabulated $16.999$. The candidate is not a discovery of this note. Neither their drawing nor that rounded number is an input to the proof.

The method is to bound each edge using a separate weighted isoperimetric inequality, then use a small electrical network to bound **every** possible turn. These global bounds permit nine rounds of exact linear inequalities. A Jacobian test on the resulting box and a separate contraction test inside it certify uniqueness and existence, respectively. No symmetry assumption, minor-arc assumption or floating-point root search is used to omit competitors.

## 1. Orientation and pressure balance

A pentagonal wheel here has a simple internal five-edge cycle and exactly five additional edges (arms) from its successive vertices to wall tips. Each exterior region contains exactly one corner in its wall interval except one region, whose interval lies in a single open side. Rotate that side to the bottom. Number the tips $T_0,\ldots,T_4$ counterclockwise, starting at the left of the two bottom tips. Thus their walls are bottom, bottom, right, top, left. Write $V_i$ for the cycle vertex joined to $T_i$. The exterior chamber $i$ has wall arc $T_i$ to $T_{i+1}$; $F$ is the central chamber. Subscripts on the exterior chambers and tips are taken modulo five.

In a pressure-balanced wheel, each arm goes orthogonally into the square, and the three edges at each $V_i$ meet at $120^\circ$. Edges are segments or circular arcs, and their signed curvatures, oriented with one chamber on the left, are the pressure of that chamber minus the pressure of the one on the right, for a single set of chamber pressures. For the arm orientation $T_i\to V_i$ and cycle orientation $V_i\to V_{i+1}$, use these variables:

| Quantity | Arm $i$ | Cycle edge $i$ |
|:--|:--|:--|
| Length | $d_i$ | $l_i$ |
| Signed total turn | $t_i$ | $f_i$ |
| Signed curvature | $k_i=p_{i-1}-p_i$ | $q_i=p_F-p_i$ |

Write $x=(d,l)$, $w=(t,f)$, $K=(k,q)$, concatenating the five entries of each displayed list in order. Thus the root vector is $z=(x,w,K)\in\mathbb R^{30}$.

We have
$$
 t_i=d_i k_i,\qquad f_i=l_i q_i,\qquad k_i=q_i-q_{i-1},\qquad
 f_i+t_i-t_{i+1}=\delta_i,\qquad
 \delta=\frac{\pi}{6}(-2,1,1,1,1). \tag{1}
$$
For the last identity traverse exterior chamber $i$ positively: take its wall arc, arm $i+1$ inward, cycle edge $i$ in reverse and arm $i$ outward. There are two right-angle turns at the wall tips, two turns of $\pi/3$ at the triple junctions and, for $i\ne0$, a right-angle turn at the square corner. The total signed turning is $2\pi$. This gives the identity as a real equality, **not modulo** $2\pi$. In particular no long-arc branches can be lost by trigonometric inversion.

## 2. A length box covering every short wheel

Here is the weighted form of [the graph-dependent isoperimetric bound, §§1 and 4](https://github.com/blakestone-x/math/blob/b510b94f3bb04dd499bd3ef3a3e51ca7d043a601/Square-Partitions/six-equal-area-square-bounds-and-connected-topology-2377/theorem.md). Give each of the six chambers a compact convex polygon $P_j$, possibly a point or segment. For each edge $e$ with chambers $i,j$ on its sides let $b_e$ bound every $|u-v|$ with $u\in P_i,\ v\in P_j$. For each wall normal $n$ let $a_n$ be the maximum of $u\cdot n$ over all polygons of chambers meeting that wall. Then
$$
 \sum_e b_e x_e\ \ge\ 2\sum_j\sqrt{|P_j|/6}-\sum_n a_n. \tag{2}
$$
Indeed the planar anisotropic isoperimetric inequality bounds the integral of the support function of $P_j$ against the chamber's outward normal from below by $2\sqrt{|P_j|/6}$. Translation has zero total flux, so no origin convention is needed. Sum over chambers; along a shared edge the two supports in opposite normals sum to at most $b_e$. Each wall has length one. This proves (2) without requiring a shape assumption beyond the chamber incidences.

For each $e$ among $0,2,3,5,6,7$ in the ordered list $x$, and each sign $s=\pm1$, use an independent list of six polygons with integer vertices. Put $D=10^6$ and use capacity $b$ on every edge except the distinguished one, whose capacity is $b+sD$. The integer $b\ge D$ depends on the list. For twice the hull areas $R_j$ the right side of (2) is at least
$$
 C=\sum_j\left\lfloor\sqrt{R_j/3}\right\rfloor-\sum_n a_n.
$$
Since $L<147/50$, we obtain $sD x_e\ge C-147b/50$. [lengths.py](lengths.py) checks [all 12 lists](edges.json) by integer hulls, squared distances of all relevant vertex pairs and exact wall maxima. The four wall lists are $(4,0,1),(1,2),(2,3),(3,4)$; their outward normals are down, right, up, left respectively. Reflection in the vertical midline takes admissible wheels to admissible wheels, exchanging $d_0,d_1$ and $d_2,d_4$, and also $l_1,l_4$ and $l_2,l_3$. Thus the bounds for one edge also apply to its reflected partner; we do not assume the wheel itself is symmetric.
$$
 \begin{aligned}
 100x&\ \ge\ (24,24,10,11,10,\ 25,4,19,19,4),\\
 100x&\ \le\ (47,47,35,33,35,\ 45,37,52,52,37).
 \end{aligned} \tag{3}
$$

### The 1,024 corners suffice for all turn and curvature bounds

Let $B$ have first five columns $\mathbf e_i-\mathbf e_{i-1}$ and last five columns $\mathbf e_i$ in $\mathbb R^5$. Then (1) says
$$
 K=B^Tq,\qquad w=\operatorname{diag}(x)K,\qquad
 M(x)q=\delta,\qquad M(x)=B\operatorname{diag}(x)B^T.
$$
All $x$ in (3) are positive, so $M$ is positive definite. Its determinant is separately affine in the ten lengths: varying one length adds a matrix of rank one. For a column $b_j$ of $B$,
$$
 \det M\ K_j=-\det\begin{pmatrix}M&\delta\\ b_j^T&0\end{pmatrix}.
$$
This too is separately affine, and it is independent of $x_j$, since a change in $x_j$ adds multiples of the last row to the first five rows. Hence the numerators of both $K_j$ and $w_j=x_jK_j$ are separately affine over the same positive determinant. Such quotients are bounded by their minimum and maximum over the vertices, for instance by multilinear interpolation of numerator and denominator separately.

The checker solves the 1,024 systems at the corners of (3) by rational elimination after factoring out $\pi/6$. It uses
$$
 \widehat\pi=3.1415926535897932384626433832795,\qquad
 |\pi-\widehat\pi|<10^{-30},
$$
checking this by the alternating series and $\pi=16\arctan(1/5)-4\arctan(1/239)$. The resulting intervals are rounded out to multiples of $10^{-8}$. In particular $|w_j|<1$ and $|K_j|<3$ throughout the initial box for the true solutions. Conditions (3) and these turn and curvature intervals define the first 30-dimensional box. They hold for every pressure-balanced wheel in question.


## 3. Ten geometric equations

Write $u_i$ for the direction of positive travel along the wall at tip $T_i$ and $n_i$ for its inward normal (rotate $u_i$ counterclockwise by $\pi/2$). Use the entire functions
$$
 H(s)=\frac{\sin s}{s},\qquad
 A(s)=\frac{s-\sin s\cos s}{2s^2},\qquad H(0)=1,\quad A(0)=0.
$$
In the frame $(u_i,n_i)$ the vertex $V_i$ lies at perpendicular distance
$$
 h_i=d_iH(t_i)
$$
from that wall, with wall coordinate relative to $T_i$ equal to $-d_i(1-\cos t_i)/t_i$, interpreted by continuity. This follows by integrating the rotating unit tangent of arm $i$.

The outgoing cycle tangent at $V_i$ makes an angle $\pi/6+t_i$ with $u_i$: the inward arm's final direction is $\pi/2+t_i$, and the outgoing cycle tangent is turned clockwise by $\pi/3$ from it, by trivalence and the chosen cyclic order. Its turn along the cycle edge is $f_i$. Define
$$
 \gamma_i=\frac{\delta_i+t_{i+1}-t_i}{2},\qquad
 \beta_i=\frac{\pi}{6}+\frac{\delta_i}{2}+\frac{t_i+t_{i+1}}{2},
 \qquad
 (X_i,Y_i)=l_iH(\gamma_i)(\cos\beta_i,\sin\beta_i). \tag{4}
$$
On solutions of (1), $\gamma_i=f_i/2$, so the chord $V_{i+1}-V_i$ has components $(X_i,Y_i)$ in the frame $(u_i,n_i)$. Formula (4) defines our smooth functions even off the constraint (1): the chord uses the two **arm** turns, while the signed area correction below uses the **cycle** turn. Equivalently the unit chord components are the integrals from $s=0$ to $1$ of cosine and sine of
$$
 \pi/6+s\delta_i+(1-s)t_i+s t_{i+1}. \tag{5}
$$

Set $m_i=h_i+Y_i$ and $n_i^*=h_{i+1}+X_i$. For $i=1,2,3,4$ the two walls meet at a corner. In the frame based at that corner, $V_i=(-n_i^*,h_i)$ and $V_{i+1}=(-h_{i+1},m_i)$. Thus the feet on the two walls lie at distances $n_i^*,m_i$ from that corner. Equating the coordinates along the four unit sides, and imposing the common-wall normal displacement for edge 0, gives five equations:
$$
 m_0=h_1,\qquad m_4+X_0+n_1^*=1,\qquad
 m_i+n_{i+1}^*=1\quad(1\le i\le3). \tag{6}
$$
These positions are uniquely determined by the lengths and turns, not merely up to translation.

The signed area between each arm and the perpendicular through its end vertex, closing along the wall and going inward on the arm, is
$$
 a_i=d_i^2 A(t_i).
$$
For instance with origin at the tip, at fraction $s$ of the arm the coordinates are $d_i(\cos(st_i)-1,\sin(st_i))/t_i$. Integrating the horizontal displacement from the foot against the vertical differential gives the displayed value. The signed area between the cycle arc and its reverse chord is
$$
 g_i=\frac{l_i^2}{2} A(f_i/2)
     =\frac{l_i^2(f_i-\sin f_i)}{2 f_i^2},
$$
by sector minus triangle, again taking the continuous value at zero.

Replacing the arms by perpendiculars and cycle arcs by chords gives signed baseline areas
$$
 D_0=\tfrac12(h_0+h_1)X_0,\qquad
 D_i=m_i n_i^*-\tfrac12 X_iY_i\quad(1\le i\le4).
$$
The second formula is the corner rectangle minus its cut-off triangle, or follows directly from the determinant formula at the coordinates above. The signs hold without a foot-order assumption. Adding back the signed areas in the traversal of §1 gives the other five equations:
$$
 D_i+a_{i+1}-a_i-g_i=1/6\qquad(0\le i\le4). \tag{7}
$$
The remaining central area follows by subtraction for an embedded wheel. Equations (1), (6), (7) constitute our square system of 30 real equations. In particular the use of (6) in the derivation of the baseline areas is legitimate: off the zero set it just specifies which smooth extension of the equations we check.

## 4. Rational contraction of the full candidate box

[contract.py](contract.py) and [duals.json](duals.json) rule out everything outside a much smaller box by valid inequalities. This step is global, not a numerical iteration toward a nearby root.

### Enclosing the unit-angle functions

The 25 unit features, in order, are
$$
 H(t_i),\quad H(\gamma_i)\cos\beta_i,\quad H(\gamma_i)\sin\beta_i,
 \quad A(t_i),\quad A(f_i/2)/2
$$
in five blocks of length five. Let $c_j,r_j$ be the midpoint and radius of each turn interval. For each unit feature $U$, let $v,b$ be the obtained rational approximations to its value and gradient at $c$. Impose both sides of
$$
 |U-v-b\cdot(w-c)|\le E+10^{-24}. \tag{8}
$$
The second-order errors $E$ used for those five blocks are respectively
$$
 \frac{r_i^2}{6},\quad
 \frac{r_i^2+r_i r_{i+1}+r_{i+1}^2}{6},\quad
 \frac{r_i^2+r_i r_{i+1}+r_{i+1}^2}{6},\quad
 \frac{(|c_i|+r_i)r_i^2}{5},\quad
 \frac{(|c_{5+i}|+r_{5+i})r_{5+i}^2}{80}.
$$
Indeed $H(t)=\int_0^1\cos(st)\,ds$, so $|H''|\le1/3$. For the two chord components apply the scalar trigonometric remainder of at most half the squared angular increment in (5), then integrate. Finally
$$
 A(t)=\int_0^1(1-s)\sin(2st)\,ds,\qquad |A''(t)|\le\frac25 |t|,
$$
using $|\sin(2st)|\le2s|t|$. This gives both area remainders by rescaling.

The center evaluations are rational. In (4) use $\widehat\pi$ in place of $\pi$, and use the first 23 terms indexed by $j=0,\ldots,22$ of the series for sine and cosine and
$$
 H(t)=\sum_{j\ge0}\frac{(-1)^j t^{2j}}{(2j+1)!},
 \qquad A(t)=\sum_{j\ge0}\frac{(-1)^j 2^{2j+1}t^{2j+1}}{(2j+3)!}.
$$
Differentiate the same finite sums for derivatives. The checker enforces argument magnitudes at most 2, and at most 1 for $A$. In each case the tail for either value or first derivative is bounded by
$\sum_{e\ge46}(e+1)2^e/e!<10^{-39}$, by the factorial ratio. Substitution of $\widehat\pi$ changes a chord component or any of its turn derivatives by at most $10^{-30}$ by (5). The product and chain rules in (4) use bounded factors (the exact individual factors and their first derivatives have magnitude at most one). Rounding the resulting values and gradient entries to multiples of $10^{-26}$ therefore leaves error below $10^{-25}$ each. At most two gradient entries are nonzero per feature and the turn radii are below one. The extra $10^{-24}$ in (8) covers all these approximation errors. For a separate interval on $U$, use $v$ plus or minus the right side of (8) and $\sum_j |b_j|r_j$.

### Linear inequalities and checked multipliers

Embed the 30 variables in a vector $y$ of length 110. In order the blocks are:

1. $z=(x,w,K)$;
2. 25 scaled features $(h,X,Y,a,g)$;
3. the 25 unit features;
4. the ten squares of lengths;
5. 20 product slots for the baseline areas.

Actual values have $|y_j|\le4$ by (3), the initial angular bounds and the integral formulas, with unused slots set to zero. Each round places the current 30 box bounds, $\sum x_j\le147/50$, the linear relations of (1) with $10^{-30}$ tolerance for the $\delta_i$'s, and the five width equations (6) into a list of inequalities. It also imposes (8), the product constraints below, and the five area equations with products replaced by slots.

For a product $P=uv$ on known intervals $[a,b]$ and $[c,d]$ use all four inequalities
$$
 P\ge av+cu-ac,\quad P\ge bv+du-bd,\quad
 P\le bv+cu-bc,\quad P\le av+du-ad.
$$
They are just the four inequalities for the signs of products of endpoint differences. For a square on $[a,b]$ use the secant upper bound and the three tangent lower bounds at the endpoints and midpoint. Apply these rules to $w_j=x_jK_j$, the squares, the unit features multiplied by lengths or their squares, and the products in
$$
 D_i=h_ih_{i+1}+h_iX_i+h_{i+1}Y_i+\tfrac12X_iY_i
 \quad(i\ne0),\qquad
 D_0=(h_0X_0+h_1X_0)/2.
$$
Intervals for scaled features can be obtained directly by taking the four endpoint products. Thus the true geometric entries satisfy every inequality of every round in which the old box contains the solution.


Write the resulting inequalities $Ry\le b$. For every signed coordinate $v=\pm\mathbf e_j$ of the first 30 entries, the certificate supplies nonnegative rational multipliers $\lambda$ (sparse pairs of zero-based row number and numerator over $10^{12}$). The checker uses
$$
 v\cdot y\ \le\ \lambda^Tb+4\|v-R^T\lambda\|_1. \tag{9}
$$
This is a direct rational combination of inequalities, with the **whole coefficient residual** paid for. It needs neither a solver nor a claim that the multipliers attain an optimum. Round the resulting coordinate bounds outward to multiples of $10^{-8}$ and intersect with the preceding box. There are 403 inequalities and 60 checked combinations in each round. The maximum widths after the nine successive rounds, in units of $10^{-8}$, are
$$
 172837970,\ 144016606,\ 119777068,\ 95010272,\ 70258080,\
 44963386,\ 22173086,\ 6639210,\ 630730.
$$
Let $\mathcal B$ be the last box. The earlier argument proves that **every** pressure-balanced equal-area wheel below the length cutoff is in $\mathcal B$ in the chosen coordinates.

## 5. Injectivity on the final box and existence in a small cube

Let $\mathcal F$ be the 30 residuals in [unique.py](unique.py), in this order: (7), (6), $w_j-x_jK_j$, $f_i+t_i-t_{i+1}-\delta_i$, and $k_i-q_i+q_{i-1}$. Use (4) throughout. The rational vector $Z$ in the checker has denominator $10^{24}$. Its first ten entries are, to ten decimal places,
$$
 (0.3935686848,0.3935686848,0.2269639301,0.1663468527,0.2269639301,
 0.3172842950,0.2358271041,0.3717978329,0.3717978329,0.2358271041).
$$
The exact vector, not these rounded numbers, is used in the calculation. The closed cube of radius $\rho=10^{-22}$ in the maximum norm about $Z$ lies inside $\mathcal B$.

The checker bounds values and first derivatives by rational intervals. For this purpose it even enlarges $\mathcal B$ to a box centered at $Z$ with coordinate radii equal to the greater distance to the two old endpoints. For the unit features use the estimates (8) centered at the turn entries of $Z$. Variation of a first derivative from its value at the center is bounded as follows, in the same five-block order:
$$
 \frac{r_i}{3},\qquad
 \frac{r_i+r_{i+1}}2,\qquad
 \frac{r_i+r_{i+1}}2,\qquad
 \frac25(|c_i|+r_i)r_i,\qquad
 \frac1{40}(|c_{5+i}|+r_{5+i})r_{5+i}.
$$
For example each of the two derivatives of a chord component has one of the weights $1-s,s$ in (5), both with integral $1/2$. The extra accuracy allowance is again $10^{-24}$. Only derivatives in arguments actually used by the feature need an interval. The remaining expressions are evaluated by sums and products, with the usual product rule for derivatives. The product of balls of centers $a,b$ and radii $r,s$ is enclosed by center $ab$ and radius $|a|s+|b|r+rs$.

Take $C$ to be the exact inverse, by rational row reduction, of the matrix of the midpoints of the resulting Jacobian entries rounded to multiples of $10^{-12}$. Nonzero pivots are checked. The checker obtains
$$
 \sup_{z\in\mathcal B}\|I-C\,D\mathcal F(z)\|_\infty<1/4,\qquad
 \|C\mathcal F(Z)\|_\infty<5\cdot10^{-23}. \tag{10}
$$
The matrix norm is the maximum absolute row sum. The first bound multiplies each column of interval centers by $C$ and adds all radii weighted by $|C|$ entrywise. For the second bound repeat the value calculation with input radii zero. The [replay](replay.txt) includes these checks.

For $G(z)=z-C\mathcal F(z)$ the first inequality implies a Lipschitz constant at most $1/4$ between any two points of $\mathcal B$, by integrating along their segment. Thus there can be **at most one** zero of $\mathcal F$ in $\mathcal B$. There is no need to claim $G(\mathcal B)\subseteq\mathcal B$. On the smaller closed cube about $Z$, (10) gives
$$
 \|G(z)-Z\|_\infty\ \le\ \rho/4+\rho/2<\rho.
$$
The contraction principle gives a fixed point in that cube, which is a zero because $C$ is invertible. This proves existence and uniqueness of the root used to specify the lengths. It remains to verify its physical realization.

## 6. Reflection and reconstruction

### Reflection is a consequence

The following involution preserves the equations: permute arm lengths by $i\mapsto1-i$ and cycle lengths by $i\mapsto-i$; apply the same two permutations to the turns and curvatures, negating **only the arm** turns and curvatures. Indeed (1) is preserved; the arm heights are permuted, the arm area corrections change sign, and the cycle corrections are just permuted. For $i\ne0$ the two chord coordinates exchange at the reflected index because $\beta_i$ goes to $\pi/2-\beta_{-i}$ and $\gamma_i$ to $\gamma_{-i}$. Thus $m_i,n_i^*$ exchange there. For $i=0$ the first chord coordinate is fixed and the second changes sign. Substitution gives (6) and (7) again. The checker verifies the center $Z$ is invariant. The small cube is therefore invariant and its unique zero must be fixed. In particular $t_3=k_3=0$. No comparison discarding asymmetric boxes was made.

### Construction and embedding

All ten lengths in the cube are strictly positive. Place the five vertices by (6). By the just-proved symmetry,
$$
 \begin{aligned}
 V_0&=(h_2+X_1,h_0), & V_1&=(1-V_{0,x},V_{0,y}),\\
 V_2&=(1-h_2,h_1+Y_1), & V_4&=(1-V_{2,x},V_{2,y}),\\
 V_3&=(1/2,1-h_3).
 \end{aligned}
$$
These placements realize all the chord vectors in (4), by the five width equations. Place each tip by adding $d_i(1-\cos t_i)/t_i$ along its wall from the foot of $V_i$, with zero shift at $t_i=0$. Draw the arm by integrating the inward unit normal rotated through $st_i$ at fraction $s$ of the length. Draw the oriented cycle edge using the unit tangent with angle (5) in its local frame. Thus each constructed edge has its prescribed length and ends at the prescribed vertex. Its curvature is as in (1). At $V_{i+1}$ the incoming cycle angle expressed in the **next** wall frame is $-\pi/6+t_{i+1}$, since for a corner the frame rotates by $\pi/2$. With the outgoing angle $\pi/6+t_{i+1}$ and the reversed arm direction these give exactly $120^\circ$ sectors. The wall condition is imposed directly.

Here are explicit embedding margins. Applying the value intervals of §5 on the small cube, the checker gives
$$
\begin{aligned}
 .380<h_0<.381,\quad .226<h_2<.227,\quad .166<h_3<.167,\\
 .114<X_1<.115,\quad .205<Y_1<.206.
\end{aligned}
$$
In particular $V_0$ has $x$-coordinate in $(.340,.342)$; $V_2$ is in $(.773,.774)\times(.585,.587)$; $V_3$ has height in $(.833,.834)$. The first three arm turns are in $(-.454,-.453),(.453,.454),(.098,.099)$, respectively. The absolute tip shifts are at most $d_i|t_i|/2$ by $1-\cos t\le t^2/2$. Consequently the first bottom tip has coordinate strictly between $.250$ and $V_{0,x}$, the second is its mirror and the right tip has height strictly between $V_{2,y}$ and $.599$. The top tip is at the midpoint, and the left tip is the mirror of the right one.

For the first three cycle edges, the full ranges of the tangent angle measured from the **positive horizontal** are contained respectively in
$$
 (-.071,.071),\qquad (.970,1.150),\qquad (2.190,2.620).
$$
The checker bounds both endpoints; the angle is affine along each arc. Edge 0 runs strictly to the right and stays at heights at least $h_0$ and below $.404$: its tangent angle decreases from positive to negative through zero and both endpoints have height $h_0$. Edge 1 runs strictly right and up. Edge 2 runs strictly left and up. The other two edges are the mirrors in reverse. All these arcs stay in the square and their interiors are disjoint: edge 0 is between the two bottom vertices horizontally, edges 1 and 4 are outside that interval, and edges 2 and 3 lie strictly above $V_{2,y}$ in their interiors on opposite sides of the symmetry axis.

The first arm goes right and up below height $h_0$ until its endpoint. The second is its mirror. The right arm goes left and down, strictly to the right of $V_2$ until its endpoint. The left arm is its mirror, and the last arm from the top goes straight down to the highest vertex. These ranges leave no unintended intersections with the cycle or with each other. The five wall contacts are distinct and in open sides. Hence the arcs form an embedded wheel in the specified cyclic order. Taking $p_F=0,\ p_i=-q_i$ realizes exactly the pressure differences of (1).

### Areas, length and the global conclusion

For this embedding the signed area expressions are the actual exterior chamber areas, so (7) gives five exact sixths. The central area is the remaining $1/6$. The certified length bounds follow by summing the ten rational length entries of $Z$ and allowing a total error of $10\rho$. Thus the constructed wheel is below $2.94$, and §§2–5 show that any pressure-balanced wheel in that range with the required areas has the very same root vector after normalization. The wall feet, tips and rotating tangent integrals then give precisely the same embedding. This proves the wheel theorem.

Finally, [the minimizer-topology theorem](../six-equal-area-square-minimizer-topology-2383/penalty.md) gives existence of an unrestricted minimizer and forces **every** such minimizer below $2.94$ into the pressure-balanced wheel class; its pressure conclusion follows from its §3 first variation. The wheel just constructed also supplies a competitor below that cutoff. Thus under that theorem the wheel identified here is the unrestricted minimum, and the only minimizers arise by square symmetries, relabeling or null modifications. This conclusion does **not** require a conjecture that all stationary networks minimize, or that every partition of small length has connected chambers.

## 7. Reproduction

Run from the directory containing the five source and data files, with Python 3 and assertions enabled. Only the standard library is needed.

```bash
set -e -o pipefail
python3 -B lengths.py
python3 -B contract.py
python3 -B unique.py | diff -u replay.txt -
```

The last command also reruns the first two checks internally. The polygon and dual files contain proposed witnesses, not solver outputs that are trusted numerically. The broader global corollary additionally requires the upstream proofs and checks in the companion topology and square-bound notes. This distinction matters: the wheel theorem by itself does not exclude disconnected or non-wheel minimizers.

