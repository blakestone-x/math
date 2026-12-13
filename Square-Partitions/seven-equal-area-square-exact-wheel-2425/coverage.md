# Global box coverage for short pressure-balanced wheels

**Coverage theorem.** Let an [embedded hexagonal wheel](walls.md) in the unit square have seven areas $1/7$, length $L\le T=3.2808$, and satisfy pressure balance as defined below. After a square symmetry and cyclic indexing, every such wheel gives a zero of the system (1), (5), (6) in the same closed 36-dimensional box $\mathcal B$ specified in §5. Its largest coordinate width is $0.00486634$. The theorem does not presume that any wheel reflection or rotation fixes the actual geometry.

Pressure balance means that each edge is a segment or circular arc with its signed curvature equal to the pressure on its left minus that on its right for one list of real chamber pressures. Angles at each triple junction are $120^\circ$ and each tip is orthogonal to its wall. No arc-turn bound or curvature sign is imposed. The wheel class includes straight arcs and arbitrarily close approaches to degenerate lengths or boundary incidences subject to the actual embedding conditions. The proof does not apply to graphs with coincident tips or vertices, a tip at a square corner, or extra wall contacts. These are not regular embedded wheels; ruling them out at an unrestricted minimum is an upstream regularity and topology problem, not a consequence of the root calculation.

## 1. Equilibrium and orientation

By the [wall lemma](walls.md), rotate so the two double-tip walls are bottom and top. Number the tips $T_0,\ldots,T_5$ positively around the square, starting at the leftmost bottom tip. Their walls are bottom, bottom, right, top, top, left. The cycle vertices $V_i$ attached by arms to $T_i$ have the same cyclic order, and exterior chamber $i$ has the wall interval from $T_i$ to $T_{i+1}$ (indices modulo six). Write $F$ for the center. The cap indices are $S=\{0,3\}$; the other four chambers contain the corners on their wall intervals.

Orient arms $T_i\to V_i$ and cycle edges $V_i\to V_{i+1}$. Let $x=(d,l)$ be the twelve lengths, $w=(t,f)$ the corresponding signed total turns, and $K=(k,q)$ their signed curvatures, with arms first in each case. Write $z=(x,w,K)$. We have $k_i=p_{i-1}-p_i,\ q_i=p_F-p_i$ and therefore
$$
 t_i=d_i k_i,\quad f_i=l_i q_i,\quad k_i=q_i-q_{i-1},
 \qquad f_i+t_i-t_{i+1}=\delta_i,\qquad
 \delta=\frac{\pi}{6}(-2,1,1,-2,1,1). \tag{1}
$$

For the last equation traverse the exterior chamber positively: its wall interval, inward arm $i+1$, reversed cycle edge $i$ and outward arm $i$. Its Jordan boundary turns through $2\pi$ in total, including two right angles at the tips, two turns of $\pi/3$ at triple points, and one further right angle for a corner chamber. This proves the last equation as a **real equality**, not modulo $2\pi$. Thus no major-arc branch has been discarded by angle inversion.

## 2. The initial length, turn and curvature bounds

For chamber polygons use [(W) of the wall lemma](walls.md), now with edge capacities $b$ except $b+sD$ on edge $i$ of $x$, $D=10^6$ and $s=\pm1$. Each [row](edges.json) gives $i,s,b$ and seven polygon point lists. With the same integer floor $C$ as in that lemma,
$$
 sD x_i\ge C-bT .
$$
[The checker](lengths.py) verifies every capacity, area and wall maximum exactly, for both signs at positions $0,2,6,7$ (zero-based). The vertical reflection and half-turn permute length indices within each of the four orbits
$$
 \{0,1,3,4\},\quad\{2,5\},\quad\{6,9\},\quad\{7,8,10,11\}.
$$
The whole class of normalized wheels is invariant, so the same bounds apply throughout each orbit. This gives
$$
 \begin{aligned}
 (28,28,16,28,28,16,\ 24,8,8,24,8,8)&\le 100x,\\
 100x&\le(42,42,32,42,42,32,\ 39,30,30,39,30,30).
 \end{aligned} \tag{2}
$$
In particular, sequences of wheels covered by the theorem cannot lose an edge by shrinking it to zero.

Let $B$ have first six columns $\mathbf e_i-\mathbf e_{i-1}$ and last six columns $\mathbf e_i$ in $\mathbb R^6$. Then (1) gives
$$
 K=B^Tq,\qquad w=\operatorname{diag}(x)K,\qquad
 M(x)q=\delta,\qquad M(x)=B\operatorname{diag}(x)B^T.
$$
Throughout (2) the matrix $M$ is positive definite since $x$ is positive and the last six columns of $B$ span. Its determinant is separately affine in the lengths, since each length multiplies a rank-one matrix. For a column $b_j$ of $B$,
$$
 (\det M)K_j=-\det\begin{pmatrix}M&\delta\\ b_j^T&0\end{pmatrix}.
$$
This is separately affine as well, and independent of $x_j$ since changing $x_j$ adds multiples of the last row to the first six rows. Thus the numerators for both $K_j$ and $w_j=x_jK_j$ are separately affine over the same positive denominator. Interpolating numerator and denominator separately shows their quotient is a weighted mean of vertex quotients with nonnegative weights. All extrema are therefore bounded using the 4,096 corners of (2).

The checker uses rational elimination factoring out $\pi/6$, and verifies
$$
 \widehat\pi=3.1415926535897932384626433832795028841971693993751,\qquad
 |\pi-\widehat\pi|<10^{-41}
$$
by 36 terms of each arctangent series in $\pi=16\arctan(1/5)-4\arctan(1/239)$. The bounds are rounded outwards to multiples of $10^{-8}$, see [initial box](lengths.txt). In particular every $|w_j|<1$ and $|K_j|<3$. This excludes long arcs by a consequence of equilibrium and length, not by a local root selection.

## 3. The twelve geometric equations

Use the frame $(u_i,n_i)$ at tip $T_i$ with $u_i$ along the positively oriented wall and $n_i$ its inward normal. Define the entire functions
$$
 H(t)=\frac{\sin t}{t},\qquad
 A(t)=\frac{t-\sin t\cos t}{2t^2},\qquad H(0)=1,\quad A(0)=0.
$$
At fraction $s$ along the inward arm the coordinates relative to the tip are $d_i(\cos(st_i)-1,\sin(st_i))/t_i$, by integrating the unit tangent. Thus $h_i=d_i H(t_i)$ is the height of $V_i$ above that wall.

The outgoing cycle tangent at $V_i$ makes angle $\pi/6+t_i$ with the positive wall: the incoming arm has angle $\pi/2+t_i$, and the sector order at the junction forces a clockwise change by $\pi/3$. Define
$$
 \gamma_i=\frac{\delta_i+t_{i+1}-t_i}{2},\qquad
 \beta_i=\frac\pi6+\frac{\delta_i}{2}+\frac{t_i+t_{i+1}}2,
 \quad
 (X_i,Y_i)=l_i H(\gamma_i)(\cos\beta_i,\sin\beta_i). \tag{3}
$$
On (1), $\gamma_i=f_i/2$, so $(X_i,Y_i)$ is the chord $V_{i+1}-V_i$ in that frame. Dividing by $l_i$, these are the integrals of the cosine and sine, for $0\le s\le1$, of
$$
 \pi/6+s\delta_i+(1-s)t_i+s t_{i+1}. \tag{4}
$$
Use the definitions in (3) even off the constraint surface.

Put $m_i=h_i+Y_i$ and $N_i=h_{i+1}+X_i$. For a corner chamber the vertex coordinates in its frame based at the corner are $V_i=(-N_i,h_i)$ and $V_{i+1}=(-h_{i+1},m_i)$. Therefore $N_i,m_i$ are the distances of the two perpendicular feet from the corner along the walls. For a cap the feet are separated along one wall by $X_i$. Matching heights in the caps and summing these distances along each unit side gives
$$
 \begin{aligned}
 m_0&=h_1,& m_3&=h_4,\\
 m_5+X_0+N_1&=1,&m_1+N_2&=1,\\
 m_2+X_3+N_4&=1,&m_4+N_5&=1.
 \end{aligned} \tag{5}
$$
Every vertex belongs to at least one corner pair, so these formulas determine positions, including the translation.

The signed area added by replacing a perpendicular with an inward arm, closing along the wall, is $a_i=d_i^2A(t_i)$. Indeed integrate the horizontal displacement from the perpendicular foot against the vertical differential of the displayed arm parametrization. The signed area of a cycle arc followed by its reverse chord is $g_i=l_i^2 A(f_i/2)/2=l_i^2(f_i-\sin f_i)/(2 f_i^2)$ by sector minus triangle. All expressions use their continuous values on straight edges. The exterior area equations are
$$
 D_i+a_{i+1}-a_i-g_i=1/7,\qquad
 D_i=\begin{cases}
 (h_i+h_{i+1})X_i/2,& i\in S,\\
 m_iN_i-X_iY_i/2,&i\notin S.
 \end{cases} \tag{6}
$$
Here $D_i$ is the signed area using perpendiculars and chords, found by the trapezoid formula or the determinant formula at the corner coordinates. These signed identities do not need any projected-foot ordering. The signs of the three corrections follow from the traversal in §1. For an actual embedding the center area is the remainder. Equations (1), (5), (6) form the 36-variable smooth system used below.

## 4. Valid inequalities for every box containing the class

The 30 unit features are the following blocks of length six:
$$
 H(t_i),\quad H(\gamma_i)\cos\beta_i,\quad H(\gamma_i)\sin\beta_i,\quad
 A(t_i),\quad A(f_i/2)/2 .
$$
Let $c_j,r_j$ be midpoints and radii of the turn box. For each feature $U$, let $v,b$ be the rational approximations below to its value and gradient at $c$. Use the two inequalities
$$
 |U-v-b\cdot(w-c)|\le E+10^{-36}. \tag{7}
$$
The error $E$ in each respective block is
$$
 \frac{r_i^2}6,\quad
 \frac{r_i^2+r_i r_{i+1}+r_{i+1}^2}6,\quad
 \frac{r_i^2+r_i r_{i+1}+r_{i+1}^2}6,\quad
 \frac{(|c_i|+r_i)r_i^2}5,\quad
 \frac{(|c_{6+i}|+r_{6+i})r_{6+i}^2}{80}.
$$
Indeed $H(t)=\int_0^1\cos(st)\,ds$ gives $|H''|\le1/3$. For the chord terms integrate half the squared angle increment in (4). Finally
$$
 A(t)=\int_0^1(1-s)\sin(2st)\,ds,\qquad |A''(t)|\le(2/5)|t|,
$$
using $|\sin(2st)|\le2s|t|$, proving both area bounds by rescaling.

Evaluate at $c$ using $\widehat\pi$ and the first 23 terms of sine, cosine and
$$
 H(t)=\sum_{j\ge0}\frac{(-1)^j t^{2j}}{(2j+1)!},
 \qquad A(t)=\sum_{j\ge0}\frac{(-1)^j 2^{2j+1}t^{2j+1}}{(2j+3)!}.
$$
Differentiate those finite sums for the first derivatives. The checker enforces argument magnitudes at most 2, at most 1 for $A$. The tail of each series or first derivative is at most $\sum_{e\ge46}(e+1)2^e/e!<10^{-42}$, by the first term and successive ratios below $1/20$. Substitution of $\widehat\pi$ in the chord values or their turn derivatives costs at most $10^{-41}$ by (4). Every exact individual factor and its first derivative has magnitude at most one. Thus the products, chain rule and rounding to multiples of $10^{-39}$ give error below $10^{-38}$ per value or gradient entry. There are at most two nonzero derivatives per feature, and $r_j<1$. This justifies the extra $10^{-36}$ in (7). An interval for $U$ itself is $v$ plus or minus $E+10^{-36}+\sum_j|b_j|r_j$.

Use a vector $y$ of length 132 comprising, in order:

1. the 36 entries $z=(x,w,K)$;
2. the 30 scaled features $(h,X,Y,a,g)$;
3. the 30 unit features;
4. the twelve squares of lengths;
5. four blocks of six product slots for the baseline areas.

Every actual solution extends to such a vector with $|y_j|\le4$ by the bounds of §2 and the integral formulas, using zero in unused slots. The [checker](contract.py) includes the current 36 box bounds, $\sum x_j\le T$, the linear equalities of (1) allowing $10^{-41}$ for each $\delta_i$, both sides of (7), and (5). For a product $P=uv$ on intervals $[a,b]$, $[c,d]$ use
$$
 P\ge av+cu-ac,\quad P\ge bv+du-bd,\quad
 P\le bv+cu-bc,\quad P\le av+du-ad.
$$
These follow by multiplying endpoint differences of known signs. Bound a square by its secant from above and by the tangents at the endpoints and midpoint from below. Use these constraints for the length squares, $w_j=x_jK_j$, unit features multiplied by lengths or squares, and the products in
$$
 D_i=\begin{cases}
 (h_iX_i+h_{i+1}X_i)/2,&i\in S,\\
 h_ih_{i+1}+h_iX_i+h_{i+1}Y_i+X_iY_i/2,&i\notin S.
 \end{cases}
$$
For scaled-feature intervals take the four endpoint products. Finally impose (6) using these slots. This gives 477 inequalities $Ry\le b$ in each round; no relaxed inequality is used as a sufficient condition for an actual solution.

## 5. From 22 row supports to all 72 signed bounds

For each chosen signed coordinate $v=\pm\mathbf e_i$ the [certificate](supports.json) gives only a list of zero-based indices of rows in $R$, not an asserted LP optimum. From the indicated rows the checker proposes nonnegative multipliers $\lambda$. Specifically it rounds the entries in $R^T$ on those columns at scale $10^{20}$, performs partial-pivot integer elimination with floor division on the system $R^T\lambda=v$, back substitutes at scale $10^{12}$, and clips negative answers to zero. This step is **only a proposer**, not a trusted solve of the linear equations. Unlisted multipliers are zero. All that matters is nonnegativity and the following exact rational inequality with the original unrounded $R,b$:
$$
 v\cdot y\le \lambda^T b+4\|v-R^T\lambda\|_1. \tag{8}
$$
Indeed add the nonnegative combination of the 477 inequalities and bound the remaining linear functional using $|y_j|\le4$. The error term pays for *every* coefficient residual, regardless of elimination accuracy or a missing row. Round upper bounds out to multiples of $10^{-8}$ and intersect with the current box.

Here is why just 22 proposed combinations suffice in each round. In the six consecutive blocks $d,l,t,f,k,q$ the half-turn sends every within-block index $i$ to $i+3$. The vertical reflection sends arm indices to $1-i$ and cycle indices to $-i$, negating exactly the arm turns and arm curvatures. Reflection reverses the sign of oriented curvature but the cycle traversal is also reversed to restore its orientation. Each transformation takes the **class** of normalized physical solutions to itself. We can therefore transport any signed bound on the entire class under either transformation or their composition. This never asserts that one solution equals its image.

The representative signed objectives are as follows, with signs meaning an upper bound on that signed coordinate:

| Block | Representatives |
|:--|:--|
| $d$ | $\pm d_0,\ \pm d_2$ |
| $l$ | $\pm l_0,\ \pm l_1$ |
| $t$ | $\pm t_0,\ -t_2$ |
| $f$ | $\pm f_0,\ \pm f_1$ |
| $k$ | $\pm k_0,\ -k_2$ |
| $q$ | $\pm q_0,\ \pm q_1$ |

For the two omitted signs at index 2, the composition of reflection with half-turn fixes that index and reverses the sign. All other indices are in the orbits described in §2. The checker explicitly tests that all 72 signed coordinates are reached. At the first round every solution satisfies the initial bounds by §2; inductively it satisfies all 477 inequalities of the current round and is retained by (8) and by every transported bound. That is the coverage argument; no assertion of symmetry of an arbitrary feasible point of the linear relaxation is needed.

Five rounds suffice. The maximum widths, in units of $10^{-8}$, are
$$
 61456704,\quad36441888,\quad17219004,\quad4956372,\quad486634.
$$
The resulting $\mathcal B$ is specified by the 36 low/high pairs in [contract.txt](contract.txt), in order $z=(d,l,t,f,k,q)$ and in those same units. This proves the coverage theorem. It covers every actual stationary wheel within the inclusive cutoff, without relying on a numerical guess of its axes or the size of any angle. Whether $\mathcal B$ has a zero and whether such a zero gives a wheel are proved [separately](theorem.md).
