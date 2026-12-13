# Mixed spans: two small asymmetric certificates

This supplies the 11 and 21 steps of [the main proof, §3](theorem.md). The numbers encode the counts of one-wall faces on the left and right, not all labels. There are respectively two spans and one span. The key freedom is that a side having just one one-wall face needs **no same-side paired test**: its face cannot have an interface with itself. Thus its vertical weight may exceed one. We also balance the awards on the two sides asymmetrically rather than require a common two-unit bound for every face.

## 1. Charges and budgets

Throughout $a=57/100$. Use the global coordinate $x$ from the left, and local coordinates $u_0=x$, $u_1=1-x$. For a face at wall $w\in\{0,1\}$ let $B$ be its projected width from that wall. Given $0\le\lambda_{w,B}\le5$ and a nonnegative vertical coefficient $D_{w,B}(u)$ on $[0,B]$, use
$$
(\lambda_{w,B}u_w)\nu_{u_w}+D_{w,B}(u_w)|\nu_y| .
$$
The horizontal component of the outward normal changes sign at the right wall when moving to these coordinates. The horizontal flux has integral $\lambda_{w,B}v$ by divergence for area $v$. There is no omitted-wall flux or nonperiodic term. Almost every $x$ in the projection has at least two hits on that face's boundary because the face is connected and does not wind. Thus for target $K_w$ it suffices that
$$
Q_w(B)=a\lambda_{w,B}+2\int_0^B D_{w,B}(u)\,du\ge K_w.
\tag{9}
$$
The face then earns at least $K_w-5(a-v)_+$, hence at least $K_w-5\delta_i$ in the main proof. Here are the targets:
$$
\begin{array}{c|cc|c}
\text{table}&K_0&K_1&\text{total before loss}\\ \hline
11&2.005&2.005&4.01\\
21&2.35&1.33&6.03
\end{array}
$$

Write $(p,d)=(\lambda_{w,B}u_w,D_{w,B}(u_w))$ at a common physical $x$, and let $r(x)$ be nonnegative of integral at least one. The tests on every eligible pair of widths are:
$$
\begin{array}{ll}
p^2+(d+r(x))^2\le4 &\text{against a span, both walls};\\
(p+p')^2+(d+d')^2\le4 &\text{against the other wall};\\
(p-p')^2+(d+d')^2\le4 &\text{left against left, only for 21}.
\end{array} \tag{10}
$$
The sign in the second test comes from opposite local coordinates and opposite outward normals. By Cauchy–Schwarz the two incident charges sum to at most two per unit of interface. All interfaces of spans with each other, if any, instead have weight $|\nu_y|$ on both sides. The main proof accounts for their projection separately. No external ends are present on this cylinder.

## 2. Exact interpolation

Use [profiles-11.txt](profiles-11.txt) or [profiles-21.txt](profiles-21.txt). Put $m=12$, $k_0=3$, $h=1/m$, $u_i=ih$ as grid notation in this section. The first line gives $r$ at **all** the physical nodes $x=jh$, $0\le j\le m$; it need not be symmetric. A subsequent row starts with the wall index $w$ and width index $i=k_0,\ldots,m$, followed by $\lambda_i,d_{i,0},\ldots,d_{i,i}$ in that wall's local coordinates, suppressing $w$ on these symbols. Divide all entries except indices by $10^4$. Interpolate $r$ linearly, and likewise $D_i$ at $0,h,\ldots,ih$ by the $d_{i,j}$.

Here is the extension from nodes to arbitrary real widths, adapted from [1645, §4](../weighted-projection-rectangle-strips-1645/theorem.md). At local position $u_j$ use the convex hull
$$
V_j=\operatorname{conv}\{(\lambda_i u_j,d_{i,j}): i\ge\max(k_0,j)\}.
$$
At $u=u_j+zh$ allow $(1-z)V_j+zV_{j+1}$. Use the corresponding other-wall hulls at $1-u$ interpolated from $V_{m-j},V_{m-j-1}$ in that order. Convexity of the norm implies (10) for arbitrary choices in these sets from the node tests: first combine the choices independently at fixed nodes, then combine the two node tests with common weights. Use the same physical weights for $r$.

For $B\le k_0h$ truncate profile $k_0$; its area term alone suffices. For $B=(i+z)h$, $k_0\le i<m$, $0\le z\le1$, put
$$
\omega=\frac{(i+1)z}{i+z},\qquad
\lambda_B=(1-\omega)\lambda_i+\omega\lambda_{i+1},\qquad
D_B=(1-\omega)D_i+\omega D_{i+1}\quad (u\le ih).
$$
On $[ih,B]$ complete $D_B$ linearly to $(1-z)d_{i,i}+z d_{i+1,i+1}$. Membership in the allowed sets follows on the common interval by convexity. At $B$ use $B\lambda_B=(1-z)ih\lambda_i+z(i+1)h\lambda_{i+1}$. For the partial last interval, the graph of allowed vectors with position is the convex hull of its two end slices.

Finally write $M_i=Q_w(ih)-K_w$ by exact trapezoid integration. The Bernstein coefficients of $(i+z)(Q_w(B)-K_w)$, degree at most three in $z$, are the endpoints $iM_i,(i+1)M_{i+1}$ and the following two interior coefficients for $j=0,1$:
$$
\frac{(2-j)iM_i+(1+j)(i+1)M_{i+1}
+h[(2i+j)d_{i,i}-(i+1)d_{i+1,i}-(i+1+j)d_{i+1,i+1}]}3 .
$$
To obtain these, use the weighted full trapezoid integrals up to $ih$ and add $zh[D_B(ih)+D_B(B)]$ for twice the last integral, then multiply by $i+z$. Nonnegative coefficients give (9) throughout since the Bernstein basis is nonnegative.

The [checker](check.py) verifies the node inequalities, $r$ integrals, signs, width and scalar guards and every Bernstein coefficient using exact arithmetic. Run `python3 -IB check.py` and compare [replay.txt](replay.txt). The tables were found by numerical convex optimization, which plays no role in the verification.
