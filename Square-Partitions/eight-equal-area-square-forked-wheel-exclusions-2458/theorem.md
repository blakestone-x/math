# Eight equal areas: excluding two stationary forked wheels

**Theorem (computer-assisted).** In the unit square, neither of the two forked-wheel incidences below admits a pressure-balanced embedded network with eight areas $1/8$ and interior interface length $L\le3.598$. Interfaces count once; the wall is free. The cutoff is inclusive. The conclusion does not require the drawing to have any symmetry.

The two incidences are motivated by the search for alternatives to the tree in [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). This is **not** an exhaustive topology statement, an exclusion of arbitrary nonstationary competitors, or an unrestricted optimality result. No other numerical packet is a proof input. The proof develops the electrical and geometric box method used for [the seven-area wheel](https://github.com/blakestone-x/math/blob/a7744a99d2204683b931ba74971276840d320b65/Square-Partitions/seven-equal-area-square-exact-wheel-2425/coverage.md), here with extra stems and signed chain areas.

## 1. Incidence and orientation

Number seven distinct open-wall tips $T_0,\ldots,T_6$ counterclockwise from the leftmost bottom tip. Their walls are bottom, bottom, right, right, top, top, left. The numbers of corners on successive wall intervals are
$$
 c=(0,1,0,1,0,1,1).
$$
Use indices modulo seven for these tips and the exterior face labels: face $i$ occupies the interval $T_i$ to $T_{i+1}$. The center has label 7. The two cases correspond to a set $J$ of forked corner faces, respectively $\{1\}$ and $\{1,3\}$. Square symmetries and relabeling of either drawing are allowed.

Here is the entire graph. Put $I=\{0,\ldots,6\}\setminus J$, $S=\{j+1:j\in J\}$.

* The center is bounded by the simple cycle through the vertices $U_i$, $i\in I$ in positive order. Write $C_i$ for the edge to the next vertex in that order.
* Every tip has an arm $A_i:T_i\to V_i$. For $j\in J$ we have $V_j=V_{j+1}$, one fork, with a stem $R_{j+1}:V_{j+1}\to U_{j+1}$. For $i\in I\setminus S$ put $V_i=U_i$.
* There are no other coincidences, contacts, intersections or edges. The edges are simple of positive length and, except for the tips, lie in the open square. The eight faces, each a Jordan domain, are the chambers.

Thus there are fourteen edges: seven arms, then the cycle edges in order of increasing indices in $I$, then the stems in order of increasing indices in $S$. These are the zero-based indices throughout the data. The ordered (left, right) labels are
$$
 A_i:(i-1,i),\qquad C_i:(7,i),\qquad R_i:(i-2,i).
$$
Pressure balance means segments or circular arcs whose signed turning curvature is the pressure on the left minus that on the right, for one list of chamber pressures. The three edges at every interior vertex make $120^\circ$ angles, and arms meet walls perpendicularly. No branch choice of bending directions or total turns is assumed.

## 2. Equilibrium and global length boxes

Let $x,w,K$ be the fourteen lengths, signed total turns and signed curvatures respectively. Write $t_i=w_{A_i}$ and $d_i=x_{A_i}$. Let $B$ be the $7\times14$ matrix whose column at ordered labels $(a,b)$ is $\mathbf e_b-\mathbf e_a$, taking $\mathbf e_7=0$. Put $q_i=p_7-p_i$ including $q_7=0$. Then
$$
 K=B^T q,\qquad w=\operatorname{diag}(x)K,\qquad
 Bw=\frac{\pi}{6}\lambda,\quad
 \lambda_i=\begin{cases}
 -1,&i\in J,\\
 -2+3c_i+2\big(\mathbf1_{i\in S}+\mathbf1_{i+1\in J}\big),&i\in I .
 \end{cases} \tag{1}
$$
Indeed $-(Bw)_i$ is the integrated curvature in the positive boundary traversal of face $i$. Besides arc turning there are two right angles at the tips, a right angle for each square corner and a turn $\pi/3$ per triple point. A forked face has one triple point. The other faces have two, plus one for each incident fork. Total Jordan turning is $2\pi$, giving (1) in the reals, **not** modulo $2\pi$. The two load vectors are $(0,-1,0,1,-2,1,1)$ and $(0,-1,2,-1,0,1,1)$.

### Signed edge-length tests

[boxes.py](boxes.py) checks 28 body lists per incidence. Each entry of the files named **lengths-h-part.json** is $[i,s,b,(P_0,\ldots,P_7)]$, with $h=|J|$, sign $s=\pm1$, integer $b\ge D=10^6$, and bodies the convex hulls of the respective integer point lists. Assign each edge capacity $b$, except edge $i$ of capacity $b+sD$. For every edge all cross-distances between vertices of its two bodies are checked against that capacity. For each wall normal $n$ let $Z_n$ be the largest support in direction $n$ among bodies of its incident faces, as determined by the wall word $c$. On a side of length one the total support payment is at most $Z_n$, regardless of sign.

For each body the planar anisotropic isoperimetric inequality on its face extended by zero beyond the square gives an outward support integral at least $2\sqrt{|P_j|/8}$; see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation preserves the total integral by constant-vector flux; a degenerate body can be translated to include zero for the trivial inequality. Opposite supports on a shared edge sum to at most the capacity by the distance check and convexity. Thus, writing $H_j=2|P_j|$ by the shoelace sum,
$$
 bL+sD x_i\ge C:=\sum_j\left\lfloor\sqrt{H_j/4}\right\rfloor-\sum_n Z_n .
$$
Assuming $L\le3.598$ gives $1000s x_i\ge\lfloor(1000 C-3598b)/D\rfloor$. All lower endpoints obtained are positive. See [the replay](verify.txt) for the two complete length boxes, with all displayed coordinates in units of $10^{-8}$.

### All turn and curvature choices

Set $M=B\operatorname{diag}(x)B^T$. It is positive definite: $x>0$ and the columns of $B$ span because the dual graph is connected to face 7. Equation (1) forces $Mq=(\pi/6)\lambda$. Over the entire length box $\det M$ is positive and separately affine in each length, as each coefficient matrix has rank one. For column $b_j$ of $B$,
$$
 K_j\det M=-\det\begin{pmatrix}M&(\pi/6)\lambda\\ b_j^T&0\end{pmatrix}.
$$
Its numerator is also separately affine and is independent of $x_j$, since changing that length adds multiples of the bottom row to the other rows. Multiplication by $x_j$ therefore keeps the numerator separately affine for $w_j$. Each quotient is a weighted average of the corner quotients by multilinear interpolation and positivity of the denominator.

The checker visits all $2^{14}$ length corners per incidence. With $Y=1000x$ integral, omit $\pi/6$ and solve $B\operatorname{diag}(Y)B^T q=1000\lambda$ by fraction-free elimination. Each cancellation is exact, with nonzero pivots checked. The rational extrema for $K,w$ before multiplication by $\pi/6$ are compared by cross multiplication. Write
$$
 \widehat\pi=3.1415926535897932384626433832795028841971693993751 .
$$
The bound $|\pi-\widehat\pi|<10^{-41}$ is checked by 36 terms each of the two arctangent series in $16\arctan(1/5)-4\arctan(1/239)$. Multiplication uses that allowance, followed by outward rounding at scale $10^8$. The resulting global boxes have $|w_j|<1$, $|K_j|<3$, ruling out major arcs by necessity and not by selecting small-angle roots.

## 3. Matching and areas with forks

Use the frame along the positively oriented wall and its inward normal at each tip. Put
$$
 H(t)=\sin t/t,\qquad A(t)=(t-\sin t\cos t)/(2t^2),\quad H(0)=1,\quad A(0)=0 .
$$
The height of $V_i$ above its wall is $h_i=d_iH(t_i)$. For a nonarm edge of length $x$ with tangent angle linearly changing from $\alpha$ to $\beta$, its displacement is
$$
 xH((\beta-\alpha)/2)
 \big(\cos((\alpha+\beta)/2),\sin((\alpha+\beta)/2)\big). \tag{2}
$$
This is the integral of the tangent in fractional arc length. For a stem $R_i$ the angles in the $i$-th frame are $\alpha=\pi/6+t_i$, $\beta=\alpha+w_{R_i}$. The inward arm $i$ ends at angle $\pi/2+t_i$; continuing to the stem turns clockwise by $\pi/3$ by the sector order. For the cycle edge $C_i$ the starting and ending angles in frame $i$ are
$$
 \begin{aligned}
 \alpha_i&=\pi/6+t_i+\mathbf1_{i\in S}(-\pi/3+w_{R_i}),\\
 \beta_i&=(-1+3c_i)\pi/6+t_{i+1}
                  +\mathbf1_{i+1\in J}(\pi/3+w_{R_{i+2}}).
 \end{aligned} \tag{3}
$$
Terms with zero indicators are absent. To enter the cycle there is one more clockwise $\pi/3$ turn from the stem, or just the clockwise $\pi/3$ from the arm if there is no stem. This proves the first line. By the active face equation in (1), $\beta_i-\alpha_i=w_{C_i}$ exactly. These formulas determine the displacements with no inverse trigonometric branching.

For each exterior chamber put $j=i+1$. Make a directed chain from $V_i$ to $V_j$. It is empty for $i\in J$; otherwise take in order:

1. stem $R_i$ if $i\in S$;
2. cycle edge $C_i$;
3. reversed stem $R_{i+2}$ if $j\in J$.

If the third part is present, $c_i=0$ and the positive wall frame at $i+2$ is a quarter turn ahead of frame $i$. Thus a displacement $(u,v)$ there contributes $(v,-u)$ after reversal. All chain vectors $P_1,\ldots,P_b$ are now in frame $i$. Write $(X_i,Y_i)=\sum P_r$. The matching equations are:

* For each $c_i=0$, $h_i+Y_i=h_j$. Add $X_i$ to the sum for the wall of $T_i$.
* For each $c_i=1$, add $h_j+X_i$ to the sum for the wall of $T_i$, and $h_i+Y_i$ to that for the wall of $T_j$.
* Each of the four wall sums is one.

Indeed the quantities sum the directed intervals between the perpendicular feet of successive vertices, and from and to the corners. At a corner the two vertex coordinates based there are $(-h_j-X_i,h_i)$ and $(-h_j,h_i+Y_i)$. Telescoping does not require any assumed ordering of the feet.

Put $a_i=d_i^2 A(t_i)$ for an inward arm's area correction from its perpendicular, and $g_e=x_e^2 A(w_e/2)/2$ for a nonarm edge's signed correction relative to its chord. The former follows from integrating the arm's horizontal displacement from its terminal perpendicular against its vertical differential: relative to the tip the arm has coordinates $d_i(\cos(st_i)-1,\sin(st_i))/t_i$ for $0\le s\le1$. The latter is sector minus triangle, with its signed continuous value on a segment. The correction of the entire chain relative to its chord is
$$
 G_i=\sum_{\text{chain edges }e}\pm g_e+\frac12\sum_{r<s}\det(P_r,P_s),
$$
where reversal changes the sign. The determinant sum is the oriented polygonal area obtained by first replacing each edge with its chord, then closing back to the chain start. Traversing the face along the wall, inward arm $j$, reversed chain and outward arm $i$ gives the seven equations
$$
 D_i+a_j-a_i-G_i=1/8,\qquad
 D_i=\begin{cases}
 (h_i+h_j)X_i/2,& c_i=0,\\
 h_i h_j+h_iX_i+h_jY_i+X_iY_i/2,&c_i=1.
 \end{cases} \tag{4}
$$
Here $D_i$ is the trapezoid or corner baseline area from perpendiculars and one chain chord, using the coordinates above. The empty chain gives $X_i=Y_i=G_i=0$. All formulas are signed identities; the auxiliary polygons need not be embedded.

## 4. Necessary rational inequalities

[model.py](model.py) builds a relaxation of these equations on any retained box for $z=(x,w,K)$, in that order. It imposes the box, $\sum x_i\le3.598$ and the exact linear relations from (1), allowing $10^{-41}$ for the load constants. To eliminate $q$ in the linear curvature equations set $q_i=K_{C_i}$ on $I$ and $q_j=q_{j-1}+K_{A_j}$ on $J$, then use the remaining arm and stem relations.

For model quantities depending on turns, compute a value $v$ and gradient $g$ at the turn-box center $c'$ with radii $r$. Use
$$
 |U-v-g\cdot(w-c')|\le E+10^{-36}.
$$
The analytic Taylor bounds $E$ are:

* For $H(t_i)$, $r_i^2/6$, from $H(t)=\int_0^1\cos(st)\,ds$.
* For $A(w_i/g_0)/g_0$ with $g_0=1$ on arms and $2$ elsewhere, $(|c'_i|+r_i)r_i^2/(5g_0^4)$. Indeed $A(t)=\int_0^1(1-s)\sin(2st)\,ds$, so $|A''(t)|\le2|t|/5$.
* For either unit component in (2), $(r_0^2+r_0r_1+r_1^2)/6$, with $r_0,r_1$ the sums of radii in the two affine endpoint angles. Integrate half the square of $(1-s)r_0+sr_1$ using the unit tangent representation. This holds even for a variable shared between the endpoint angles.

The value and gradient use $\widehat\pi$ and 23 terms of the sine, cosine,
$$
 H(t)=\sum_{k\ge0}\frac{(-1)^k t^{2k}}{(2k+1)!},\qquad
 A(t)=\sum_{k\ge0}\frac{(-1)^k 2^{2k+1}t^{2k+1}}{(2k+3)!}
$$
series, differentiating the finite sums. All input magnitudes are checked at most 2 and at most 1 for $A$. For each series and derivative the tail is at most $\sum_{e\ge46}(e+1)2^e/e!<10^{-42}$ by the first term and successive ratios below $1/20$. The $\pi$ substitution changes each chord component and first turn derivative by at most $10^{-41}$ from the integral and endpoint coefficients of (3) and the stem formula. The factors $H$, cosine, sine and their first derivatives have magnitude at most one. Thus the products and chain rule, then rounding values and gradient entries to multiples of $10^{-39}$, give errors below $10^{-38}$ per entry. With at most four nonzero turn derivatives per component and $r_i<1$, the allowance $10^{-36}$ suffices. An interval for each unit quantity is $v\pm(E+10^{-36}+\sum_i|g_i|r_i)$.

For a product $P=uv$ with factors in $[a,b],[c,d]$, impose
$$
 av+cu-ac,\ bv+du-bd\ \le P,\qquad
 P\le bv+cu-bc,\ av+du-ad ,
$$
meaning each of the two lower and each of the two upper inequalities. These follow by multiplying endpoint differences of known signs. Use the four endpoint products for an enclosing interval, and take sums and negatives of intervals for linear combinations. For a square use its secant above and tangents at both endpoints and the midpoint below. The products cover $w_i=x_iK_i$, the scaled heights and displacements, area corrections, and the cross terms in the chain and baseline areas. Impose the matching and area equalities on the resulting slots.

The one-fork case has 555 rows on 149 variables and the two-fork case 567 rows on 152 variables. Every actual solution extends to a vector $y$ with all entries bounded by 4 in absolute value: $|K|<3$, $|w|<1$, $x<1/2$ entrywise; unit features have magnitude at most one, all individual displacement components are below $1/2$, and each whole chain has at most three edges, so even products of two chain components are smaller than $9/4$. No condition of this relaxation is used as sufficient for geometry.

## 5. Exact dual exclusion

Write the rows as $Ry\le b$. All indices in the data are zero based. The two-fork [bounds-0](bounds-0.json), [bounds-1](bounds-1.json), [bounds-2](bounds-2.json), [bounds-3](bounds-3.json) files give lists of triples $[i,s,S]$. The row support $S$ suggests a nonnegative combination to bound $s z_i$. The [checker](verify.py) merely **proposes** multipliers by rounding columns of $R^T$ on that support at scale $10^{20}$, using integer elimination with partial pivoting and floor division and back substituting at scale $10^{12}$, then clipping negatives to zero. It charges every residual against the original exact rows:
$$
 s z_i\le\lambda^Tb+4\|s\mathbf e_i-R^T\lambda\|_1,\qquad \lambda\ge0.
$$
Round outward to multiples of $10^{-8}$ and intersect the bounds from that round with the current box. Rebuild all rows on the next box. This retains every actual solution at every round. No symmetry transfer is used. Four rounds with $75,78,83,84$ objectives reduce the maximum length-coordinate width to $.02136619$.

Finally [farkas-1](farkas-1.json) and [farkas-2](farkas-2.json) give pairs of row indices and nonnegative integer multipliers. Use the initial rows immediately for one fork and the rows after the four updates for two forks. For the resulting multiplier vector $\mu$ a solution with $|y_i|\le4$ would force
$$
 0\le\mu^Tb+4\|R^T\mu\|_1.
$$
The checker obtains the opposite strict inequality, with the negated right side at least $93{,}402{,}287$ and $195{,}149{,}847$ respectively before dividing the multipliers by $10^{12}$. This is a rational contradiction in each case. Approximate optimization was used only to find the supports and candidate multipliers. The longer stationary solutions suggested by numerical experiments are neither needed nor classified.

## Reproduction

From this directory in Bash with Python 3 and assertions enabled:

~~~
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
~~~

This recomputes both length and electrical boxes, every requested bound and both strict margins. The plain-text certificates and Python standard library suffice.
