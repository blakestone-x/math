# Three-column rigidity certificates for rare planar distances

**Theorem.** For any integer $K\ge1$, a set of $n\ge 2^{138976}K^{1274}$ distinct planar points determines more than $K$ positive distances realized by at most $n$ unordered pairs. The minimum number of these rare distances is therefore $\Omega(n^{1/1274})$.

This is a classical refinement of [batch 1214](../effective-linear-power-1214/theorem.md), building on [Dwij Mehta's proof of divergence](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/README.md). It is not a new Lean verification or an answer for every finite size. No priority claim is made. We count only the shapes that the witness argument needs. In particular we do **not** assume that arbitrary pins from a precomputed list remember the neighbors in a new witness.

Use [batch 1211's pooled setup](../effective-pooled-power-1211/theorem.md). Assume at most $K$ rare distances, and write
$$
L=\lceil2^{16}K^{1/4}\rceil\le65537K^{1/4},\quad
\alpha=1/L,\quad J=2^{105}K.
$$
Let $\Lambda$ be the $J$ largest distinct distances, $H_d$ the 2-core at $d\in\Lambda$, and $B_i$ the first $i$ extreme-vertex peeling layers. All counts of shapes below are up to direct Euclidean isometries.

## 1. Recording three columns instead of five

Let $p,u,v$ be three distinct sites, and suppose five distinct sites $q$ with no three collinear have distances in $\Lambda$ to all three bases. A column consists of the three ordered distances of one $q$ to $p,u,v$. Designate a first column $x$ and a second $y$. We show how a list of size $O(J^9)$ can record the subconfiguration $(p,u,v,x,z)$ for some second point $z$ in the pool, with useful control over which point is recorded.

### Noncollinear bases

Take $z=y$ as prescribed. Place $p=(0,0)$ and $x=(d,0)$ where $d=|p-x|>0$. Each of $u,v$ lies on its own known circle about $x$. Use a rational parameter for each: the unit direction is
$$
\pm\frac{(1-t^2,2t)}{1+t^2}.
$$
The two signs give charts covering the circle, locally injective at every finite parameter. Thus there are four chart choices, with real parameters $t_1,t_2$.

For any further column $q$ with recorded distances $r,r_u,r_v$, the equations
$$
2u\cdot q=|u|^2+r^2-r_u^2,\quad
2v\cdot q=|v|^2+r^2-r_v^2
$$
determine $q$ by Cramer's rule near the true parameters. Clear each row by its own denominator $1+t_i^2$. The entries, including the right side, have degree at most two in that parameter: use $|u|^2=|x|^2+|u-x|^2+2x\cdot(u-x)$ and similarly for $v$. Hence the determinant $D$ and the two numerators $A_q,B_q$ have total degree at most four. Imposing the norm gives a polynomial
$$
F_q=A_q^2+B_q^2-r^2D^2
$$
of degree at most eight. At the true parameters $D\ne0$.

The polynomial $F_y$ is not identically zero. Otherwise fix $u$ at its true value and vary $v$ in a small open interval of its chart where $D\ne0$. At most two sites have the prescribed distances to $p,u$. One of them would have the prescribed distance to infinitely many such $v$ on the circle about $x$. Intersecting circles forces that site to equal $x$ and the prescribed distance to $v$ to equal $|v-x|$. Thus the entire column for $y$ equals the one for $x$. This contradicts uniqueness by the noncollinear bases at the true parameters.

The true parameters are isolated among simultaneous real zeros of the four remaining polynomials $F_q$. Indeed nearby zeros still have $D\ne0$ and yield genuine realizations with no three of the five sites collinear, an open condition. With all fifteen entries fixed, [Mehta's normalized-configuration bound](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35ClassesAux.lean#L371-L387) and [normalization](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/K35Classes.lean#L86-L107) give at most 42 direct-isometry classes. Our normalization fixing $p,x$ uniquely fixes the direct isometry, and the chosen charts are locally injective.

Choose a real irreducible factor $G$ of $F_y$ vanishing at the true parameters. There are at most eight choices.

* If the point is singular on $G=0$, it is a common zero of $G$ and a fixed nonzero partial derivative of $G$ (take the first nonzero one). The two polynomials are coprime.
* Otherwise some third column $w$ has $G\nmid F_w$: if not, a smooth real arc of $G=0$ through the point, given by the implicit function theorem, would consist of simultaneous zeros. Hence $G,F_w$ are coprime and cut out the point among finitely many possibilities.

For completeness, two coprime real polynomials of degree at most eight have at most 128 common real points. A nonzero constant case is empty. In generic rotated coordinates their leading coefficients in the second variable are nonzero constants, by avoiding the finitely many zero directions of their leading forms. Over the field of rational functions in the first variable the polynomials remain coprime by Gauss's lemma. Their Sylvester determinant is nonzero: a kernel would give a polynomial relation with multiplier degrees below the opposite degrees, impossible by coprimality. Its degree in the first variable is at most $16\cdot8=128$; a common root forces the determinant to vanish by evaluation. Thus there are finitely many common points, since each first coordinate gives finitely many roots in the second. Rotate generically again so all these points have distinct first coordinates, giving the bound.

It follows that at most
$$
4\cdot8\cdot 2\cdot128=8192
$$
shapes per three recorded columns suffice: charts, factors, the two alternatives, and the finite intersections. In the singular case take any third column as padding. We need not reconstruct the unused columns. The shape of $(p,u,v,x,y)$ follows by the charts and Cramer's rule.

### Collinear bases

Write $v-p=\lambda(u-p)$ with $\lambda\ne0,1$. Of the five points one, say $z$, has different projection along $u-p$ from $x$; otherwise they are collinear. For $\Delta_a(q)=|q-a|^2-|q-p|^2$,
$$
\lambda=\frac{\Delta_v(z)-\Delta_v(x)}{\Delta_u(z)-\Delta_u(x)},\qquad
|u-p|^2=\frac{\Delta_v(x)-\lambda\Delta_u(x)}{\lambda^2-\lambda}.
$$
Thus the two columns for $x,z$ suffice to determine $p,u,v$ up to direct isometry, and $x,z$ each have at most two choices by intersecting circles. If a prescribed $y$ with $|p-y|=d$ is required instead of $z$, recording $|u-y|$ as well gives at most two further choices for $y$.

### Consequences

* With no prescribed lengths, there are lists of at most $2^{14}J^9$ lengths each containing a base-pair length and a pool-pair length respectively for every such configuration: use $|p-u|$ and $|x-y|$ in the first case, $|p-u|$ and $|x-z|$ in the second. Indeed $8192J^9+4J^6\le 2^{14}J^9$.
* For fixed $d$ and $|p-x|=d$, shapes of $(p,u,x)$ have at most $8192J^8+4J^5$ possibilities. If $|p-y|=d$ too, shapes of $(p,x,y)$ have at most $8192J^7+8J^6$ possibilities. If **all five** distances to $p$ equal $d$, the latter bound improves to $8192J^6+8J^6$. These counts retain the actual prescribed neighbors, rather than appending them to an unrelated base length.

## 2. A small extra list for collinear rows

Take a list $\mathcal D$ of positive lengths formed by the following rules. It will have size at most $8J^6$.

1. If three distinct collinear points have distances in $\Lambda$ to $p,a$, and $\Delta_a$ is nonconstant on their row, include $|p-a|$. The six recorded lengths give at most two values. Indeed by affinity of $\Delta_a$ the ratio parameter $t$ of the middle point between the endpoints is determined. With endpoints $q_1,q_3$ and middle $q_2$, the quantity
$$
(1-t)|p-q_1|^2+t|p-q_3|^2-|p-q_2|^2=t(1-t)|q_1-q_3|^2
$$
determines the scale, and locating $p,a$ up to reflection in the row gives the assertion.
2. For collinear bases $p,u,v$ and two pool sites in $\Lambda$-contact with all three having different projections along the base line, include both $|p-u|,|p-v|$ by the two-column calculation above. This adds at most $2J^6$ values.

We will also need a **fixed-$d$** list $\mathcal D_d$ of at most $4J^6$ lengths. Take a collinear triple $x,q_2,q_3$ and sites $p,p',u$ with $|p-x|=|p'-x|=d$ and $\Delta_{p'}$ nonconstant on the row. Record the four remaining distances from the triple to $p,p'$ and the two distances from $u$ to $x,q_2$, all in $\Lambda$. The preceding interpolation locates the triple up to isometry, whether or not $x$ is the middle point: one can use the signed affine parameter for $q_2$ between $x,q_3$, with $t\notin\{0,1\}$. Locating $p,u$ up to reflection supplies at most two possible positive $|p-u|$ per recording. Include them in $\mathcal D_d$.

## 3. Narrow witnesses and the degree split

For each fixed $d\in\Lambda$, $x$ is always a chosen core neighbor of $p$ at distance $d$; $y$, when used, is a second distinct core neighbor at that distance. All witness bases and supports are sites of $A$. The certificates are existential: a vertex is included if a choice of these marks and other sites gives the stated witness. All triples labelled transverse below satisfy $|(u-p)\cdot(x-p)|\le |u-p|d/10$. Use two exceptional sets.

**High-cost set $E_d$.** Include every wide vertex (two neighbors enclose angle at least $0.1$). Also include vertices with a pinned pair as in §1: the chosen $x,y$ belong to a pool of five distinct core neighbors of $p$ at $d$, all with top-$J$ distances to two other distinct bases $u,v$ different from $p$. The five points lie on a circle, so no three are collinear.

**Ordinary set $O_d$.** Include vertices with any of these certificates:

* A pool as in §1 with all distances to $p,u,v$ in $\Lambda$ and no three pool points collinear, **containing the chosen $x,y$** for a pinned pair or **containing the chosen $x$** for a transverse triple $(p,u,x)$. Here $u,v$ may be ordered as needed. Unmarked pool points need not be core neighbors.
* A positive base length $|p-u|\in\mathcal D\cup\mathcal D_d$, with $|x-u|,|y-u|\in\Lambda$ for a pinned pair or $|x-u|\in\Lambda$ for a transverse triple $(p,u,x)$, with $u$ a site of $A$.

Each type yields the indicated witness triple $(p,x,y)$ or $(p,u,x)$. The extra lists contribute at most $12J^6\cdot4J^2$ pair shapes and $12J^6\cdot2J$ transverse shapes by the circle intersections of [batch 1209, §3](../effective-transverse-power-1209/theorem.md). Thus after dividing rotations into 630 buckets as there, §1 gives at most $2^{25}J^6$ classes for $E_d$ (including 64 wide-angle buckets) and $2^{25}J^8$ for $O_d$.

Every site $p\notin B_3$ outside $E_d$ has core degree at most eight. Indeed choose fixed supports $U_p$ of size at most nine as in [batch 1209, §4](../effective-transverse-power-1209/theorem.md), by taking at most three points of each of the first three layers whose convex hull contains $p$ separately in each layer. Each direction has at least three supports with nonpositive projection. The fan of neighbors at a nonwide site fits in angle less than $0.1$. At degree at least nine a median ray has three supports with nonpositive projection; each covers one entire half of the fan by its semicircle of nonpositive projection. Two cover the same half of at least five neighbors, all farther from those supports than from $p$. These give precisely the high-cost pinned witness.

## 4. Why the narrower witnesses still suffice

Fix $p\notin B_3$. Exclude $d$ for which $p$ belongs to $O_d$, $E_d$ or the core neighborhood of $E_d$. For remaining $d$ with $p\in H_d$, choose two core neighbors $x_d,y_d$. Use the following assignments from batch 1209:

* If two supports are each at distances at least $d$ from both neighbors, assign this shared pair.
* Otherwise at least two supports have nonpositive projection on $x_d-p$ but distance below $d$ to $y_d$, and conversely. Assign these two pairs in order. Each $x$-support has positive projection on $y_d-p$; the two unit rays differ by less than $0.1$, giving transversality with $x_d$. The same holds on the other side.

Suppose one assignment serves nine different lengths. In the shared case consider the pool of all eighteen chosen neighbors with the two shared supports. In the split case separately consider the nine $x_d$ with their two supports and the nine $y_d$ with theirs. All pool distances to the indicated bases $p,u,v$ belong to $\Lambda$.

If a pool contains no collinear triple, we may select five including the chosen $x_d,y_d$ in the shared case or the appropriate single chosen neighbor in the split case. This gives an ordinary witness. If a collinear triple has a varying difference for either support, rule 1 of §2 pins **that** support, which suffices since either is usable in its pool. If both differences are constant along the triple's row, the three bases are collinear along its normal. An off-row point now invokes rule 2 of §2. So each remaining pool lies on a row perpendicular to its support vectors.

In each such row select a middle point $x$ with four other pool points on either side, and let $d=|p-x|$. The second core neighbor $p'\ne p$ of $x$ has distances above $d$ to at least the four points on one side, by the quadratic squared-distance function along the row. If $p'-p$ is not perpendicular to the row, use $x$ and two of these four points in the fixed-$d$ list of §2. This pins a support for the **selected** $d$, giving the required ordinary certificate. Otherwise $p'$ is the reflection of $p$ across the row.

In the shared case this reflection makes $x$ wide: the angle at $x$ between $p,p'$ equals $\pi$ minus the angle at $p$ between $x$ and its equal-distance partner on the row. This contradicts the exclusion of neighbors of $E_d$. In the split case the two reflections $p_x,p_y$ satisfy
$$
|p_x-x_d|=|p_y-y_d|=d,\qquad |p_x-y_d|,|p_y-x_d|>d
$$
for all nine lengths, since the $x$-supports are normals pointing away from the $x$-row with strictly positive projection on every $y_d-p$, and conversely. Thus the reflections are distinct and the combined pool is not collinear. Now take them as **shared** supports: the $x$-row contains a triple and the $y$ points lie off it. Rule 1 or 2 of §2 pins one of these two new supports. Both are actual sites, and both have all required contacts to the selected neighbors. This gives an ordinary pinned witness, again impossible.

Consequently $p$ occurs in at most $8(36+36^2)$ remaining cores, each with degree at most eight.

## 5. Extraction and numerical transfer

By [linear extraction, §§1–2](../effective-linear-power-1214/linear.md), each witness class $S$ has a compatible subset of size at least $|S|/(2^{10}J^3)$. This only uses its chosen ordered triple up to direct isometry and rotation bucket, or the wide wedge bucket. We claim
$$
|E_d|\le n/(2^{12}LJ^2),\qquad |O_d|\le n/(2^{12}L).
$$
If either fails, the corresponding class count of §3 gives a compatible subset of size greater than $\rho n$, with $\rho^{-1}=2^{47}LJ^{11}$. As in [batch 1214](../effective-linear-power-1214/theorem.md), a wide class cannot contain two compatible sites. The other classes give separated anchored points in $B_J$ with spacing at least a quarter of the common positive anchor length. Chain selection with $n\ge4J/\rho$ gives more than $n/q$ points for $q=12J/\rho$, subchain cap five. But
$$
q\le 2^{51}LJ^{12}\le 2^{1328}K^{49/4},\qquad
2^{864}q^{104}\le2^{138976}K^{1274}.
$$
Thus [batch 1213's anchor bound](../effective-anchor104-1213/theorem.md) at $b=1$ gives the contradiction.

Only one further inherited threshold needs a change. In the three-layer pair estimate of batch 1211, [FewAuxPair, lines 243–269](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L243-L269) uses two lists, one containing a pair length among the three bases of each bad cell and one containing a pair length among its five opposite sites. These are the only required outputs of [pinned_of_k35](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxPair.lean#L71-L88). The opposite sites are on one arc, so no three are collinear. Substitute the two universal lists in §1; a single common list of whole configurations is not needed. Use [pinned blocks](https://github.com/dwijm12/erdos-132/blob/83ad87b6d1ca47cb606b9518ca75f7042833d17f/part-2/lean/RareDistances/FewAuxBad.lean#L130-L140) with $r=2^{14}J^9$ in both cases instead of $42J^{15}$. With $N=8748$, the resulting reciprocal density is
$$
2(32N^2J^2+1)(r+1)\le2^{48}J^{11}=2^{1203}K^{11},
$$
so this costs at most $2^{125976}K^{1144}$ at $b=1$. The remaining [batch 1214 size checks](../effective-linear-power-1214/theorem.md) are unchanged: $128K$, $2^{14072}K^{330}$ for the pooled chains, $2^{1880}K^{16}$ for the two circles, and $2^{245}K^2$ for the remaining three-layer inputs, as well as $8KJL$, $8K^2+3$, $2J^2+3$ and $4J/\rho$. They all fit the claimed threshold.

Finally, summing exterior degrees at a fixed $d$, the high-cost set and its neighbors cost at most $8J(1+8J)|E_d|$. The ordinary set away from these costs at most $8|O_d|$ by the degree split. Together this is at most $80\alpha n/2^{12}<\alpha n/8$. Section 4 bounds the remaining sum of exterior degrees over all $d$ by $64(36+36^2)n$. Thus the unchanged final averaging of [batch 1211, §4](../effective-pooled-power-1211/theorem.md) gives mean core edge count over the rich top lengths below $11\alpha n/8$ versus above $3\alpha n/2$, a contradiction. The asserted growth follows by taking $K=\lfloor(n/2^{138976})^{1/1274}\rfloor$ whenever positive.

**Replay.** Run **python3 verify.py** for the numerical checks. The script does not verify the polynomial, geometric or prior Lean arguments.
