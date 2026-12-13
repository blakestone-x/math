# All cyclic frames: two rare distances for every $n\ge 10^{24}$

**Theorem.** Every set $S$ of $n\ge10^{24}$ distinct sites in the Euclidean plane determines at least two different positive lengths occurring on at most $n$ unordered pairs each.

This improves the sufficient threshold in [1992](../effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md), not the open assertion for every $n\ge5$. We use the weighted profiles and normalized-frame count of [1989](../weighted-frames-fifteen-sixteenths-1989/theorem.md), but with all cyclic triples from two separately convex classes and pins from both classes. There is no joint convexity or unique translation matching across classes. The numerical threshold is not claimed optimal. All finite decimals below are exact rationals.

## 1. The two classes and their witnesses

Suppose at most one length is rare, in the sense of the theorem. Write $L$ for the number of distinct positive lengths. Counting pairs gives $(L-1)(n+1)+1\le\binom n2$, so $L\le n/2$. Normalize the second-largest length to one, let $D>1$ be the diameter, and write $A$ for its endpoints and $B$ for the other sites having unit neighbors. There are at most $n$ diameter edges by the planar diameter bound (see [1953 §3](../general-open-cut-concyclicity-1953/theorem.md)), so the unit count exceeds $n$. Both top lengths with all their pairs are retained on $A\cup B$. By [Vesztergombi's second-largest bound](https://doi.org/10.1016/0012-365X(87)90027-6), also recorded in [Clemen–Dumitrescu–Liu §2.2](https://arxiv.org/pdf/2505.04283v5#page=5), the unit count is at most $3|A\cup B|/2$. Hence
\[
                  |A\cup B|>2n/3 .
\]

Choose one witness $P_X$ per $X\in A\cup B$, a diameter mate in $A$ for a site in $A$, a unit neighbor in $S$ for a site in $B$. The disk of center $P_X$ through $X$ contains its whole class, so its tangent strictly exposes $X$ in that class. In particular $A,B$ separately are in strictly convex position.

Let $H$ be the largest population of any circle of positive radius. First we show
\[
                          H>n/290.                              \tag{1}
\]
Assume otherwise, and put $\rho=100n^{3/4}$. There is at most one center supporting a circle containing at least $\rho$ sites. In fact two such circles with different centers give disjoint lists of $\lfloor\rho/2\rfloor$ sites each, since they intersect at most twice. By [1962 §1, (2)](../low-diameter-matching-linear-rarity-1962/theorem.md) the lists determine at least $((\lfloor\rho/2\rfloor-1)/3)^{4/3}/45>n/2$ cross lengths: use $(\lfloor\rho/2\rfloor-1)/3\ge16n^{3/4}$.

Delete all sites assigned to that center if it exists, at most $2H$ (one radius per class), then discard any class with fewer than three survivors. Let $U$ be the remaining union, $h=|U|$. Retain original witnesses, even if outside $U$. Then
\[
     h>2n/3-2n/290-4>.659n,\qquad
     f(T):=\#\{X\in U:P_X=T\}\le 2\rho\quad(T\in S).               \tag{2}
\]
The diameter graph can be oriented with outdegree at most one: each nontrivial connected component has at most as many edges as vertices by the same planar diameter bound on its vertex set, hence is a tree or unicyclic. Orient toward a root or the cyclically oriented cycle.

For each pin $X\in U$ mark as unusable each $Y\in U$ satisfying any of
\[
 X=Y,\qquad |XY|\ge1,\qquad |P_XP_Y|=D,\qquad
 |P_XY|=D,\qquad |XP_Y|=D.                                     \tag{3}
\]
Here $|XY|$ denotes distance. Over all ordered pairs the first two tests together cost at most $h+5n$ by the diameter and unit bounds. The third costs at most $2\sum_{T\to V}f(T)f(V)\le4\rho h$ by the orientation. Each of the last two costs at most
\[
 \sum_{T\to V}\big(f(T)\mathbf1_{V\in U}+\mathbf1_{T\in U} f(V)\big)
                   \le h+2\rho h.
\]
Thus at most $8\rho h+8n$ ordered pairs are unusable.

## 2. Two monotone sides per class at any pin

Fix $X$, put $P=P_X$, and consider the usable targets in **one** of the two classes. They and $X$ are all strict vertices in their union with $\{P\}$. Indeed $X$'s disk about $P$ contains them by (3); each target $Y$'s witness disk contains its own class, $X$ and $P$ by (3). This argument does not assert any exposure of $B$ in the entire set. The target order induced by the counterclockwise order in its class thus agrees cyclically with angular order at $X$: the rays to the other vertices of a strictly convex polygon at one vertex occur in the polygon order. This also holds for a sublist of the targets by deleting the other sites, and for lists of at most two targets no order issue arises. Each ray to a target lies in the open semicircle about $XP$, since $|PY|\le1\le|XP|$. No ray equals $XP$, since $|XY|<1$ and $Y$ is strictly exposed.

On either side of $XP$ the target distance from $X$ decreases strictly with increasing angular deviation. To check this, translate $X$ to zero and let $p,y,z$ be the vectors to $P$ and two targets in order of increasing deviation on the same side. If $|z|\ge|y|$, write $y=\alpha p+\beta z$ with positive coefficients. Projection perpendicular to $p$ gives $\beta<1$ by strict angle order in the acute sector; strict extremality gives $\alpha+\beta>1$. With $w=P_Y-X$, we have
\[
     |w-p|\le1\le|p|,\qquad |w-p|,|w-z|\le|w-y|.
\]
Hence $w\cdot p\ge0$, $w\cdot p>w\cdot y$ and $w\cdot z\ge w\cdot y$ by subtraction of squares, using $|p|>|y|$. Thus
$w\cdot y\ge(1-\beta)w\cdot p+\beta w\cdot z>w\cdot y$, impossible. This is the projection comparison from [1899](../exposed-targets-pinned-distance-degree-1899/theorem.md), spelled out here with different witness radii.

Use every cyclically consecutive ordered triple in each surviving class, oriented counterclockwise; there are $h$ triples in total. For each pin keep only triples with three usable sites consecutive in one of its monotone lists (the two sides per class). At most three starts per unusable site are lost, plus at most two more starts for each of the at most four linear lists due to their ends. This convention includes wrapping across the arbitrary cyclic index origin, but not from the last back to the first vertex of one linear side. By (2) the retained number of pin-triple incidences is at least
\[
            h^2-24\rho h-32n>.995h^2 .                            \tag{4}
\]

## 3. Full profile energy

For each triple take the ordered three squared distances from a pin to its anchors, replacing the entries by increasing ranks among the $L$ lengths. Retained profiles are strictly increasing or strictly decreasing. For each pin their total span (largest minus smallest rank) is at most $8L$: in each monotone list each neighboring rank gap is used at most twice. Let $T=16L/(.995h)$ and give a retained profile of span $s$ weight $(1-s/T)_+$. The total weight is at least $.995h^2/2$. Over distinct possible profiles the sum of squared weights is at most
\[
              2L\sum_{s\ge2}(s-1)(1-s/T)_+^2
                    \le 2L\int_0^T x(1-x/T)^2\,dx=LT^2/6.
\]
The factor two accounts for orientation. For a nonzero summand compare to the integral over $[s-1,s]$.

Profiles at any one triple are injective in the pin even without monotonicity, by noncollinearity of its anchors. Hence Cauchy–Schwarz on multiplicities shows that the sum of intersection sizes over ordered pairs of triples, including the diagonal, is at least
\[
                     b h^3,\qquad b=\frac{3(.995)^4h^3}{512L^3}.
                                                                    \tag{5}
\]
For a noncongruent pair of ordered triples all shared profiles give distinct source pins on a nonzero polynomial of degree at most two, by subtracting the squared-distance equations as in [1989 §2](../weighted-frames-fifteen-sixteenths-1989/theorem.md). For scalar quadratic matrix the locus is a circle, line, point or empty, so the count is at most $\max(H,4)$. Otherwise the count is at most $72L^{3/4}$. Indeed in each of the two separately convex pin classes one can take at least a quarter of the pins on the locus on a single chain: select a quadrant of their strictly exposing normals, whose chords all have slopes strictly between $-1$ and $1$ after rotating the quadrant to face up. The increasing horizontal order is strictly concave, and all forward chords have positive pairwise dot product, proving the chain comparisons. Apply the quadratic bound (5) of 1989 to that chain, at most $9L^{3/4}$ sites. Thus every noncongruent contribution is at most
\[
                     \max\{H,72L^{3/4}\}\le n/290 .
\]
Consequently the **congruent** energy is at least $(b-n/(290h))h^3$. From now on we allow all $h$ pins for every triple when bounding this energy above.

## 4. Mixed normalized frames

We adapt [1989 §§3–4](../weighted-frames-fifteen-sixteenths-1989/theorem.md) with two changes: translation exceptions and a split by the **output** class.

Partition the triples by ordered congruence and choose a template in each congruence class. Let $g_i$ be the unique direct isometry carrying triple $i$ to its template; it is direct because all triples have the same orientation. Within a class these maps are distinct, since their inverse images of the first template anchor are the distinct starting sites. For $z\in U$ and each triple $k$ set
\[
 N_{zk}=\#\{i:\ i\text{ in the class of }k,\ g_i z\in g_k U\}.
\]
Their sum bounds the retained congruent energy from above since matching profiles give the same point after applying the template maps. Thus, using $b>n/(290h)$ as checked below,
\[
              \sum_{z,k}N_{zk}^2\ge (b-n/(290h))^2 h^4.           \tag{6}
\]

A nonzero translation matches at most two sites of a strictly convex set back into that set, by [1989 §2](../weighted-frames-fifteen-sixteenths-1989/theorem.md). Consequently for each congruence class at most two $g_i$ have any given angle: within either anchor class, equal angles for two starts would translate all three sites of one triple to another. Thus in the second moment the ordered pairs $i,j$ of equal angle, including the diagonal, cost at most $2h^3$. No bound on translations from one anchor class to the other is assumed.

Fix a congruence class of size $t$ and a pair $i,j$ of unequal angles in it. Then $g_i g_j^{-1}$ is a nonidentity rotation, with center $w$. For each $k$ of that class the number of $z$ counted for both indices in $N_{zk}$ is at most the number of sites of $U$ taken back into $U$ by
\[
                       g_k^{-1} g_i g_j^{-1} g_k .
\]
Indeed the input is $g_k^{-1}g_j z$, injective in $z$. The rotations have common angle and centers $g_k^{-1}w$. Let $f_w$ be the largest multiplicity of any such center as $k$ varies. Split the input domains according to whether the **image** is in $A$ or $B$. For one fixed output class, domains for different centers intersect in at most two points: their images on common inputs differ by one fixed nonzero translation within this strictly convex class. If $W$ is the sum of domain sizes for that class over $k$, Cauchy–Schwarz on $U$ gives $W^2/h\le f_w W+2t^2$, so both classes together cost at most
\[
                        2h f_w+2\sqrt{2h}\,t.                    \tag{7}
\]

For completeness let $E_w$ count the ordered pairs of unequal angles producing $w$. With $C_{w,y}=\{k:g_k^{-1}w=y\}$ and $r_{w,y}=|C_{w,y}|$, one has $E_w=\sum_y r_{w,y}(r_{w,y}-1)$, since a nonidentity translation has no fixed point. The bound $f_w\le H$ holds: the inverse images of any template anchor different from $w$ are distinct within a fiber, since fixed offsets in cyclic triples have distinct sites even across the two disjoint classes. They lie on a positive-radius circle about $y$.

Two fibers for distinct pairs $(w,y)$ intersect in at most one index, as two direct isometries agreeing on two distinct points coincide. For the fibers of size above $10\sqrt t$, let $J_w$ be their total size at $w$ and $J=\sum_w J_w$. There are at most $J/(10\sqrt t)$ such fibers, so Cauchy–Schwarz on the $t$ indices gives $J^2/t\le J+J^2/(100t)$ and $J\le100t/99$. For centers with $f_w\le10\sqrt t$ use $\sum E_w\le t^2$. For the others use $E_w\le10t^{3/2}+H J_w$ and $\sum_{w:f_w>10\sqrt t}f_w\le J$. This gives
\[
              \sum_w f_w E_w\le21 t^{5/2}+(100/99)tH^2.
\]
Summing (7) using this bound and $\sum t=h$, adding the equal-angle terms and comparing to (6), yields
\[
 b\le\frac{n}{290h}
      +\sqrt{\frac{200H^2}{99h^2}+\frac{50}{\sqrt h}} .           \tag{8}
\]
In fact the error under the radical before rounding is at most $2/h+(42+2\sqrt2)/\sqrt h$. But (2), $L\le n/2$ and (5) give $b>.0131$, while the right side of (8) under $H\le n/290$ is below $.0127$. This proves (1).

## 5. Excluding that circle

Translate its center to zero and let $m$ be the largest positive-radius shell population about this center. If $m\ge.945n$, a closed semicircle supplies a list of $u\ge.945n/2$ sites with no three collinear and outer chord strictly largest in each increasing triple. As $17u\ge16L+31$, [1957 Theorem A](../sharp-chain-angular-rigidity-1957/theorem.md) gives two rare distances. Thus
\[
                         n/290<m<.945n.
\]

We give the numerical transfer using the unequal shell grid of [1992 §§1–3](../effective-unequal-target-grid-two-rare-cutoff-1992/theorem.md). Its $10^{36}$ condition is **not** invoked. Let $r$ be the second largest shell population, which exists since at most one site can be the center. Use as targets just the largest shell if $r\le .65m$, and the two largest otherwise, of total size $M$. Every chosen shell has size $m_i\ge .65m$. Compare all ordered distances from targets to noncentral pins, including zero. By Cauchy–Schwarz the equal-distance count is at least $M^2(n-1)^2/(L+1)>1.99 n M^2$.

A match means equality of the two unordered pairs of radii with repetition. Normalize counts by $nM^2$, and put $x=m/n$. With one target shell the matched count is at most $2(x+(r/m)(1-x))$. With two it is at most $2/1.65+x$: fixing the first target and two pins on a common shell gives at most two choices for the second target on the same target shell as the first. This costs at most $2M\sum_j m_j^2$ before normalization, with the sum over all positive shells. For different target radii the pin radii must be reversed and the additional cost is at most $4mr^2$, as in 1992 §1.

For each ordered target-shell pair $i,j$ use $t=\lceil c n^{2/3}\rceil$ blocks per shell. The unnormalized unmatched count is at most
\[
            16.01\,t n^2+3.4\,m_i m_j n^{3/2} t^{-3/4}
                  \le a\,n m^2 + b_*\,n m_i m_j,\qquad
 a=\frac{16.01(c+.01)}{x^2 n^{1/3}},\quad b_*=3.4 c^{-3/4}.
\]
Indeed the geometry and Hölder estimates of 1992 §2 bound each pin pair's visited cells by $4t+8$ and each cell's count by $4N_\ell+2^{1/4}V_\ell N_\ell^{3/4}$ in that notation. Their displayed pre-substitution bound thus applies whenever $4t+8\le4.001t$ and $t/m_i\le.001$, since $V_\ell\le1.001^2m_i m_j/t^2$. Here $c=16$ or $256$, $n^{1/3}\ge10^8$, and $t/m_i\le\max(16.01\cdot290,256.01\cdot15)/(.65\cdot10^8)<.001$ throughout.

The following upper bounds are rounded up where necessary. The last two columns bound matched comparisons alone after normalization.

| Range of $x$ | $c$ | $a$ at most | $b_*$ at most | One shell | Two shells |
|---|---:|---:|---:|---:|---:|
| $(1/290,.01]$ | 16 | .216 | .425 | 1.307 | 1.223 |
| $(.01,1/15]$ | 16 | .026 | .425 | 1.347 | 1.279 |
| $(1/15,.945)$ | 256 | .010 | .054 | 1.897 | 1.819 |

For one shell use $2(.65+.35x)$ except when $x>.8$, where $r\le n-m$ gives $2(x+(1-x)^2/x)$, increasing for $x\ge .8$. For two shells in the last row, $x\le1/1.65$ since $M\ge1.65m$. In each row add $a+b_*$ to the one-shell column, or $4a/1.65^2+b_*$ to the two-shell column (four ordered pairs, and $\sum_{i,j}m_i m_j=M^2$). Every result is below $1.99$, a contradiction.

This completes the proof. Run **python3 -IB verify.py** for the scalar checks and finite diagnostics; compare **replay.txt**. The diagnostics do not replace the proof. $\square$
