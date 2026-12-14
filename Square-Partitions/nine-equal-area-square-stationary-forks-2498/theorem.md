# Nine equal areas: stationary classification below 3.901 for six fork incidences

## Theorem and hypotheses

In the unit square count interior interface length $L$ once; the walls are free. Consider the following six incidences, allowing square symmetries and permutations of the chambers.

Number eight distinct tips $T_0,\ldots,T_7$ counterclockwise, two on each **open** side, starting from the leftmost bottom tip. Peripheral chamber $i$ occupies the wall interval $T_i$ to $T_{i+1}$, which contains $c_i=i\bmod 2$ square corners. Subscripts of peripheral objects are modulo eight. The remaining chamber has label 8. The fork set $J$ is one of

| Data index | $J$ |
|--:|:--|
| 0 | $\varnothing$ |
| 1 | $\{1\}$ |
| 2 | $\{1,3\}$ (adjacent) |
| 3 | $\{1,5\}$ (opposite) |
| 4 | $\{1,3,5\}$ |
| 5 | $\{1,3,5,7\}$ |

Put $I=\{0,\ldots,7\}\setminus J$, $S=\{j+1:j\in J\}$. Every tip has an arm $A_i:T_i\to V_i$. For $j\in J$ the two arms end together at $V_j=V_{j+1}$, with one stem $R_{j+1}:V_{j+1}\to U_{j+1}$. For $i\in I\setminus S$, put $U_i=V_i$. The central chamber is bounded by the simple positive cycle on $U_i$ in cyclic order on $I$, edge $C_i$ going from $U_i$ to its successor. The oriented (left, right) chamber pairs are

$$
 A_i:(i-1,i),\qquad C_i:(8,i),\qquad R_i:(i-2,i).
$$

The edges have positive lengths and are simple, regular circular arcs or line segments. There are no other edges, identifications, intersections or wall contacts. All nine faces are Jordan domains, each of area exactly $1/9$. By **pressure balance** we require perpendicular wall incidence, $120^\circ$ triple points, and signed turning curvature on every oriented edge equal to $p_{\rm left}-p_{\rm right}$ for one list of chamber pressures. No symmetry, sign of bending, or short-arc branch is assumed.

**Theorem (computer-assisted).** Among these incidences, a pressure-balanced network at the inclusive cutoff $L\le 3.901$ must have two adjacent forks. There is at most one such unlabelled drawing for each choice of the side between those forks.

**With the construction in 2495** there are exactly four such unlabelled drawings in the fixed square, one class modulo square symmetries. Each has length strictly between $3.900960118029777144210855$ and $3.900960118029777144210856$.

The result does not imply that any particular incidence is forced for an arbitrary partition, or that the constructed network is locally or globally minimizing. The adjacent-fork pattern is the numerical candidate of [Cox and Flikkema, Figure 1 and Table 1](https://pure.aber.ac.uk/ws/portalfiles/portal/149345/cox_flikkema_v17i1r45.pdf). For a related method in the eight-area case see [the two stationary fork exclusions](https://github.com/blakestone-x/math/blob/e8ba0ecf098b450aa5c1eb50a14f83f00ca2d47b/Square-Partitions/eight-equal-area-square-forked-wheel-exclusions-2458/theorem.md). Neither reference supplies a numerical premise.

## 1. Global edge boxes from anisotropic isoperimetry

Use the 16 edges in order: arms in increasing index, then cycles in increasing index, then the stems $R_{j+1}$ in increasing order of $j\in J$. This last convention puts $R_0$ last if present. Write $x_e$ for lengths.

For each chamber choose the convex hull $P_i$ of a nonempty list of integer points. Write $H_i$ for twice its area by the shoelace formula. For each edge $e$ require all vertex cross-distances of its two bodies at most the nonnegative capacity $b_e$. For each of the four outward unit wall normals $n$, put $Z_n=\max h_{P_i}(n)$ over bodies of faces occupying part of that side; $h_P(n)=\max_{u\in P}u\cdot n$. The $i$th interval meets precisely the sides from $\lfloor i/2\rfloor$ through $\lfloor i/2\rfloor+c_i$ modulo four, starting with side 0 at the bottom.

Then
$$
 \sum_e b_e x_e\ \ge\ C=\sum_{i=0}^8\left\lfloor\sqrt{2H_i/9}\right\rfloor-\sum_n Z_n. \tag{1}
$$
Indeed, extend each face by zero outside the square and use the planar anisotropic isoperimetric inequality, [Figalli, Maggi and Pratelli, (1.4), (1.6)](https://people.math.ethz.ch/~afigalli/papers-pdf/A-mass-transportation-approach-to-quantitative-isoperimetric-inequalities.pdf). Its full outward support integral is at least $2\sqrt{|P_i|/9}$. Translation to include zero in the body preserves the integral by constant-vector flux; for a point or segment the right side vanishes and the translated support is nonnegative. At an interface the two opposite supports sum to at most $b_e$ by the cross-distance test, which extends to the hulls by convexity. The integrated wall supports on a side of length one sum to at most $Z_n$ even if $Z_n$ is negative. This proves (1).

For data indices $0,1,5$, the files `nom0.json`, `nom1.json`, `nom5.json` give $[b,(P_i)_i]$ with common capacity $b$. The checked $(C,b)$ are respectively

$$
 (674989108,172534227),\quad (557725470,142765652),\quad (559158964,141724815).
$$

Each satisfies $1000 C>3901 b$, excluding these three incidences without pressure balance.

For indices $h=2,3,4$ the two `lengths-h-part.json` files per incidence give lists $[i,s,b,(P_j)_j]$, $s=\pm1$, $D=10^6$, $b\ge D$. All capacities are $b$ except $b_i=b+sD$. Assuming $L\le3901/1000$, (1) yields

$$
 1000s x_i\ \ge\left\lfloor (1000C-3901 b)/D\right\rfloor.
$$

The checker computes the hulls, squared integer distances, integer square roots and wall maxima. It uses 18, 10, 18 signed tests respectively, transferring the bounds by whole-class symmetries as explained next. The resulting boxes in [the transcript](verify.txt) have $0<x_e<1/2$ in every coordinate.

### Which symmetries are used

On interval labels the square group acts by $f(i)=r\pm i\bmod8$, $r=0,2,4,6$, fixing 8. Indeed a quarter turn shifts the labels by two, and reflection in the vertical midline sends $i$ to $-i$. Renumbering tips after reflection reverses interval order. Keep only the maps preserving $J$ as a set. The prescribed branches and cycle are carried to the same incidence. In particular an edge with chamber pair $(a,b)$ is carried to the unique edge with unordered pair $\{f(a),f(b)\}$, since the 16 unordered pairs are all distinct. Its length is unchanged. If the target ordered pair is $(f(a),f(b))$, its signed curvature is unchanged; otherwise its sign reverses. This follows directly from the transported pressures and the convention left minus right. Its signed turn transforms with the same sign.

Thus a bound on a signed coordinate valid for **all** solutions transports to its entire signed orbit, using the inverse symmetry on an arbitrary solution. No symmetry is imposed on an individual solution, and the relaxation itself need not be invariant under the group.

## 2. All turning branches

Let $q_i=p_8-p_i$ with $q_8=0$. Let $B$ have column $\mathbf e_b-\mathbf e_a$ for edge $(a,b)$ with $\mathbf e_8=0$. Write $K,w$ for signed curvatures and total turns. Necessarily
$$
 K=B^Tq,\qquad w=\operatorname{diag}(x)K,\qquad
 Bw=(\pi/6)\lambda,\qquad
 \lambda_i=\begin{cases}
 -1&i\in J,\\
 -2+3c_i+2(\mathbf1_{i\in S}+\mathbf1_{i+1\in J})&i\in I .
 \end{cases} \tag{2}
$$
For a positive traversal of peripheral face $i$ the integrated arc curvature is $-(Bw)_i$. The two tips contribute $\pi$, a corner contributes $\pi/2$, and each triple point contributes $\pi/3$. A fork face has one triple point, the other faces two plus the indicated extras. Total turning of the Jordan boundary is $2\pi$, proving (2) in the reals, not only modulo a full turn.

Set $M=B\operatorname{diag}(x)B^T$. It is positive definite throughout the length box since $x>0$ and the dual graph is connected to chamber 8. Hence $Mq=(\pi/6)\lambda$ determines $q$. Each coefficient matrix of a single length in $M$ has rank one, so $\det M$ is positive and separately affine. For column $b_e$ of $B$,
$$
 K_e\det M=-\det\begin{pmatrix}M&(\pi/6)\lambda\\ b_e^T&0\end{pmatrix}.
$$
This numerator is also separately affine and is independent of $x_e$, since varying that length adds multiples of the bottom row to the top rows. Consequently multiplication by $x_e$ retains separate affinity for the numerator of $w_e$. By multilinear interpolation each ratio is a weighted average of its corner values, with weights proportional to the nonnegative interpolation weights times the positive corner denominators.

The file `boxes.py` checks all $2^{16}$ corners per incidence. For integral $Y=1000x$ it solves $B\operatorname{diag}(Y)B^T u=1000\lambda$ by fraction-free elimination with positive pivots and exact cancellations checked. Then $q=(\pi/6)u$. The rational extrema before multiplying by $\pi/6$ are compared by cross multiplication. With
$$
 \widehat\pi=3.1415926535897932384626433832795028841971693993751
$$
the bound $|\widehat\pi-\pi|<10^{-41}$ follows by checking 36 terms per arctangent in $16\arctan(1/5)-4\arctan(1/239)$ and bounding the two remainders by the next terms. Including this error, round endpoints outward at scale $10^8$. The checked boxes have $|w_e|<1$, $|K_e|<3$. Thus major arcs are excluded, not discarded by an inverse trigonometric choice.

## 3. Necessary displacement, closure and area equations

Use the orthonormal frame at tip $i$ with first axis along the positively oriented wall and second axis inward. Put
$$
 H(t)=\sin(t)/t,\qquad A(t)=(t-\sin t\cos t)/(2t^2),\qquad H(0)=1,\quad A(0)=0.
$$
An arm of length $d_i=x_{A_i}$ and turn $t_i=w_{A_i}$ starts at $\pi/2$ and ends at height $h_i=d_iH(t_i)$ above its wall. Integrating the tangent, the displacement of any arc of length $x$ with angles $\alpha$ to $\beta$ is
$$
 xH((\beta-\alpha)/2)(\cos((\alpha+\beta)/2),\sin((\alpha+\beta)/2)). \tag{3}
$$

For stem $R_i$ the initial angle in frame $i$ is $\pi/6+t_i$, and the end angle adds $w_{R_i}$. The arm-to-stem transition turns clockwise through $\pi/3$ by the prescribed sectors. Continuing from the stem, or directly from a single arm, to the cycle turns clockwise through another $\pi/3$ from that incoming edge. Thus the initial and terminal angles of $C_i$ in frame $i$ can be taken as
$$
 \begin{aligned}
 \alpha_i&=\pi/6+t_i+\mathbf1_{i\in S}(w_{R_i}-\pi/3),\\
 \beta_i&=(-1+3c_i)\pi/6+t_{i+1}+\mathbf1_{i+1\in J}(\pi/3+w_{R_{i+2}}).
 \end{aligned}
$$
Absent terms are omitted. The second line follows from the active row in (2), which gives $\beta_i-\alpha_i=w_{C_i}$ exactly.

For each peripheral face put $j=i+1$. Form a chain from $V_i$ to $V_j$, empty for $i\in J$. Otherwise take $R_i$ if present, $C_i$, and the reverse of $R_{i+2}$ if $j\in J$. For this last part the positive wall frame is a quarter turn ahead, so a displacement $(u,v)$ in its own frame contributes $(v,-u)$ in frame $i$ after reversal. Write $(X_i,Y_i)$ for the sum of the part displacements $P_r$ in frame $i$. The signed area between the forward chain and its chord is
$$
 G_i=\sum_{\text{parts }e}\pm x_e^2 A(w_e/2)/2
       +\tfrac12\sum_{r<s}\det(P_r,P_s),
$$
using minus on the reversed stem. The first terms are the signed circular sectors less their triangles; the second is polygonal area by shoelace.

For each odd $i$ the coordinates of $V_i,V_j$ in frame $i$ relative to their common wall corner must be $(-h_j-X_i,h_i)$ and $(-h_j,h_i+Y_i)$. Consequently for each even $i$ the matching conditions are
$$
 h_i+Y_i=h_{i+1},\qquad
 h_{i-1}+Y_{i-1}+X_i+h_{i+2}+X_{i+1}=1. \tag{4}
$$
These sum signed displacements and hold regardless of the order of the projected feet. The odd-index corner formulas also show that the lengths and $q$ determine all $V_i$ in the fixed square. Subtracting the arm displacements gives every tip, and adding stem displacements gives all $U_i$. Hence equal parameters determine equal embeddings.

For an inward arm the correction from the wall perpendicular through its terminal point is $a_i=d_i^2 A(t_i)$. Indeed in arm coordinates $(u(s),v(s))=d_i(\cos(st_i)-1,\sin(st_i))/t_i$, integrate $(u(s)-u(1))v'(s)$ over $[0,1]$, using the continuous formula at zero. The positive traversal follows the wall, inward arm $j$, reverse chain, outward arm $i$. Replacing the arms by their terminal perpendiculars and the chain by its chord gives the signed trapezoid or corner polygon below, the latter by the odd-index corner coordinates. Thus
$$
 D_i+a_j-a_i-G_i=1/9,\qquad D_i=\begin{cases}
 (h_i+h_j)X_i/2&i\text{ even},\\
 h_i h_j+h_iX_i+h_jY_i+X_iY_i/2&i\text{ odd}.
 \end{cases} \tag{5}
$$
Equations (2), (5), (4) after substituting $K,w$ define the 24 residuals $F(x,q)$ in `system9.py`. The next relaxation uses $x,w,K$ as separate coordinates.

## 4. Rational outer relaxation

In `model.py` start with the box on $z=(x,w,K)$ from Sections 1–2 and impose $\sum x_e\le3901/1000$. Use (2), allowing $10^{-41}$ error for each load constant. To impose the pressure relations put $q_i=K_{C_i}$ for $i\in I$ and $q_i=q_{i-1}+K_{A_i}$ for $i\in J$, then impose the remaining arm and stem relations.

For a feature $U$ of the turns use a linear enclosure at the midpoint $c'$ of the turn box with radii $r$:
$$
 |U-v-g\cdot(w-c')|\le E+10^{-36}.
$$
Its enclosing interval is $v\pm(E+10^{-36}+\sum |g_i|r_i)$. For the exact value and gradient the following Taylor errors $E$ suffice:

* For $H(t_i)$ take $r_i^2/6$, since $H(t)=\int_0^1\cos(st)\,ds$.
* For $A(w_e/g_0)/g_0$, $g_0=1$ on arms and 2 elsewhere, take $(|c'_e|+r_e)r_e^2/(5g_0^4)$. Indeed $A(t)=\int_0^1(1-s)\sin(2st)\,ds$ gives $|A''(t)|\le2|t|/5$.
* For a unit component of (3) take $(r_0^2+r_0r_1+r_1^2)/6$, where $r_0,r_1$ bound the absolute variations of the two affine endpoint angles by summing the involved turn radii. This integrates half the square of $(1-s)r_0+sr_1$ along the tangent parametrization, allowing shared variables.

The code computes $v,g$ using $\widehat\pi$ and the first 23 terms of the power series of sine, cosine, $H$ and
$$
 A(t)=\sum_{m\ge0}(-1)^m2^{2m+1}t^{2m+1}/(2m+3)!.
$$
It checks input magnitudes at most 2 and for $A$ at most 1. For each series and its differentiated series the remainder in absolute value is at most $\sum_{e\ge46}(e+1)2^e/e!<10^{-42}$ by the leading term and successive ratios below $1/20$. The substitution of $\widehat\pi$ changes a unit component and its first turn derivatives by at most $10^{-41}$ from the tangent integral, since the absolute coefficients of $\pi$ and of each turn in either endpoint angle are at most one. The factors $H$, cosine, sine and their first derivatives have magnitude at most one. Combining products and chain rules and rounding values and gradient entries to multiples of $10^{-39}$ costs less than $10^{-38}$ per entry. At most four turn derivatives enter a feature and all radii are below one, proving the stated $10^{-36}$ allowance.

With factors $u\in[a,b]$, $v\in[c,d]$, the product slot $P=uv$ obeys
$$
 av+cu-ac,\ bv+du-bd\ \le P,\qquad
 P\le bv+cu-bc,\ av+du-ad ,
$$
meaning both lower bounds and both upper bounds, by multiplication of endpoint differences. The four endpoint products enclose the value. For a square take the secant above and the tangents at the endpoints and midpoint below. Add and negate intervals for sums and negatives. These rules implement $w_e=x_e K_e$, all heights, displacement and area corrections, and products in chain and baseline areas. Impose (4) and (5) on those slots.

Every actual solution extends to a vector $y$ of all slots with $\|y\|_\infty\le4$. Indeed $x_e<1/2$, $|w_e|<1$, $|K_e|<3$; unit features have magnitude at most one, individual displacements below $1/2$, and even products of two three-part chain components below $9/4$. No sufficiency of the relaxation is needed.

## 5. Exact signed dual checks

Write all rows as $Ry\le b$, with the 48 primary slots $z$ first. Use zero-based indices in the files. Each `update-h-k.json` contains triples $[i,s,S]$, $s=\pm1$, with a list $S$ of row indices. These lists are used only to propose nonnegative multipliers: `dual.py` uses integer elimination on the rounded supported columns of $R^T$ at scale $10^{20}$, back substitution at scale $10^{12}$, and clipping at zero. The resulting $\lambda$ in units of $10^{-12}$ is checked against the **original exact rational rows**, charging the entire coefficient residual:
$$
 s z_i\le\lambda^T b+4\|s\mathbf e_i-R^T\lambda\|_1 .
$$
This bound is rounded up to a multiple of $10^{-8}$ and applied to every signed coordinate in its orbit from Section 1. Intersect the resulting intervals with the old box, rebuilding the rows only for the next round. All solutions remain covered by induction, whether or not the approximate elimination found sharp multipliers.

For opposite forks and for three forks the final `reject-h.json` gives pairs of row indices and nonnegative integer weights $\mu$. An extended solution would imply $0\le\mu^T b+4\|R^T\mu\|_1$. The checker finds the opposite strict inequality. The rejection margins here are lower bounds for the negated expression **before** division by $10^{12}$.

| Index | Rows | Slots | Successive update sizes | Rejection margin |
|--:|--:|--:|:--|--:|
| 2 | 641 | 172 | 47, 51, 52, 54, 54, 54 | not used |
| 3 | 633 | 170 | 26, 28 | 194301688 |
| 4 | 653 | 175 | 40, 43, 48, 50, 52, 52 | 69640011 |

## 6. Injectivity and existence are distinct

For adjacent forks the maximal final widths in $x,w,K$ respectively are $0.00555759,\ 0.00569860,\ 0.01503421$. Build a rectangular box $Z$ on $(x,q)$ using the length intervals and the curvature expressions for $q$ in Section 4. It contains all possible solution parameters.

The file `verify.py` uses `exact9.py` to evaluate $DF$ by interval differentiation on all of $Z$. The arithmetic has integer endpoints with denominator $10^{56}$, directed outwards. Machin's formula uses 44 terms of each arctangent and the first omitted term for error. For sine, cosine, $H$ and $A$ use 32 terms with Horner evaluation in the squared argument, extra factor of the argument for odd series, and differentiate simultaneously. With the same argument limits as in Section 4 the omitted value and derivative tails are bounded by
$$
 \sum_{e\ge64}(e+1)2^e/e!\le2\cdot65\cdot2^{64}/64!<10^{-56}.
$$
One unit outwards on each side suffices. A rational matrix $D_0$ is proposed by rounding the midpoint interval Jacobian entries to twelve decimal places, inverting by rational elimination and rounding again. Directed evaluation checks the maximum absolute row sum bound
$$
 \sup_{Z}\|\mathrm{Id}-D_0DF\|_\infty\le
 \frac{79936704106013483905506529623232249485875265197919319003}{10^{56}}<\frac45 .
$$

If $F$ takes equal values at two points of this convex box, apply the derivative bound to $z\mapsto z-D_0F(z)$ on the joining segment. The distance of the points is at most $4/5$ of itself. Thus there is at most one root in $Z$, hence at most one embedding for the prescribed orientation by Section 3. No self-map claim or existence argument on this large box is needed.

For existence only, use the **adjacent-pair construction** of [2495](../nine-equal-area-square-six-constructions-2495/theorem.md), whose proof has SHA-256 `1f0e4cc984a083f7419d3767bb979c88ae6fdb8774dd21774ed1d578b382e817` and whose seven-file manifest has SHA-256 `b8d06af919194056a6b7cea24dcaf36677641811109ec74a6e5583e8e03965dc`. Its local contraction and embedding checks give a network satisfying exactly these hypotheses at length below $3.901$. Rotating gives a drawing for each of the four choices of the side joining the two fork corners. These choices are distinguishable in the unlabelled embedded graph: the paired tip arms at the two corners meet directly at a common endpoint for each of those corners, unlike the other corners. Reflection preserving that side cannot give a second drawing by the same whole-class uniqueness. Hence the four drawings form one class.

## Reproduction

From this directory with Python 3.10 or later, standard library only and assertions enabled:

```sh
set -e -o pipefail
python3 -B verify.py | diff -u verify.txt -
```

This verifies the exclusions and injectivity. The copies of `system9.py` and `exact9.py` here match 2495 byte for byte; the verifier reads only the current directory. To verify existence and the quoted length interval as well, separately run `python3 -B upper9.py | diff -u upper9.txt -` in 2495 with pipe failure enabled. No optimization solver is needed in either replay.
