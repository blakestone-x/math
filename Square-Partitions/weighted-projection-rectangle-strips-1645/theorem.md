# A weighted projection bound for strip partitions of rectangles

## 1. Conclusion and proof strategy

In $R=(0,1)\times(0,H)$ prescribe $n\ge2$ positive labeled areas $A_i$ summing to $H$, all at least
$$
a=\frac{291}{500}=0.582.
$$
For measurable partitions of $R$ with those areas set $L=\tfrac12\sum_i P(E_i;R)$, using relative perimeter, so internal interfaces count once. Connectivity and regularity are not assumed. Then **the minimum is $n-1$, attained precisely by horizontal strips in arbitrary label order**, modulo null sets. If $\varepsilon=L-(n-1)<10^{-4}$ and $d$ is the minimum summed label symmetric difference from these strip partitions, then
$$
d\le4\sqrt{2(n-1)\varepsilon+\varepsilon^2}+4n\varepsilon^2/\pi .
$$
For shorter side $w$, first divide lengths by $w$ and areas including $d$ by $w^2$. In particular, equal areas suffice at aspect ratio $0.582n$.

This strengthens the $0.63$ sufficient coefficient of [batch 1601](../uniform-many-area-rectangle-strips-1601/theorem.md). Its finite connected staircase comparison still rules out every universal coefficient below $1/\sqrt3$. We **do not** identify the sharp threshold or claim priority.

The main change is to pay for a spanning face's projection **in aggregate**, not independently at each point. To do so, first join adjacent nonspanning faces into regions, ignoring their labels. For a region running all the way across the rectangle, we lower the projection weight near the walls and compensate toward the center. A walk on an ordered path accounts for the possibility that a vertical line returns to the same region many times. A separate convex interpolation of horizontal and vertical charges then gives a finite rational certificate for all widths simultaneously.

## 2. Faces and the slice walk

Use the finite polygonal networks of [batch 1601, §1](../uniform-many-area-rectangle-strips-1601/theorem.md), with exact areas. Call $x=0,1$ the walls and $y=0,H$ the ends. Count an incidence with a wall only through an interval of positive length. A face touching both walls is a **span**. Let $s$ count spans, and $u$ count labels with no span.

Group all other faces by edge adjacency among them, ignoring labels, into connected components; internal edges within these groups still count in $L$. A group touching both walls is **full**; write $c$ for the number of full groups. All other groups are **local**, so all the wall contacts of any one local group, if any, are with the same wall. A span and a full group each form a connected object joining the two walls: for a group include its internal seams between adjacent faces. Distinct groups cannot share an edge.

For a generic vertical line at $x$, let $S(x)$ count intervals occupied by spans and $C(x)$ intervals occupied by full groups. Count each span separately even if an adjacent face is also a span, but suppress the internal cuts of a group for this count. We claim
$$
S(x)\ge s,\qquad C(x)\ge c,\qquad S(x)-s\ge C(x)-c. \tag{1}
$$
Choose a simple polygonal crossing path inside each span and each full group, ending on its two wall intervals. These paths are disjoint and have a common bottom-to-top order by Jordan separation. Each object is path connected away from the other paths, hence has that same relative order with respect to all the other paths. Every vertical line traverses all the objects.

On the vertical line read the word of these ordered objects, omitting the intervals occupied by local groups. Compress consecutive identical entries. This cannot reduce the number of full-group entries: two separated intervals in the same full group have an intervening span, since one cannot cross directly from that group to any other group. The compressed word starts at the first object, ends at the last, and moves in steps of one in this order. Indeed the initial and final portions join the respective ends to their first object without meeting any other selected path; two consecutive different entries are joined along the line without meeting any third path. Connecting inside the objects to their selected paths proves the assertions by separation. In particular no two neighboring objects in the order can both be full groups: each order edge is traversed and a full group can only leave into a span, apart from the rectangle ends.

Number the objects $1,\ldots,s+c$. Let $h_j$ count the downward steps across the edge from $j+1$ to $j$, putting $h_0=h_{s+c}=0$. The number of occurrences of object $j$ in the compressed word is $1+h_{j-1}+h_j$, since each order edge has one more upward step than downward. Each $h_j$ contributes to at least as many spans as full groups, proving (1). The assertions for zero or one object use the same count with no order edges.

Let $r:[0,1]\to[0,\infty)$ be a symmetric piecewise linear function with $\int_0^1 r\ge1$. It follows that
$$
\int_0^1 \{2S(x)+2(r(x)-1)C(x)\}\,dx\ge 2s. \tag{2}
$$
In fact the integrand minus $2s+2(r(x)-1)c$ is nonnegative by (1). The point is that $r$ need not be at least one pointwise.

## 3. Boundary budgets

There is a total budget $2L+2$, two per unit internal length and one per unit end length, with the walls free. Use an outward unit normal $\nu=(\nu_x,\nu_y)$ for each face.

* Charge $|\nu_y|$ on every counted side of a span. Additionally charge $(r(x)-1)|\nu_y|$ once on every **external** boundary element of a full group, including on the rectangle ends. These latter corrections can be negative. The integrated sum of these charges is the left side of (2) by projection, so pays at least $2s$.
* A nonspanning face with no wall contact receives a constant $\gamma=37/50$ on its whole boundary.
* A nonspanning face meeting one wall uses local coordinates $x$ measured from that wall, changing also the sign of the horizontal normal when measuring from the right. Its projection has width $b\in(0,1]$. Give it the charge
$$
p_b(x)\nu_x+D_b(x)|\nu_y|,\qquad p_b(x)=\lambda_b x,\qquad \lambda_b,D_b\ge0. \tag{3}
$$
Symmetry makes the same $r(x)$ available in either frame.

Set $K=2+1/5000$. We require
$$
\lambda_b a+2\int_0^b D_b(x)\,dx\ge K. \tag{4}
$$
Then every nonspanning face of area $v$ earns at least $K\min(1,v/a)$. Indeed, (3) integrates to at least $\lambda_b v+2\int_0^b D_b$: use divergence with zero flux on the omitted wall and at least two counted endpoints on almost every nonempty vertical slice of the connected face. The nonnegative coefficients then give the assertion on either side of $a$. For the no-wall rule, use planar isoperimetry and $2\gamma\sqrt{\pi a}>K$.

In a local group take $\lambda_b=1/b$ and $D_b(x)=1-(x/b)^2/3$. The left side of (4) is $a/b+16b/9\ge8\sqrt a/3>K$. Writing $p=x/b$ and $D=1-p^2/3$, we have
$$
p^2+(D+1)^2\le4,\qquad p^2+D^2\le13/9<(2-\gamma)^2.
$$
Thus (3) fits opposite a span or a no-wall charge, and $D\le1$ fits at an end. For two wall charges in this same group the local orientations agree. If $p\ge p'$ then $(p-p')^2+(D+D')^2\le p^2+(D+1)^2\le4$, as required. The no-wall charge also fits opposite itself, opposite a span and on an end.

For full groups use the profiles constructed below. Besides $0\le D\le1$, $0\le r\le2-\gamma$, we require at each $x$:
$$
p^2+(D+r(x))^2\le4,\qquad p^2+D^2\le(2-\gamma)^2, \tag{5}
$$
$$
(p-p')^2+(D+D')^2\le4,\qquad
(p+\bar p)^2+(D+\bar D)^2\le4. \tag{6}
$$
Here $(p,D),(p',D')$ can come from any widths at least $x$ at the same local coordinate, and $(\bar p,\bar D)$ from any width at least $1-x$ at the opposite coordinate $1-x$. Equation (6) handles two wall charges incident to the same edge, with the plus sign for opposite walls. The second inequality of (5) handles a no-wall neighbor. At a full-group boundary with a span, the span and correction together charge $r|\nu_y|$, so the first inequality of (5) gives the needed budget. At an end, $D+r\le2$ gives $D+(r-1)\le1$. For no-wall faces the same two external checks follow from $\gamma+r\le2$. These checks are just Cauchy–Schwarz against the unit normal. Every edge between different groups would have merged them, so no local/full pairing is needed.

Summing truncated fractions over a label without a span gives at least one, because its area is at least $a$. The other labels have at least one span apiece. Thus
$$
2L+2\ge2s+Ku\ge2n+u/5000. \tag{7}
$$

## 4. A continuum certificate from finitely many vectors

Let $m=56$, $k_0=14$, $h=1/m$ and $x_i=ih$. The data in [profiles.txt](profiles.txt) give $r(x_j)$ through $j=m/2$ in the first row; use symmetry and linear interpolation. Subsequent rows start with an integer $i$ from $k_0$ to $m$, then specify $\lambda_i$ and $d_{i,0},\ldots,d_{i,i}$ for width $x_i$. Except for the row index, divide every entry by $10^6$. Write $D_i$ for the linear interpolant of the $d_{i,j}$ at $x_j$. The subscript $i$ here denotes the grid index, not the width.

At each grid coordinate $x_j$ consider the convex hull
$$
V_j=\operatorname{conv}\{(\lambda_i x_j,d_{i,j}):\max(j,k_0)\le i\le m\}.
$$
The verifier checks (5) and (6) on all generators at every coordinate and its reflected coordinate. Each norm condition is convex in all its entries jointly, so it holds on the indicated hulls, including arbitrary independent choices of the two vectors. For $x=x_j+t h$, $0\le t\le1$, allow any vector in
$$
V(x)=(1-t)V_j+t V_{j+1}, \tag{8}
$$
the set of such convex combinations. The same tests still hold by convexity: the opposite coordinate uses weights $1-t,t$ on $V_{m-j},V_{m-j-1}$, in that order, and $r$ is interpolated with the same weights.

For $b\le x_{k_0}$ simply truncate profile $k_0$ to $[0,b]$. Its area term alone suffices. For $b=(i+t)h$, $k_0\le i<m$, put
$$
\omega=\frac{(i+1)t}{i+t},\qquad
\lambda_b=(1-\omega)\lambda_i+\omega\lambda_{i+1}.
$$
On $[0,x_i]$ use $D_b=(1-\omega)D_i+\omega D_{i+1}$. Set
$$
D_b(b)=(1-t)d_{i,i}+t d_{i+1,i+1}
$$
and use linear interpolation on $[x_i,b]$. The vector $(p_b,D_b)$ lies in (8) up to $x_i$ by interpolation. At $b$ it does too, since $b\lambda_b=(1-t)x_i\lambda_i+t x_{i+1}\lambda_{i+1}$. On the last partial mesh interval it is the linear interpolation of these admissible endpoint vectors. This remains admissible because the set of $(x,p,D)$ over that mesh interval is the convex hull of its two end slices. In particular the check applies to every real width, not merely the grid values.

Write $Q(b)$ for the left side of (4) and $Q_i=Q(x_i)$. The trapezoidal integral is exact:
$$
Q_i=a\lambda_i+h\left(2\sum_{j=0}^i d_{i,j}-d_{i,0}-d_{i,i}\right).
$$
For an intermediate width the last partial interval replaces $\omega h(d_{i+1,i}+d_{i+1,i+1})$ in $(1-\omega)Q_i+\omega Q_{i+1}$ by $th(D_b(x_i)+D_b(b))$. Thus
$$
\begin{aligned}
(i+t)(Q(b)-K)={}& i(1-t)(Q_i-K)+(i+1)t(Q_{i+1}-K)\\
&+h t(1-t)\big[(2i+t)d_{i,i}-(i+1)d_{i+1,i}-(i+1+t)d_{i+1,i+1}\big].
\end{aligned} \tag{9}
$$
The endpoint Bernstein coefficients of this cubic are $i(Q_i-K),(i+1)(Q_{i+1}-K)$. For $j=0,1$ the two interior coefficients are
$$
\frac{(2-j)i(Q_i-K)+(1+j)(i+1)(Q_{i+1}-K)
+h[(2i+j)d_{i,i}-(i+1)d_{i+1,i}-(i+1+j)d_{i+1,i+1}]}3 .
$$
The verifier checks that all these numbers are nonnegative. This proves (4) throughout since the Bernstein basis $\binom{3}{j}t^j(1-t)^{3-j}$ is nonnegative. The check also includes the small-width margin, $r$ bounds and integral, all signs, and the simple scalar guards using $\pi>333/106$.

Run `python3 check.py` without optimization and compare [replay.txt](replay.txt). The 1,548 profile nodes give 53,320 ordered same-wall and 31,389 ordered opposite-wall tests. The 84 interior Bernstein coefficients have minimum $7169/4375000$, and $\int_0^1r=56000089/56000000$. Profile discovery used a floating-point linear optimization with successively added supporting halfplanes for Euclidean norm balls. The proof needs only the resulting table, independently checked by integer and rational arithmetic, not optimality of that optimization.

## 5. Passage to arbitrary partitions

Inequality (7) is the precise finite-network input of [batch 1601, §§5–6](../uniform-many-area-rectangle-strips-1601/theorem.md). The remaining stability and exact-area approximation arguments there use no $0.63$ lower bound. Briefly, if $\varepsilon<10^{-4}$ then (7) gives a spanning core per label. Projection costs at least two for each core, so the other faces have total counted perimeter at most $2\varepsilon$ and total area $\delta\le2\varepsilon^2/\pi$ by one-wall reflection and isoperimetry. Reassigning those faces to adjacent cores permits an ordered comparison by horizontal strip prefixes. Total vertical variation $Y$ of the repaired interfaces satisfies $Y^2\le2(n-1)\varepsilon+\varepsilon^2$ and the resulting summed distance is bounded by $4Y+2n\delta$, as in §5 there.

Use the same [exact-area density bridge](../four-equal-areas-minimum-perimeter-1453/density.md) as in §6 there. The areas are fixed exactly during approximation, so equality at the lower area threshold causes no difficulty. Length and distance converge, the strict deficit condition eventually persists, and zero deficit forces a strip partition. Infinite length cannot minimize. The strips themselves have exactly $n-1$ unit cuts.

See [sources and scope](prior-art.md) for comparisons and open questions.
