# Coverage and injectivity for the 39-variable tree equations

Use the [incidence, notation and equations](equations.md) of the Cox tree. In particular $D$ is the oriented face-edge incidence matrix and $D_j$ is a chord vector. Let $T=3.598=1799/500$.

**Box theorem.** For every embedded pressure-balanced tree of this incidence with eight areas $1/8$ and $L\le T$, the full vector $z=(x,w,K)$ lies in the box $\mathcal B$ of [contract.txt](contract.txt) after normalization. The 39 low/high pairs are in units of $10^{-8}$. All coordinates have width at most $.00019912$. A square subsystem of the necessary equations is injective on $\mathcal B$.

The first part concerns the entire physical class, not just a neighborhood of a computed example. The second is a local analytic calculation on the final box. Separate [physical existence](construction.md) completes the identification.

## 1. Lengths, then all turns and curvatures

For each chamber use a nonempty compact convex polygon $P_i$ and for each contact $e=ij$ a nonnegative capacity $b_e$ with $|v-w|\le b_e$ for all $v\in P_i,w\in P_j$. If $Z_n$ is the largest support in the unit normal $n$ among polygons of chambers meeting that wall, then
$$
 \sum_e b_ex_e\ge2\sum_i\sqrt{|P_i|/8}-\sum_n Z_n.
$$
Indeed the integral of the support function of $P_i$ against the outward normal of the full chamber boundary is at least $2\sqrt{|P_i|/8}$ by the anisotropic isoperimetric inequality, see [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Translation adds zero by constant flux; for points and segments translation to include zero gives the nonnegative bound. The sum of the two supports at opposite normals on a contact is at most its capacity; each unit wall costs at most $Z_n$.

For each sign $\epsilon=\pm1$ and each zero-based edge position $i\in\{0,2,8,12\}$ of $x$, the [polygon file](edges.json) gives $i,\epsilon,b$ and eight integer point lists. Use their convex hulls and capacities $b$ except $b+\epsilon 10^6$ at the specified position. Writing $R_j$ for twice the hull area, we have
$$
 \epsilon 10^6 x_i\ge\sum_j\left\lfloor\sqrt{R_j/4}\right\rfloor-\sum_n Z_n-bT .
$$
[lengths.py](lengths.py) checks the squared distances of all relevant pairs of hull vertices, sufficient by convexity, and computes the shoelace areas and wall maxima exactly. The four wall lists starting at the bottom and proceeding counterclockwise are $(7,0,1),(1,2,3),(3,4,5),(5,6,7)$, with support coordinates $-y,x,y,-x$. Horizontal and vertical reflections of the entire class give the orbits of lengths $\{0,1,4,5\},\{2,3,6,7\},\{8,9,10,11\},\{12\}$. Thus
$$
 \begin{aligned}
 (26,26,23,23,26,26,23,23,7,7,7,7,5)&\le 100x,\\
 100x&\le(42,42,39,39,42,42,39,39,32,32,32,32,25).
 \end{aligned} \tag{8}
$$
Even arbitrarily small positive lengths were allowed in the hypothesis. This estimate rules out collapse to zero uniformly.

Fix gauge $p_7=0$, let $D'$ denote $D$ with row 7 deleted, and denote the vectors of first seven entries by $p',\Theta'$. By (1),
$$
 M(x)p'=\Theta',\qquad M(x)=D'\operatorname{diag}(x)(D')^T,\qquad K=(D')^T p'.
$$
Here $p'$ denotes the first seven pressures. The incidence graph contains the boundary cycle and is connected, hence $M$ is positive definite throughout (8): a null vector extended by zero would have equal entries across every edge. For column $b_j$ of $D'$,
$$
 (\det M)K_j=-\det\begin{pmatrix}M&\Theta'\\ b_j^T&0\end{pmatrix}.
$$
Both determinants are separately affine in each length by the rank-one form of its contribution. The bordered determinant is independent of $x_j$ because changing it adds multiples of the last row to the earlier rows. Thus the numerators for $K_j$ and $w_j=x_j K_j$ are separately affine over a positive separately affine denominator. Interpolate numerator and denominator at vertices of (8): their quotient is a weighted mean of vertex quotients with nonnegative weights.

The checker solves the 8,192 corner systems exactly after taking out the factor $\pi/6$. The fraction-free elimination step at each pivot multiplies each lower row by the pivot, subtracts the needed multiple of the pivot row, and divides by the preceding nonzero pivot, checking exact division on the trailing submatrix. Positive pivots and rational back substitution are checked. The checker verifies
$$
 \widehat\pi=3.1415926535897932384626433832795028841971693993751,\qquad
 |\pi-\widehat\pi|<10^{-41}
$$
from Machin's identity and 36 alternating terms at $1/5$ and $1/239$. [Outward rounding](lengths.txt) to multiples of $10^{-8}$ gives $|w_j|<1$ and $|K_j|<3$ for every solution. Thus long turns are excluded by real total-turn identities and these global estimates, not by inverse-arc branch choices.

## 2. Angle enclosures

For the current turn box with center $c$ and radii $r$, use the 31 unit features, in order:

* $H(t_i)$ (eight);
* unit chord components $X_j/x_{8+j}$, then $Y_j/x_{8+j}$ from (3),(4), with $j=0,\ldots,4$ (ten);
* $A(t_i)$ (eight);
* $A(w_{8+j}/2)/2$ (five).

For a chord define $a,b$ by
$$
 \begin{aligned}
 a&=(r_{2j+1}+r_{(2j+2)\bmod8})/2,\quad b=r_{8+j}&& (j<4),\\
 a&=\sum_{i<8}r_i/8+\sum_{i=8}^{11}r_i/4,\quad b=r_{12}&& (j=4).
 \end{aligned}
$$
With $v,\ell$ rational approximations to the feature value and gradient at $c$, impose on each unit feature $U$ both sides of
$$
 |U-v-\ell\cdot(w-c)|\le E+10^{-36}. \tag{9}
$$
Use the following errors and first-derivative variations, the last column used later in the Jacobian calculation. A derivative at the center has an additional $10^{-36}$ approximation allowance.

| Feature | $E$ | Bound on variation of each used derivative |
|:--|:--|:--|
| $H(t_i)$ | $r_i^2/6$ | $r_i/3$ |
| radial chord | $(a^2+ab+b^2/3)/2$ | $a+b$ |
| central chord | $a^2/2+b^2/24$ | $a+b$ |
| $A(t_i)$ | $(\lvert c_i\rvert+r_i)r_i^2/5$ | $2(\lvert c_i\rvert+r_i)r_i/5$ |
| $A(w_k/2)/2$, $k=8+j$ | $(\lvert c_k\rvert+r_k)r_k^2/80$ | $(\lvert c_k\rvert+r_k)r_k/40$ |

For $H$ and $A$, use
$$
 H(t)=\int_0^1\cos(ut)\,du,\quad |H''|\le1/3,\qquad
 A(t)=\int_0^1(1-u)\sin(2ut)\,du,\quad |A''(t)|\le2|t|/5.
$$
For a radial chord, the angle change at $u$ has magnitude at most $a+(1-u)b$. For the central chord it equals $p+(u-1/2)q$ with $|p|\le a,|q|\le b$. Integrate half the squared change to get the indicated errors; the mixed term integrates to zero for the central chord. Derivative weights in these angle integrals are at most one in magnitude, giving the bound $a+b$. Quarter-turn rotations only permute components and change signs.

At the center use $\widehat\pi$, the first 23 terms of sine and cosine, and the first 23 terms of
$$
 H(t)=\sum_{n\ge0}\frac{(-1)^n t^{2n}}{(2n+1)!},\qquad
 A(t)=\sum_{n\ge0}\frac{(-1)^n2^{2n+1}t^{2n+1}}{(2n+3)!}.
$$
Differentiate these finite sums to obtain derivatives. Arguments are checked to have magnitude at most two, and at most one for $A$. The omitted value and derivative tails are each bounded by $\sum_{e\ge46}(e+1)2^e/e!<10^{-42}$ by the first term and ratios below $1/20$. The angular integrals show that substituting $\widehat\pi$ changes a chord component or one of its turn derivatives by at most $10^{-41}$. The exact factors and first derivatives have magnitude at most one. Thus the product and chain rules, followed by rounding each result to multiples of $10^{-39}$, give errors below $10^{-38}$ in each value or gradient entry. Since turn radii are below one and there are at most 13 derivatives per feature, $10^{-36}$ suffices in (9).

## 3. Checked linear contractions

The [checker](contract.py) embeds $z$ in 151 entries $y$, in these zero-based slots:

| Slots | Contents |
|:--|:--|
|0–38|$z=(x,w,K)$|
|39–69|scaled features $(h,X,Y,U,V)$ of the geometry equations|
|70–100|unit features|
|101–113|squared lengths|
|114–117|corner products $h_{a_j}h_{b_j}$|
|118–133|the four height products per cap in the expanded trapezoids|
|134–141|two products per determinant of consecutive radials|
|142–149|four products per cap using the central edge, caps 0 and 4|
|150|constant one|

All true entries have magnitude at most four by (8), the initial curvature bounds and the integral formulas. For each product $P=uv$ with $u\in[a,b]$, $v\in[c,d]$, use
$$
 P\ge av+cu-ac,\quad P\ge bv+du-bd,\qquad
 P\le bv+cu-bc,\quad P\le av+du-ad.
$$
These are signs of products of endpoint differences. For squares use the secant from above and tangents at both endpoints and the midpoint from below. A unit feature is in $v\pm(E+10^{-36}+\sum_i|\ell_i|r_i)$ from (9). Ranges of scaled features follow by taking the four endpoint products.

Each round imposes the current box bounds, the constant one, the total length cutoff, the linear curvature and all turn-load equations of (1) with $10^{-41}$ tolerance for each load, (9), the matching equations (5), and all areas (6),(7). Product constraints are used in $w_e=x_eK_e$, length squares, unit features multiplied by lengths or their squares, and all indicated area products. This gives 571 inequalities $Ry\le b$. Their necessity for a physical solution in the current box is all that is required.

For each indicated signed objective $v=\pm\mathbf e_i$ the [data](supports.json) give only the row indices on which to seek multipliers. The checker rounds the corresponding columns of $R^T$ to integer scale $10^{20}$, proposes a solution of $R^T\lambda=v$ by partial-pivot integer elimination and floor division, back substitutes at scale $10^{12}$ and clips negative entries to zero. The elimination need not be accurate and is not trusted to solve the equations. The only inference is
$$
 v\cdot y\le \lambda^Tb+4\|v-R^T\lambda\|_1 ,
$$
using nonnegative multipliers and the original unrounded rational rows. This follows by adding valid inequalities and charging the full residual with $|y_j|\le4$. Bounds are rounded out to multiples of $10^{-8}$ and intersected with the current box.

### The 22 representatives cover all 78 signed objectives

Reflection in the vertical axis sends arm $i\mapsto1-i$ modulo 8 and radial $j\mapsto3-j$ modulo 4. Reflection in the horizontal axis sends them to $5-i$ and $1-j$. Either reflection negates the arm and radial turns and curvatures since the edge orientation conventions are preserved while handedness changes. For the central edge vertical reflection also reverses the assigned direction, so it preserves its turn and curvature. Horizontal reflection negates them. All lengths are unsigned.

For each of the three 13-entry blocks take both signs at within-block positions $0,2,8$, both signs of the central length, and just the negative signs of central turn and curvature. These $3\cdot6+2+2=22$ representatives cover all signed objectives by the two reflections and their composition, as checked explicitly. This uses invariance of the **entire class** of normalized solutions. It neither assumes an individual solution symmetric nor requires symmetry of the linear relaxation. Inductively each actual solution and each of its transformed copies satisfies the current box, hence the bound for every representative, so all transported bounds hold as well.

The maximum widths after [seven rounds](contract.txt), in multiples of $10^{-8}$, are
$$
 132859658,\quad97192886,\quad64862314,\quad34343316,\quad
 11335056,\quad1366968,\quad19912 .
$$
This proves the global coverage assertion for the final box $\mathcal B$.

## 4. Injectivity in the contracted box

Use a 39-entry residual map $\mathcal F$ consisting, in order, of the thirteen length-turn-curvature products of (1) written $w_e-x_eK_e$, six curvature equations, the first seven face loads, four corner areas (6), six matching equations (5), and the first three cap areas (7). We need only that every physical solution satisfies these rows. The omitted face-load and area equations were retained in the preceding coverage calculation.

[unique.py](unique.py) evaluates an interval Jacobian $J$ on the entire last box. It uses (9) and the derivative estimates of §2 centered at the midpoint of the box. Values and gradients in subsequent sums and products are propagated by the product rule. For balls of centers $a,b$ and radii $r,s$ their product has center $ab$ with valid radius $|a|s+|b|r+rs$. Take $C$ the exact rational inverse, by row reduction with nonzero pivots, of the Jacobian enclosure's center matrix rounded entrywise to multiples of $10^{-12}$. The checker bounds the row sums of $I-CJ$ by multiplying centers before absolute values and adding radii with absolute coefficients. The [result](unique.txt) is
$$
 \sup_{z\in\mathcal B}\|I-C\,D\mathcal F(z)\|_\infty<1/100.
$$
Integration along segments in the convex box makes $z\mapsto z-C\mathcal F(z)$ Lipschitz with constant at most $1/100$. If two points have equal residual vectors, the difference of their images under this map is their original difference, so those points coincide. This proves injectivity. It is not an existence argument and does not claim the map sends $\mathcal B$ into itself.
