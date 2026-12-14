# Equal edge lengths: one exceptional fiber per center

Use the [notation of the theorem](theorem.md). We show
$$
           E_{=}/M^2\le 3H+8M^{3/4}\sqrt k+2kR .                \tag{4}
$$
The normalized-frame method is from [1997, §2](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/two-anchors-eleven-twelfths-1997/theorem.md). We need to allow parallel edges, pins on either side, and repeated translations between different strictly convex pin classes.

## 1. Direct matches

Group the anchor edges by their positive length. In a class of size $t$ choose an ordered template segment and take the unique direct isometry $h_i$ mapping edge $i$ to it in order. For a fixed profile in this class, split occurrences according to the pin's side of its directed edge, assigning collinear pins to one fixed side. Within either part a match forces $h_i x=h_j y$: the two template distances and the chosen side determine the image. By $(a+b)^2\le2(a^2+b^2)$ it suffices to bound $E_{=}$ by twice the number $E_*$ of ordered direct matches, **allowing all pins**, with no eligibility restrictions.

For a pin $x$ and an edge $l$ let $N_{xl}$ count edges $i$ in the class of $l$ such that $h_i x\in h_l X$. Thus $E_*=\sum N_{xl}$ by injectivity. We have
$$
                       E_*^2\le M^2\sum_{x,l} N_{xl}^2.          \tag{5}
$$
Expand the sum on the right in pairs $i,j$. The diagonal costs at most $M^3$. For distinct parallel edges, there are at most $kt$ ordered pairs per class because each chain has at most one edge of that slope. Each costs at most $Mt$ choices of $x,l$. This totals at most $kM^3$ using $\sum t\le M$.

For $i,j$ nonparallel, $h_i h_j^{-1}$ is a nontrivial rotation with some center $w$ in the template plane. For every $l$ in that class set
$$
 T_l=h_l^{-1}h_i h_j^{-1}h_l,\qquad
 Z_l=\{z\in X:T_l z\in X\}.
$$
The cost of this $i,j$ is at most $W=\sum_l |Z_l|$: a counted $x$ gives $z=h_l^{-1}h_j x\in Z_l$ injectively for fixed $l$. All $T_l$ have the same nonzero rotation angle modulo $2\pi$ and centers $h_l^{-1}w$.

## 2. Splitting off one large fiber

For such $w$ write
$$
 F_{w,y}=\{l:h_l^{-1}w=y\},\quad r_{w,y}=|F_{w,y}|,\qquad
 B_w=\sum_y r_{w,y}(r_{w,y}-1).
$$
We count only nonempty fibers. $B_w$ counts exactly the ordered pairs of distinct class indices giving template-plane rotations centered at $w$. Indeed, a relative direct isometry fixing $w$ cannot be a nonidentity translation, and the $h_i$ are distinct since the edge starts are distinct. In particular $\sum_w B_w\le t^2$.

Let $f_w$ be the largest fiber size, and $g_w$ the largest size among fibers of size at most $R$ (zero for an empty list). Fix a template endpoint different from $w$. As $l$ ranges over one fiber, its preimages are distinct starts or distinct ends of edges, on a positive-radius circle about $y$. Therefore $f_w\le H$. Moreover [2483, (3) and its consequence](https://github.com/blakestone-x/math/blob/f17812d58a8cba53e9fe08ea1256c15f4e4de18b/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md) give a common center for all circles of more than $R=2+(162D^2)^{1/3}$ sites. For fixed $w$ there is consequently at most **one** fiber of size greater than $R$.

Charge all its terms in $W$ trivially by $M f_w$. For the remaining indices, split $Z_l$ according to the pin class containing the **output** $T_l z$. For any fixed class, say $X_a$, put $Z_{l,a}=\{z\in Z_l:T_l z\in X_a\}$ and $W_a=\sum_l |Z_{l,a}|$, summing only the remaining indices. Cauchy–Schwarz over input pins gives
$$
 \frac{W_a^2}{M}\le\sum_{l,l'} |Z_{l,a}\cap Z_{l',a}|
                        \le g_w W_a+2t^2 .                     \tag{6}
$$
For equal centers the motions are identical and the multiplicity is at most $g_w$. For different centers the outputs differ by a fixed nonzero vector because the rotation angle is the same and nonzero. At most two ordered pairs of sites in the strictly convex $X_a$ have that vector. Indeed three such segments would lie on distinct parallel lines by noncollinearity. Each would be the full hull section on its line by extremality of the endpoints. Interpolating the outer two sections gives a segment of equal length within the middle section; hence equality of segments, contradicting extremality of the middle endpoints. The input is determined by the first output.

Consequently
$$
                  W\le M f_w+k M g_w+\sqrt{2M}\,kt .            \tag{7}
$$
In particular the term with the unrestricted $f_w$ has **no** multiplier $k$.

## 3. Fiber accounting

For $a_w=f_w$ or $a_w=g_w$, putting $A=H$ or $A=R$ respectively, we claim
$$
                \sum_w a_w B_w\le (14/3)t^{5/2}+(4/3)tHA.     \tag{8}
$$
Here eligibility as a large fiber for this calculation means size $>2\sqrt t$, independent of the split at $R$ above; use all the fibers. Any two different fibers intersect in at most one index. For equal $w$ they are disjoint; for different $w$ two common indices would give direct isometries coinciding on two points, hence identical.

Let $L_w$ sum the sizes over fibers at $w$ larger than $2\sqrt t$, and $L_*=\sum_w L_w$. There are at most $L_* /(2\sqrt t)$ such fibers. By Cauchy–Schwarz on their incidence counts over the $t$ indices and the intersection bound,
$$
 L_*^2/t\le L_*+L_*^2/(4t),\qquad L_*\le4t/3.
$$
Centers with $a_w\le2\sqrt t$ cost at most $2t^{5/2}$ in (8). For the others, $B_w\le2t^{3/2}+H L_w$, by splitting sizes at $2\sqrt t$ and using $r_{w,y}\le H$. At these centers $\sum a_w\le L_*$; also $a_w\le A$. This proves (8).

From (7)–(8), adding diagonal and parallel costs and using $\sum t^p\le M^p$ for $p\ge1$,
$$
 \begin{aligned}
 \sum N_{xl}^2
 &\le (1+k)M^3+\tfrac{14}3(1+k)M^{7/2}
   +\tfrac43 M^2(H^2+kHR)+\sqrt2\,kM^{7/2}\\
 &\le 13 k M^{7/2}+\tfrac43 M^2(H^2+kHR).
 \end{aligned}
$$
By (5) and $E_{=}\le2E_*$, divide by $M^2$, use $\sqrt{H^2+kHR}\le H+kR/2$, and obtain (4).
