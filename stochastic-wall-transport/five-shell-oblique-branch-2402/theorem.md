# An interacting oblique pair cannot start an eight-coordinate five-shell frame

On $\mathbb T^3=\mathbb R^3/(2\pi\mathbb Z)^3$ put $e_s(x)=\exp(i s\cdot x)$ and $S_m=\{s\in\mathbb Z^3:|s|^2=m\}$. A field on shell $m$ has Fourier support in $S_m$. Its span is the fixed real span of its values, equivalently of the real and imaginary parts of its Fourier coefficients. Two fields **interact** if their spans are not perpendicular. This is compatible with their pointwise inner product being identically zero.

**Theorem.** Suppose $P,D,A,Q,B$ are real pointwise orthonormal fields in $\mathbb R^8$ on shells $32,33,441,2466,2467$, respectively. If the support of $P$ consists of exactly two antipodal pairs $\pm p,\pm r$ with $|p\cdot r|=16$, then $P$ and $B$ do not interact.

This is a conditional obstruction. It neither asserts that such a frame exists nor on its own excludes every frame in eight coordinates. We use the [no-singleton corollary](https://github.com/blakestone-x/math/blob/55a1b6bd39ed6684c9461d405091c130b3ed811a/stochastic-wall-transport/five-shell-no-singleton-2392/theorem.md) for exactly these five shells and this ambient dimension: every column of every such frame has at least two antipodal pairs. All other inputs are proved here, including the finite checks described in §6.

## 1. The projections onto the first four-space

Complexify real spaces with the **bilinear** dot product. For a real field $F$, its Fourier coefficients satisfy $F_{-s}=\bar F_s$. For a unit field, every coefficient is isotropic: at twice a shell point the doubled pair is unique by strict convexity. At any nonzero sum with just one unordered pair of distinct points in the support the two coefficients have zero product, by the norm identity. Likewise, a unique mixed sum forces the corresponding mixed product to vanish for pointwise perpendicular fields. For a unit field with exactly two pairs, each pair thus spans a circular real plane and the planes are mutually perpendicular. Indeed the individual real and imaginary parts are perpendicular and have equal length by isotropy, and all signed cross sums are unique within the support.

Suppose there is interaction as in the theorem. Reverse one representative if needed, so $p\cdot r=16$. Signed coordinate permutations put the pair in the form
$$
 p=(4,0,4),\quad r=(0,4,4),\quad
 u=(p+r)/2=(2,2,4),\quad v=(p-r)/2=(2,-2,0).
$$
In fact $S_{32}$ consists of the signed permutations of $(4,4,0)$, and the two vectors share just one nonzero coordinate with equal sign. Write $V$ for the span of $P$ and $N=V^\perp$. Both have dimension four. In complex coordinates on the two real planes of $V$, using the real part of the Hermitian product as the real inner product, we may write
$$
 P=(a e_p,b e_r),\qquad a,b>0,\quad a^2+b^2=1,\qquad
 G=(b e_v,-a e_{-v}).
$$

For $m=33,441,2466,2467$ write $F$ for the field on shell $m$ and $(F_1,F_2)$ for the two complex coordinate functions of its projection onto $V$. Let
$$
 T_m(d)=\{c\in\mathbb Z^3:c\cdot d=0,\ |c|^2=m-|d|^2\}.
$$
Then the projection is of the form
$$
 (F_1,F_2)=G X_m+(i e_p g_m,i e_r h_m),                         \tag{1}
$$
where $X_m$ is a complex scalar on $T_m(v)$, and $g_m,h_m$ are real scalars on $T_m(p),T_m(r)$, respectively. Here are the entire sets, listing just one member per antipodal pair, with independent choices where marked; $T_m(r)$ is obtained from $T_m(p)$ by swapping the first two axes.

| $m$ | $T_m(p)$ up to sign | $T_m(v)$ up to sign |
|---:|---|---|
| 33 | $(0,1,0)$ | $(0,0,5)$ |
| 441 | $(12,\pm11,-12)$ | $(6,6,\pm19)$ |
| 2466 | $(33,\pm16,-33)$ | empty |
| 2467 | empty | $(35,35,\pm3)$ |

Indeed $2P\cdot F=0$ reads
$$
 a e_{-p}F_1+b e_{-r}F_2+a e_p\overline{F_1}+b e_r\overline{F_2}=0.
$$
In order the four possible supports are $S_m-p,S_m-r,S_m+p,S_m+r$. The first two intersect on $T_m(v)-u$, the last two on $T_m(v)+u$, and opposite shifts intersect on $T_m(p),T_m(r)$ as appropriate. There are no other intersections and no triples. Thus unique entries vanish. In the first intersection the coefficients at $c+v,c-v$ of $F_1,F_2$ are $b(X_m)_c,-a(X_m)_c$ for some scalar; the last intersection gives the conjugate equation. On the opposite shifts, the entries at $p+c,p-c$ of $F_1$ are negative conjugates, giving $i e_p g_m$, and likewise for the other coordinate. This proves (1). Moreover the six sets
$$
 T_m(p)\pm p,\quad T_m(r)\pm r,\quad T_m(v)\pm v
$$
are pairwise disjoint for each $m$ (including both signs separately). Thus no other part of (1) contributes to the real vector coefficients on any one of the six sets.

For precision, in the complexification of $V$ use polarizations $E_i=(f_{2i-1}-i f_{2i})/\sqrt2$ for the real orthonormal coordinate vectors $f_1,\ldots,f_4$. Thus $E_i\cdot\bar E_j=\delta_{ij}$ and $E_i\cdot E_j=0$. A complex coordinate function $L$ on plane $i$ contributes $(L_s E_i+\overline{L_{-s}}\bar E_i)/\sqrt2$ to the real field's complex Fourier coefficient at $s$. Call an occupied pair $\pm c$ of $g_m$ a **$p$-diameter**, and likewise for $h_m$ and $r$. Take $c$ from the table. For a $p$-diameter the coefficients at
$$
                         q=c+p,\qquad t=c-p
$$
have respective $V$ projections $\rho E_1,\sigma\bar E_1$, with $\rho=i(g_m)_c/\sqrt2$, $\sigma=-i(g_m)_c/\sqrt2$, both nonzero. Their negatives supply the conjugates. The $r$ version uses plane two.

**Both diameter directions occur** among $D,A,Q$. Otherwise, by exchanging the coordinates and axes if necessary, suppose every $h_m=0$. Pointwise $P,G$ are a complex orthonormal basis of $V$. Apply the same complex unitary to every field, sending $P,G$ to $(e_p,0),(0,e_v)$, respectively, and acting as identity on $N$. Because $(e_p,0)=aP+b e_uG$ before applying the map, the new projection of $F$ is
$$
              (i a e_p g_m,\ e_v X_m+i b e_p g_m).
$$
Every term is still on shell $m$ by the transverse sets above. The new $P$ is a singleton on shell 32. The map is real orthogonal pointwise, so this contradicts the pinned corollary. Neither kind of diameter is available on $B$.

## 2. A four-space from the highest shell

By interaction, $X=X_{2467}\ne0$. Choose $w=(35,35,\eta)$, $\eta=3$ or $-3$, so that at least one of $X_w,X_{-w}$ is nonzero. Write
$$
 x=w+v,\quad y=w-v,\quad U=\{\pm x,\pm y\}.
$$
By (1) the $V$ projections are
$$
 B_{x,V}=(bX_w E_1-a\overline{X_{-w}}\bar E_2)/\sqrt2,\qquad
 B_{y,V}=(-aX_w E_2+b\overline{X_{-w}}\bar E_1)/\sqrt2 .         \tag{2}
$$
They are nonzero and independent, including when just one of the two scalar coefficients is present. Since $2w$ has only the unordered decomposition $x+y$ on $S_{2467}$, $B_x,B_y$ span a totally isotropic complex two-plane. Its intersection with its conjugate is zero by positivity of $z\cdot\bar z$ for $z\ne0$. Hence
$$
                     W=\operatorname{span}_{\mathbb C}\{B_l:l\in U\}
$$
has complex dimension four and is invariant under conjugation. From now on $V,N$ and perpendiculars in coefficient arguments denote their complexifications when appropriate.

For use below, here is the mixed-sum table. For a $p$-diameter representative $c$ of §1 use $q,t$ as there. Among all $(s,l)\in\{q,t\}\times U$, the following are the **only** pairs for which $s+l$ repeats in the full $S_m+S_{2467}$. Each has exactly one alternative. Simultaneous negation gives the opposite representative. The $r$-table is obtained by swapping the first two spatial coordinates, interchanging $x,y$.

| $m$ | Condition | Repeating $(s,l)$ |
|---:|---|---|
| 33 | all | none |
| 441 | $\eta=-3,\ c_2=-11$ | $(t,y)$ |
| 441 | $\eta=-3,\ c_2=11$ | $(t,-x)$ |
| 2466 | both signs of $\eta$ | $(q,-x)$ |
| 2466 | also when $\eta=3$ | $(t,-x)$ |

In particular $(t,x)$ and $(q,y)$ are always unique. Write $Y_y=B_{y,N}$. It is isotropic by (2) and isotropy of $B_y$, and **nonzero**. If $X_{-w}\ne0$, take any occupied $p$-diameter. The projection of its coefficient at $q$ pairs nontrivially with $B_{y,V}$, yet the full product is zero. If $X_w\ne0$, take any occupied $r$-diameter and use its $t=c-r$ against $y$ (the swapped $(t,x)$ entry). Its projection also pairs nontrivially. Thus in either case $Y_y$ cannot vanish. The same reasoning with the two directions exchanged shows $Y_x=B_{x,N}\ne0$.

## 3. The shell-2466 exceptions do not carry products

Suppose a $p$-diameter of $Q$ occurs, with $c=(33,c_2,-33)$. Use its $q,t$ and nonzero $\rho,\sigma$ from §1. Write $Z_q=Q_{q,N}, Z_t=Q_{t,N}$. Since $2c$ has only the unordered decomposition $q+t$ on $S_{2466}$,
$$
                        0=Q_q\cdot Q_t=\rho\sigma+Z_q\cdot Z_t.       \tag{3}
$$

The alternative $(f,h)$ to $(q,-x)$ is $((-37,c_2,-29),(37,-33,-\eta))$. For $(t,-x)$ when $\eta=3$, it is $((-41,c_2,-23),(33,-33,-17))$. In each case $f$ is outside the possible $V$ projection of $Q$ in §1. Both $f+y,f-y$ are unique mixed sums, and $f+q,f+t$ are unique unordered sums on $S_{2466}$. Thus $Q_f$ lies in $N$ and annihilates $Y_y,\bar Y_y,Z_q,Z_t$.

Put $d=Y_y\cdot\bar Y_y>0$, $L=\operatorname{span}_{\mathbb C}(Y_y,\bar Y_y)$. This is a nondegenerate plane in $N$. If $Q_f\ne0$, it is isotropic in the nondegenerate two-space $N\cap L^\perp$, so its perpendicular **within that two-space** is its own line. Hence the components of $Z_q,Z_t$ in this two-space have zero product. Write $B_{y,V}=\lambda\bar E_1+\mu E_2$. The four mixed sums for $q,t$ against $\pm y$ are unique. Consequently
$$
 Y_y\cdot Z_q=-\lambda\rho,\qquad
 \bar Y_y\cdot Z_t=-\bar\lambda\sigma,\qquad
 \bar Y_y\cdot Z_q=Y_y\cdot Z_t=0.
$$
Pairing their $L$ components therefore gives $Z_q\cdot Z_t=|\lambda|^2\rho\sigma/d$. This violates (3), even if $\lambda=0$. Thus $Q_f=0$ for every listed exception. The mixed identity now makes the original products zero as well. Both $Q_q,Q_t$ annihilate all of $W$. The coordinate-swapped proof holds for any occupied $r$-diameter of $Q$.

## 4. Restricting the shell-33 support

For every occupied diameter in $D,A,Q$ at least one of the two coefficients at $q,t$ belongs to $W^\perp$. This follows from the mixed table for $D,A$ and §3 for $Q$. Since $W^\perp$ is invariant under conjugation, the projection of $W^\perp$ to $V$ contains $E_1,\bar E_1,E_2,\bar E_2$ by occurrence of both diameter directions. It is an isomorphism: both spaces have complex dimension four. In particular a vector in $W^\perp$ with zero $V$ projection vanishes. Also two vectors in $W^\perp$ with respective projections $\rho E_i,\sigma\bar E_i$, $\rho\sigma\ne0$, must have **nonzero** product: the second is $\sigma/\bar\rho$ times the conjugate of the first by injectivity.

Let $k=(0,0,5)$ and $K=\{\pm k\pm v\}$ with independent signs. For either $w$, among all $z\in S_{33},l\in U$ just eight pairs have a repeated sum on the full $S_{33}+S_{2467}$, and the set of their $z$ is exactly $K$. Thus every $D_z$ outside $K$ lies in $W^\perp$; it is zero unless it is a diameter coefficient by (1).

A $p$-diameter of $D$ would have $c=(0,1,0)$. The two unordered decompositions of $2c$ on $S_{33}$ are $q+t$ and $(c+p')+(c-p')$ with $p'=(4,0,-4)$. The two latter points are outside $K$ and have zero $V$ projection by (1), hence their coefficients vanish. But $D_q,D_t$ belong to $W^\perp$, and the isomorphism just proved forces their product to be nonzero, contradicting the norm identity at $2c$. Swapping the axes gives the same contradiction for an $r$-diameter. Therefore $D$ is supported on $K$ alone.

## 5. A second projection isomorphism

By the no-singleton corollary both pairs in $K$ are present. By §1 their coefficients span a conjugation-invariant four-space $J$. Both required diameter directions now occur among $A,Q$. For either shell $m=441,2466$, each of the signed diameter endpoints $z=c\pm p$ or $c\pm r$ has **only unique sums** $z+l$ on $S_m+K$ for every $l\in K$, using the appropriate transverse center for that direction. Thus every occupied diameter endpoint of $A,Q$ has its coefficient in $J^\perp$.

Again the projection of $J^\perp$ onto $V$ contains the four polarizations, hence is an isomorphism. Choose any occupied diameter in $A$ or $Q$. Its two coefficients at $q,t$ have nonzero product by the same conjugation argument as in §4. But on either shell the only unordered decomposition of $2c$ is $q+t$. The norm identity gives a contradiction, proving the theorem. $\square$

## 6. Exact replay

Run `python3 -IB verify.py` in this folder; compare [replay.txt](replay.txt). The [checker](verify.py) uses only integers. It generates each sphere by looping over the first two coordinates between the signed integer square-root bounds and taking both exact square roots of the remaining nonnegative square, including zero. It verifies all 48 ordered positive-dot oblique orientations, the six pair intersections and four triple intersections in §1, and the disjointness of the shifted lists. For a same-shell sum $n$ it tries every first point $z$ and checks $n-z$ in that sphere, sorting each pair to remove order only. For $z+l$ in $S_m+T$ it tests every $l'\in T$ other than $l$ for $z+l-l'\in S_m$. It uses $T=S_{2467}$ in §§2–4, not merely $U$, and $T=K$ in §5 only after the restriction in §4. Both center signs and both axes are traversed; simultaneous negation and the axis swap normalize the table entries. This includes every exceptional alternative in §3 and 64 signed final mixed tests on each of shells 441 and 2466. The finite replay does not replace the projection or orthogonality arguments.
