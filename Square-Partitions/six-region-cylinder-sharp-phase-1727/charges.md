# Profile certificates for six cylinder regions

This note supplies the six tables in [the proof, §3](theorem.md). Tables 11, 21, 32 and star reproduce the data from [1722](../five-region-cylinder-strip-bounds-1722/charges.md). The two new tables concern a full group of five, and a balanced six-cell division missing a cross-contact. Here the smaller repair saving requires a **loss coefficient of 3.2**, via the width floor and a second area test.

## 1. Scope of the pair tests

Each type-0 face meets only the chosen left wall; types 1 and 2 meet only the right. Use $u=x$ on the left and $u=1-x$ on the right. At width $B$ and local coordinate $u\in[0,B]$ charge a boundary element
$$
p\nu_u+d|\nu_y|,\qquad p=\lambda_B u,\qquad d=D_B(u).
$$
Here $\nu$ is the outward unit normal, including the change of sign of the horizontal component in the right-wall coordinate. Each type uses separate functions. We require $0\le\lambda_B\le4.5$, $D_B\ge0$ and, for both $v=a=.574$ and $v=b=.479$ at every $.19\le B\le1$,
$$
Q(B,v)=v\lambda_B+2\int_0^B D_B(u)\,du+3.2(a-v)\ge K .
$$
At fixed width the expression is affine in $v$, so the bound holds on $[b,a]$. For larger areas use the $v=a$ test and nonnegativity of $\lambda_B$, without the $3.2(a-v)$ term. Horizontal divergence gives $\lambda_B v$ for an actual face of area $v$; there is no omitted-wall flux and the horizontal fields are periodic. Each occupied generic $x$-fiber has at least two boundary hits as the face does not wind. Projection of a connected face covers its width. Thus the integrated award is at least $K-3.2(a-v)_+$, hence at least $K-3.2\delta_i$.

At a common physical coordinate $x$, for the indicated eligible pairs at any widths we check
$$
\begin{aligned}
p^2+(d+r(x))^2&\le4 &&\text{against a span},\\
(p+p')^2+(d+d')^2&\le4 &&\text{opposite walls},\\
(p-p')^2+(d+d')^2&\le4 &&\text{same wall}.
\end{aligned}
$$
The signs follow from opposite outward normals in the same or reflected coordinates. By Cauchy–Schwarz the charges sum to at most two per unit length. On a span bordering a full group the weight is $r(x)|\nu_y|$ with $\int_0^1 r\ge1$; there is no such edge in tables 32 and triple, which use a zero $r$ row. Every $r$ is nonnegative. The [main proof](theorem.md) verifies the aggregate span projection separately.

Here is the complete ledger. A doubled type in the pair list indicates two distinct faces of that type, not self-contact.

| Table | Type counts | Targets by type | Opposite pairs | Same pairs |
|---|---|---|---|---|
| [11](profiles-11.txt) | $(1,1)$ | $(2.005,2.005)$ | 01 | none |
| [21](profiles-21.txt) | $(2,1),(3,1),(4,1)$ | $(2.35,1.33)$ | 01 | 00 |
| [32](profiles-32.txt) | $(4,2)$ | $(2.39,1.43)$ | 01 | 00, 11 |
| [star](profiles-star.txt) | $(2,1,1)$ | $(2.35,1.33,2.30)$ | 01 | 00, 12 |
| [mix](profiles-mix.txt) | $(3,2)$ | $(2.25,1.64)$ | 01 | 00, 11 |
| [triple](profiles-triple.txt) | $(3,2,1)$ | $(2.37,1.44,2.55)$ | 01 | 00, 11, 12 |

In the star and triple cases type 2 is a selected single right face with **no** contact with a left face; type 1 covers all other right faces. All eligible pair tests are independent of the number of times the corresponding labels meet.

## 2. Continuum extension

Set $m=14$ for mix, $m=12$ otherwise, $k_0=3$, $h=1/m$. Each first row gives $r$ on all physical nodes $jh$. Divide each value by $10^4$ and interpolate linearly. Each later row starts with its type and the local width index $i=k_0,\dots,m$. The remaining entries divided by $10^4$ give $\lambda_i$ and $d_{i,0},\dots,d_{i,i}$, defining the piecewise linear $D_i$ at $0,h,\dots,ih$.

Here are details to make [check.py](check.py) independently reproducible. At local position $jh$ for each type allow the convex hull of $(\lambda_i jh,d_{i,j})$ for $i\ge\max(k_0,j)$. At $(j+t)h$ allow sums with weights $1-t,t$ from the two successive hulls. The opposite coordinate uses local nodes $m-j,m-j-1$ with those same weights. Convexity of each norm allows arbitrary independent hull choices at nodes (combine all pairs with product weights), then interpolation with the common weights, including the same physical interpolation for $r$. This proves every pair test throughout the allowed sets.

For $.19\le B\le k_0h$ truncate the $k_0$ profile. As $B\ge 2h$ and $D$ is nonnegative, the checker uses just $v\lambda_{3}+h(d_{3,0}+2d_{3,1}+d_{3,2})+3.2(a-v)$ as a lower bound for $Q$. For $B=(i+z)h$ with $k_0\le i<m$, $0\le z\le1$, put
$$
\omega=\frac{(i+1)z}{i+z},\quad
\lambda_B=(1-\omega)\lambda_i+\omega\lambda_{i+1},\quad
D_B=(1-\omega)D_i+\omega D_{i+1}\quad(u\le ih).
$$
Complete $D_B$ linearly up to $(1-z)d_{i,i}+z d_{i+1,i+1}$ at $B$. These vectors belong to the allowed sets on the common interval by convexity. At the endpoint use $B\lambda_B=(1-z)ih\lambda_i+z(i+1)h\lambda_{i+1}$. In the partial interval use convexity of the graph in position and vector between consecutive node slices.

Use exact trapezoid integration for $M_i=Q(ih,v)-K$ at each of the two test areas. For twice the integral on the last partial interval add $zh[D_B(ih)+D_B(B)]$ to the weighted common part. On multiplying by $i+z$, the coefficients of $(i+z)(Q(B,v)-K)$ in the cubic Bernstein basis are the endpoints $iM_i,(i+1)M_{i+1}$ and the two interior values for $j=0,1$,
$$
\frac{(2-j)iM_i+(1+j)(i+1)M_{i+1}
+h[(2i+j)d_{i,i}-(i+1)d_{i+1,i}-(i+1+j)d_{i+1,i+1}]}3 .
$$
These formulas follow by expanding the preceding trapezoid expression. The checker verifies all coefficients are nonnegative, proving the bound at every real width. This uses the interpolation method of [1645](../weighted-projection-rectangle-strips-1645/theorem.md); the scope here is the specific ledger above. The numerical search used to find coefficients is not needed for verification.
