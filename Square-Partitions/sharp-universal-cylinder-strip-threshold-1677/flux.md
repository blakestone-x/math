# The full-group flux certificate

Write $a_0=2903/5000$, $K=2+1/5000$. This note proves two finite-network facts.

1. In $(0,1)\times(0,D)$ with free sides, suppose each label has area at least $a_0$. If $s$ is the number of faces incident to both walls $x=0,1$, and $u$ counts labels with no such face, then $2L+2\ge 2s+Ku$. In particular $L\ge n-1$ and the near-equality core analysis of [batch 1601, §5](../uniform-many-area-rectangle-strips-1601/theorem.md) applies unchanged when $L<n-1+10^{-4}$.
2. On the free-wall cylinder, if no face spans or winds and every area is at least $a_0$, then $2L\ge Kn$.

Here faces are connected, in the polygonal convention of [the main theorem](theorem.md). Item 1 improves the rectangle coefficient of [batch 1645](../weighted-projection-rectangle-strips-1645/theorem.md) from $0.582$ to $0.5806$. It supplies the same measurable rectangle theorem, including uniqueness and the quantitative estimate, by that paper's §5 and its exact-area density bridge. We do not assert sharpness for rectangles.

## 1. The charges

The only change to the projection method of batch 1645 is the treatment of a face touching **neither** wall inside a full group. Instead of reserving an isotropic length allowance all along its boundary, charge it a signed linear flux. The same field works for every such face, and therefore cancels across their common edges.

For the rectangle, group all nonspanning faces by adjacency across edges, ignoring labels for this grouping. A group incident to both walls is full; the other groups are local. Follow the counting convention of [1645, §§2–3](../weighted-projection-rectangle-strips-1645/theorem.md): the budget is two per internal length, one per unit of each end $y=0,D$, nothing on the walls; use outward unit normals $\nu$.

* A spanning face charges $|\nu_y|$ on all its counted boundaries. Add $(r(x)-1)|\nu_y|$ once on external edges of full groups, ends included, where $r$ is the symmetric nonnegative interpolant below of integral at least one.
* A local group uses exactly the local charge of §3 there, with $\gamma=3/4$ on no-wall faces. For a face incident to one wall and projecting a width $b$ inward from it, write $x$ for that local coordinate, reversing also $\nu_x$ when measuring from the right. Its charge is $p\nu_x+D_b(x)|\nu_y|$, with $p=x/b$, $D_b=1-p^2/3$.
* A full group's one-wall face similarly uses $p\nu_x+D_b(x)|\nu_y|$, now with $p=\lambda_b x$ and the profiles below. A no-wall face of the group uses only
  $$
  q(x)\nu_x,\qquad q(x)=t_0(x-1/2),\qquad t_0=69/20.
  $$
  This charge is unchanged under simultaneous reflection of the coordinate and the horizontal normal.

The first bullet, including its signed correction, pays at least $2s$ in aggregate by the slice walk of [1645, §2, equations (1)–(2)](../weighted-projection-rectangle-strips-1645/theorem.md). That count depends on $r$ only through nonnegativity and its integral. The other bullets pay each face of area $v$ at least $K\min(1,v/a_0)$:

* For a local no-wall face use planar isoperimetry, $2\gamma\sqrt{\pi a_0}>K$. For a full no-wall face use divergence: $t_0v$ suffices since $t_0a_0>K$. Such a face has no omitted wall interval, and the flux vanishes on either rectangle end.
* A one-wall charge integrates to at least $\lambda_b v+2\int_0^b D_b$, taking $\lambda_b=1/b$ locally. This follows by divergence with zero omitted-wall flux and by at least two counted endpoints on almost every occupied vertical slice. For local groups the value at $a_0$ is $a_0/b+16b/9\ge8\sqrt{a_0}/3>K$; otherwise the value at $a_0$ is at least $K$ by §2. All coefficients are nonnegative, proving the truncated bound.

For the budget check, the local tests in 1645 remain valid since $13/9<(2-\gamma)^2$ and $\gamma\le1$. There is no edge between different groups. In full groups take $0\le D_b\le1$, $0\le r\le2$, $0\le\lambda_b\le t_0$. Two no-wall faces have opposite normals and cancel on their edge. On an edge with one wall charge and one no-wall flux the sum is
$$
(p-q)\nu_x+D_b|\nu_y|,\qquad
|p-q|=|(\lambda_b-t_0)x+t_0/2|\le t_0/2 .
$$
This fits since $(t_0/2)^2+1<4$; the same formula works in the right wall's coordinate by the reflection rule. At an external edge incident to a span the combined span and correction charge is $r|\nu_y|$. Require
$$
q^2+r^2\le4,\quad p^2+(D_b+r)^2\le4 .
$$
At an end these give the budget as well: a no-wall face has $r-1\le1$, and a one-wall face has $D_b+r-1\le1$. For two one-wall charges require
$$
(p-p')^2+(D_b+D_{b'})^2\le4,\qquad
(p+\bar p)^2+(D_b+\bar D)^2\le4
$$
at the same and respectively opposite local coordinates, with arbitrary admissible widths. These are the same paired tests as in 1645. Cauchy–Schwarz against the unit normal proves each budget. Summing over labels gives item 1.

For item 2 on the cylinder use the full-group face charges everywhere; there is no external correction, span or end. No generic vertical slice can be an entire circle in a single face because that would give winding. Thus one-wall faces still have two endpoints on occupied slices. The horizontal fields are periodic in $y$, so the divergence argument is intrinsic on the cylinder: on cutting one period, artificial seam contributions cancel (in fact each horizontal field has zero flux there). Real interfaces count once in the length, not once per fundamental-domain copy. This proves item 2 without assuming any cyclic slice-walk assertion.

## 2. Exact continuum extension

Follow the construction of [1645, §4](../weighted-projection-rectangle-strips-1645/theorem.md) with $m=40$, $k_0=5$, $h=1/m$, $x_i=ih$. In [profiles.txt](profiles.txt), the first row gives $r(x_j)$ through $j=m/2$; extend by symmetry. The other rows start with $i$ and give $\lambda_i,d_{i,0},\ldots,d_{i,i}$ at width $x_i$. Divide everything except row indices by $10^6$. Interpolate $r$ and each $D_i$ linearly in $x$, with $D_i(x_j)=d_{i,j}$. The subscripts $i$ here denote grid indices.

The checker tests the individual and paired inequalities at every node. At $x_j$ put
$$
V_j=\operatorname{conv}\{(\lambda_i x_j,d_{i,j}):i\ge\max(j,k_0)\}.
$$
By convexity the tests hold for arbitrary vectors in the appropriate hulls, and at $x=x_j+zh$, $0\le z\le1$, in $(1-z)V_j+zV_{j+1}$. In the opposite coordinate interpolate $V_{m-j},V_{m-j-1}$ with those same weights. Both $q$ and $r$ interpolate with them as well.

For $b\le x_{k_0}$ truncate profile $k_0$; $\lambda_{k_0}a_0\ge K$ suffices. For $b=(i+z)h$ with $k_0\le i<m$, define
$$
\omega=\frac{(i+1)z}{i+z},\quad
\lambda_b=(1-\omega)\lambda_i+\omega\lambda_{i+1},\quad
D_b=(1-\omega)D_i+\omega D_{i+1}\quad(0\le x\le x_i).
$$
Continue $D_b$ linearly to $D_b(b)=(1-z)d_{i,i}+z d_{i+1,i+1}$. These vectors belong to the interpolated hulls since $b\lambda_b=(1-z)x_i\lambda_i+zx_{i+1}\lambda_{i+1}$; in the partial interval the graph of allowed vectors with coordinate $x$ is the convex hull of the two end slices.

Put $Q(b)=a_0\lambda_b+2\int_0^b D_b$, $Q_i=Q(x_i)$. The trapezoid rule is exact at the nodes. As in (9) of 1645, $(i+z)(Q(b)-K)$ is cubic in $z$ with endpoint Bernstein coefficients $i(Q_i-K),(i+1)(Q_{i+1}-K)$ and the two interior ones, $j=0,1$,
$$
\frac{(2-j)i(Q_i-K)+(1+j)(i+1)(Q_{i+1}-K)
+h[(2i+j)d_{i,i}-(i+1)d_{i+1,i}-(i+1+j)d_{i+1,i+1}]}3 .
$$
Indeed only the final partial interval differs from the weighted sum of full trapezoid integrals. Nonnegativity of all four coefficients proves $Q(b)\ge K$ at every real width.

Run `python3 -IB check.py` and compare [replay.txt](replay.txt). The integral of $r$ is $20000031/20000000$. There are 846 profile nodes, 22,686 ordered same-wall and 12,271 opposite-wall tests; the 70 interior coefficients have minimum $5088089/3750000000$. The rational checker verifies the exported data, not the floating-point optimization used to find it. It does not replace the geometric arguments.
