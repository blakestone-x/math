# A supported circle of density .0113 suffices for two rare distances

**2727. Conditional terminal theorem.** Let $P$ be $n\ge10^7$ distinct sites in the Euclidean plane. Call the endpoints of the two largest distinct distances **supported**, and let $H$ be the maximum number of supported sites on one circle of positive radius. If
$$
                         H\ge .0113 n ,
$$
then at least two different positive distances are each realized by at most $n$ unordered pairs of $P$.

There is **no assertion here that this initial circle exists**. In particular the theorem by itself is not an unconditional cutoff for [Erdős–Pach #132](https://www.erdosproblems.com/132). All populations and multiplicities are relative to the original $n$; all terminating decimals are exact.

We use the two-class geometry and successive-comparison method of [2710][prev]. The changes include a trimmed anchor set with a unit-edge count, different integer lag scales for two groups of pin circles, a comparison allowing exchanged radii, and a diagonal energy bound from [2690][poly]. See [sources and replay](sources.md).

## 1. Sites, witnesses and a common anchor set

Assume a counterexample under the hypothesis. Let $L$ count the distinct positive distances and normalize the two largest to $D>1$ and $1$. There are at least two lengths, since a planar equidistant set has at most three sites. The diameter occurs at most $n$ times: every diametral pair is the pair of unique supporting extrema in its direction, and as an unoriented direction turns over a half-turn the extremal pair changes only at normals to hull edges. Thus there are at most as many such pairs as hull edges; a collinear set has only one. Consequently all smaller lengths, including $1$, have more than $n$ realizations. From $(L-1)(n+1)+1\le\binom n2$ we get $L\le n/2$.

Let $A$ be the diameter endpoints, $B$ the remaining sites with a unit neighbor, $U=A\cup B$. For each $X\in U$ fix a witness $P_X$ at distance $D$ for $X\in A$ and $1$ for $X\in B$. The corresponding closed disk contains the entire class of $X$ and its tangent strictly exposes $X$. Hence each class is in strictly convex position. On any subset of the sites, unit pairs number at most $3/2$ times its size: if present they realize either its largest distance or its second largest, using [Vesztergombi's bound][vesz] for the latter. Thus $|U|>2n/3$.

Choose the center $O$ of a circle attaining $H$. Every circle of a **different** center has at most $\rho n$ supported sites, where $\rho=.016$. This is immediate when $H\le\rho n$; otherwise apply the [common-center theorem, 2483][center] on $P$, since
$$
          2+(162L^2)^{1/3}\le 2+(40.5 n^2)^{1/3}<.016 n.
$$
Write $x_1\ge x_2\ge\cdots$ for the supported populations on the positive-radius shells about $O$, divided by $n$, appending zeros if needed. Thus $x_1=H/n\ge h=.0113$. Radii are distinct and ties in the ordering can be resolved arbitrarily.

### Fan facts

We give the details here; compare [2255 §2][fan] for the diameter-fan geometry.

The diameter mates of a site $T$ lie on a short arc about $T$ of width at most $\pi/3$, since the pairwise minor angles are at most $\pi/3$ (unwrap about any one and compare the extremes). Call the endpoints of this fan the extreme mates; a singleton gives just one.

* An intermediate mate $W$ has no diameter mate except $T$. Indeed diameter pairs on disjoint endpoints cross: the endpoints are strictly exposed and if the pairs were opposite sides of a convex quadrilateral its two diagonals would sum to more than $2D$ by strict triangle inequalities. For bracketing mates $V,Z$ in the order $V,W,Z$, neither $V$ nor $Z$ is a diameter mate of $W$ by strict chord comparison with $VZ$. A further diameter from $W$ would have to cross both $TV$ and $TZ$. But the cyclic order $T,V,W,Z$ on the strictly convex diameter endpoints forces its other end into two disjoint open arcs. This is impossible.
* Such a $W$ also cannot be the witness of a site in $B$: that site's closed unit disk contains both bracketing mates, hence strictly contains $W$. A unit disk meeting a $D$-circle in two distinct points of the disk cuts out a closed arc of width less than $\pi$ on the circle, with its relative interior strictly inside the disk, since $D>1$. In particular **only the two extreme mates of $T$ can witness a supported site other than $T$**.
* Among sites in $A$ assigned to the same witness $T$, all but at most four have **no unit neighbor**. Take a site with two assigned predecessors and two assigned successors in the fan. For any $Z\ne T$, at most one diameter mate of $T$ is at distance $D$ from $Z$: two intersections of their $D$-circles are separated by at least $\sqrt3D>D$. So a predecessor and a successor both lie in the closed unit disk about $Z$. The intervening site lies strictly inside and is not a unit neighbor of $Z$; nor is it a unit neighbor of $T$.
* Among sites in $B$ assigned to $T$, all but at most two have just one unit neighbor, namely $T$. They lie on a unit circle in a fan of width at most $\pi/3$, since every mutual distance is at most one. The unit disk about any other site contains the two extreme assigned sites and strictly contains the open arc between them, by the same arc argument with distinct centers and equal radii.

### Trimming

If $O$ is a site, remove from the anchor pool all sites assigned to an extreme diameter mate of $O$. If it is not a site or has no such mate, remove none in this step. Let $d_A,d_B$ be these two removal counts. They are each at most $2\rho n$, by the other-center cap for the two possible witnesses. For counting unit edges only, delete the guaranteed isolated sites and unit leaves from these two groups, retaining exceptional sites. Deleting $i$ isolated sites and $j$ leaves loses at most $j$ unit pairs. Thus
$$
 |U|>2n/3+(d_A-8)_++(d_B-4)_+/3 .
$$
Here and below $w_+=\max(w,0)$. Indeed $n<3(|U|-i-j)/2+j$ and the fan facts allow the indicated counts.

After the full removal of the two groups, delete $O$ itself from the pool if present. Denote the result by $W$. The reserve of four below permits us, after any subsequent restriction, to discard any class with fewer than three remaining anchors:
$$
 |W|-4>.645 n,\qquad |U|-|W|+4<.065 n .                         \tag{1}
$$
For the first bound use $2n/3-2d_B/3-8-4/3-5>.645n$; the second uses $4\rho n+5<.065n$. This is a deletion of anchors only: pins, witnesses, lengths and shell populations have not been changed.

## 2. Usable incidences and successive matches

For a supported noncentral pin $X$ take anchors $Y$ from a common subset of $W$, after the small-class deletions just described. Let $u=\xi n$ be its size. Write juxtaposition for distance. Discard an incidence if any of the following holds:
$$
\begin{array}{ll}
 X=Y\ \text{or}\ XY\ge 1;\\
 P_XP_Y=D &\text{and at least one of }X,Y\text{ is in }B;\\
 P_XY=D   &\text{and }X\in B;\\
 XP_Y=D   &\text{and }Y\in B.
\end{array}                                                       \tag{2}
$$

For pins on any $s$ positive shells, the number discarded is at most
$$
                           (18s+8)n                             \tag{3}
$$
**apart from incidences with pin and anchor radii $1,D$ in either order**. To see this, the first row costs at most $6n$ even in the full set. A noncentral witness is assigned to at most $4s$ pins, by circle intersections with the two witness radii. In the second row, $P_X=O$ cannot occur: $P_Y$ would have to be an extreme mate of $O$ to witness $Y\ne O$, and those assignments were removed. Otherwise for fixed $Y$, among diameter mates of $P_Y$ only its two extreme mates can witness $X\ne P_Y$. This costs at most $(8s+1)u$. The same argument with $Y$ in place of $P_Y$ gives at most $(8s+1)u$ in the third row when $P_X\ne O$. In the fourth, when $P_Y\ne O$, its $D$-circle meets the pin shells in at most $2s$ points per anchor. The remaining third and fourth row cases have respectively the radii $1,D$ and $D,1$. This proves (3).

We recall why usable anchors in each class split into at most two strictly monotone lists in cyclic order, one per side of $XP_X$ ([2710 §1][prev]). Translate $X$ to zero and write $p=P_X$. For every usable anchor $y$, $|y-p|\le|p|$ and its own witness disk contains $X,p$. Hence the anchors of a class and $X$ are all strictly exposed even with $p$ included. Their rays from $X$ lie in the open semicircle toward $p$; none lies along $p$ because $|y|<1\le |p|$ and $y$ is exposed. Ray order agrees up to cyclic shift with class order by strict convexity, also allowing only one or two usable anchors. Split at the direction of $p$.

On one side let $y,z$ have increasing angular deviation from $p$. If $|z|\ge |y|$, write $y=\alpha p+\beta z$ with positive coefficients. Then $\beta<1$ by perpendicular projection and $\alpha+\beta>1$ by exposure. With $w=P_y$, (2) gives $|w-p|\le |p|$ and $|w-p|,|w-z|\le|w-y|$. Thus $w\cdot p\ge0$, $w\cdot p>w\cdot y$ and $w\cdot z\ge w\cdot y$, contradicting the expression for $y$. This proves strict monotonicity.

### Weighted collision count

Give each pin shell $i$ a weight $w_i\ge0$ with sum one; within that shell use uniform pins among its $x_i n$ supported sites. Write $\lambda n$ for the mean number of usable anchors. Let $\mathcal E$ be the expected number of ordered equal-length comparisons between the two usable anchor lists (all classes) of two independent pins. The length masses sum to $\lambda n$, so
$$
                        \mathcal E/(2n)\ge\lambda^2              \tag{4}
$$
by Cauchy–Schwarz and $L\le n/2$. Call a comparison *ordinary* if the two unordered pairs of radial lengths about $O$, retaining repetitions, differ.

For fixed pin-shell indices $i,j$, let $\mathcal E_{ij}^{o}$ be the conditional mean ordinary count with each pin uniform on its shell. For every integer $T\ge2$,
$$
 \frac{\mathcal E_{ij}^{o}}{2n}
 \le \frac{40}n+\frac{4\xi}T+
      \frac{2\xi^2(T-1)(T-2)}{3n x_i x_j} .
 \tag{5}
$$
For every real $T>0$ one may replace $(T-1)(T-2)$ by $T^2$; optimizing gives
$$
 \frac{\mathcal E_{ij}^{o}}{2n}
 \le \frac{40}n+(72/n)^{1/3}\xi^{4/3}(x_i x_j)^{-1/3}.           \tag{6}
$$

Here are details of the counting, including the orientation factor. Pair a monotone list at the first pin with one at the second, at most 16 choices. The ordinary matches in a list pair form a strict partial matching, ordered forward on the first side, possibly reversed on the second. Join each match to its successor. Omit a transition when either pair of successive anchors is collinear with $O$.

There are at most four such omissions per list pair. Indeed a strictly convex class, excluding $O$, admits two cyclic cuts into chains each without such a pair. For $O$ interior use a line through $O$ avoiding vertices. For $O$ in an edge, separate that edge's endpoints, the only offending pair. For exterior $O$ use the near and far chains between the two extreme rays: each ray strictly between the extremes hits each chain only once; cut inside a tangent edge if present and assign any single tangent vertex once. Opposite rays cannot both hit the polygon in the exterior case. A traversal of a subsequence of a linear part of the cycle, in either direction, crosses at most two cuts.

For retained transitions count the positive cyclic gaps $j_1,j_2$ in the full respective anchor classes, in their respective traversal directions. Assign weight $(1-(j_1+j_2)/T)_+$. The last match and omissions cost at most $16\cdot5=80$ per pin pair. Lag losses cost at most $8u/T$: within each paired list the gaps telescope, the pieces on a side are disjoint in induced cyclic order, and each list participates at most four times. This allows lists crossing a chosen origin of the cycle; the gaps are not taken in a compressed matching.

For fixed gaps the two starting anchors and the second direction give at most $2u^2$ choices. For each, the two squared distances to the successive anchors as the first pin moves on its circle trace an injectively parametrized nondegenerate ellipse: the linear parts are minus twice two linearly independent anchor vectors from $O$. The same holds on the other side. Distinct ellipses meet in at most four points by restricting the second quadratic to a trigonometric parametrization of the first (degree at most two, giving a polynomial of degree at most four on multiplication by the squared circle parameter). In an identity the ellipses coincide. Then the extrema of the first squared-distance coordinate would equate the sum of squares and product of the two radii on each side, impossible for an ordinary comparison. Thus at most four pin pairs occur and a given pin pair and correspondence cannot be charged twice.

The sum of lag weights over positive integer gaps is $(T-1)(T-2)/6$ at integer $T\ge2$ by summing by $j_1+j_2$. It is at most $T^2/6$ for every $T>0$ by integration over the nonnegative quadrant, using the unit squares with these gaps as upper corners. Multiply by $8u^2$, divide by the $n^2 x_i x_j$ pin pairs, add the loss bound and divide by $2n$. This proves (5); $T^3=3n x_i x_j/\xi$ in the real version gives (6).

## 3. Growth using a prefix of pin shells

Select the first $s$ shells, $1\le s\le5$, write $v=\sum_{i\le s} x_i>0$ and $y=x_{s+1}$. Use $w_i=x_i/v$, i.e. uniform pins over the prefix. Ignore zero-population entries, so any use of $s$ as a count is an upper bound. Use as anchors the pool from (1), deleting the pin shells and also the opposite shell if exactly one of the radii $1,D$ belongs to the prefix. Then remove classes with fewer than three remaining anchors. By (1)–(3),
$$
                 \xi\ge c-v-y,\qquad
                 \lambda\ge\xi-\frac{18s+8}{nv},
                 \qquad c=.645.                                \tag{7}
$$
An opposite shell not in the prefix has population at most $yn$. Tags cannot be exchanged because pin and anchor radii are disjoint. In a nonordinary match both pin radii coincide and both anchor radii coincide. Given the first anchor there are at most $yn$ choices for the second; given also the first pin there are at most two choices for the second pin, as the second anchor is noncentral. Thus the nonordinary part of $\mathcal E/(2n)$ is at most $\xi y/v$.

Use integer lag scales $t,r,l$ in (5), respectively for shell pair $(1,1)$, for pairs involving 1 and another shell, and for all other pairs. We take $t\ge r\ge l\ge2$, with all equal if $s=1$. Write
$$
\begin{aligned}
 d(T)&=(T-1)(T-2), \qquad N=10^7,\\
 R&=\frac2{3N}\left(d(t)+2(s-1)d(r)+(s-1)^2d(l)\right),\\
 J(v)&=\frac{h^2}{t}+\frac{2h(v-h)}r+\frac{(v-h)^2}l .
\end{aligned}
$$
Indeed the weighted sum of the $1/T$ factors is at most $J(v)/v^2$: the expression with $x_1$ in place of $h$ decreases as $x_1$ increases with $v$ fixed. In the last term of (5) the factors $x_i x_j$ cancel against the weights. Using (4), (5), (7) and $\lambda^2\ge \xi^2-2\xi(18s+8)/(nv)$ gives, after multiplication by $v/\xi$ whenever $\xi>0$,
$$
 (v-R/v)\xi-y-\frac{2(18s+8)}N
                    -\frac{40v}{N\xi}-\frac{4J(v)}v\le0 .       \tag{8}
$$

### Endpoint certificate

For an asserted affine upper bound $y\le Y(v)$ in the tables put $z=c-v-Y(v)$. Every row has $z>0$ and $v^2>R$ on the entire interval. The left side of (8) is therefore bounded **below** by
$$
           (v-R/v)z-Y(v)-\frac{2(18s+8)}N
                         -\frac{40v}{Nz}-\frac{4J(v)}v .        \tag{9}
$$
On each row $z$ is affine nonincreasing with positive intercept. The expression is concave: $vz$ is concave, $z/v$ and $v/z$ are convex, and $J(v)/v$ is convex because $1/t-2/r+1/l\ge0$. Thus a positive value at both endpoints rules out the row. In both tables **all endpoint values exceed .0000055**. The entries give just rational substitutions, reproduced by [verify.py](verify.py). A single lag denotes all three equal.

For growth, in turn assume the sum of the first $s+1$ populations is at most $b$ for the $b$ in the row. Then $Y=b-v$ is valid, as are $Y=(v-h)/(s-1)$ for $s>1$ and $Y=v/s$ by ordering. We use only the bound indicated. The intervals for each step cover from the preceding lower bound on $v$ to $b$.

| $s$ | $b$ | interval for $v$ | $Y$ | lags $(t,r,l)$ |
|---:|---:|---|---|---|
|1|.0148|[.0113,.0148]|$b-v$|19|
|2|.0187|[.0148,.0150]|$v-h$|19,13,9|
|2|.0187|[.0150,.0187]|$b-v$|19,13,9|
|3|.0228|[.0187,569/30000]|$(v-h)/2$|19,13,9|
|3|.0228|[569/30000,.0228]|$b-v$|19,13,9|
|4|.30|[.0228,.0284]|$(v-h)/3$|19,15,10|
|4|.30|[.0284,.0340]|$(v-h)/3$|19,15,12|
|4|.30|[.0340,.0452]|$(v-h)/3$|19,17,15|
|4|.30|[.0452,.1426]|$v/4$|21|
|4|.30|[.1426,.24]|$v/4$|68|
|4|.30|[.24,.30]|$b-v$|68|

This proves $\sum_{i\le5}x_i>.30$; hence $v>.06s$ for $1\le s\le5$. If now $x_{s+1}<.020$, use $Y=.020$ throughout each row below. Consecutive intervals use the listed successive lags.

| $s$ | breakpoints for $v$ | lags | resulting strict lower bound on $v$ |
|---:|---|---|---:|
|1|.06,.315,.57|58,562|.57|
|2|.12,.345,.57|60,354|.57|
|3|.18,.37,.56|63,253|.56|
|4|.24,.55|195|.55|
|5|.30,.55|170|.55|

## 4. Six substantial shells are impossible

Suppose $x_6\ge.020$. Select the first six shells, now with equal weights $1/6$ **per shell**. Put $v=\sum_{i=1}^6 x_i$, $\delta=(x_1+x_2)/6$. Use the entire pool $W$, discarding small classes as before. Unlike Section 3, **the anchor and pin shells may coincide**. By (1) we have
$$
       \xi>.645,\quad v\le \xi+.065,\quad
       \delta\le(v-.080)/6\le(\xi-.015)/6 .
$$
Apply (3) to one pin shell at a time. The discard budget apart from the pair of radii $1,D$ is at most $26n$ per shell, costing at most $26/(.020N)=.00013$ in $\lambda$. The extra cost from those radii in both orders is at most $\delta$, since each direction has pin weight at most $1/6$ and their anchor fractions sum to at most $x_1+x_2$. So
$$
                       \lambda\ge\xi-.00013-\delta .
$$
The ordinary contribution to $\mathcal E/(2n)$ is at most
$$
 \frac{40}N+\left(\frac{72}{N(.020)^2}\right)^{1/3}\xi^{4/3}
                 <.000004+.263\xi^{4/3}
$$
by (6).

Write $a_j n$ for the anchors on shell $j$, so $a_j\le x_j$ and $\sum a_j=\xi$. For the nonordinary contribution there are two cases.

* For two pins on shell $i$ the anchors must lie on the same shell $j$. At any one length there are at most $2n\min(x_i,a_j)$ ordered pin-anchor incidences, by fixing either end on its circle. Multiplying this bound by the total $n^2x_i a_j$ and summing over $j$, the conditional contribution to $\mathcal E/(2n)$ is at most $\sum_j a_j\min(x_i,a_j)/x_i\le \xi$.
* For pins on shells $i\ne j$, the first anchor must be on shell $j$, the second on $i$. There are at most $n^2x_i x_j$ choices for the first incidence and at most $2n\min(x_i,x_j)$ for a matching second one. This gives at most $\min(x_i,x_j)$ conditionally after division by $2n^3 x_i x_j$. This is the exchanged-radius charge.

With the shell weights this totals at most
$$
 \frac{\xi}{6}+\frac{2}{36}\sum_{j=1}^6(j-1)x_j
        \le \frac{\xi}6+\frac{7v}{36}-\delta .
$$
For the last inequality average the increasing coefficients $0,1$ against the decreasing first two populations, then $2,3,4,5$ against the remaining four; the respective average coefficients are $1/2$ and $7/2$.

This contradicts (4). In detail, $(\xi-.00013-\delta)^2+\delta$ is decreasing in $\delta$ up to $(\xi-.015)/6$, since even there $\xi-.00013-\delta>.5$. Substitute that upper bound and $v\le\xi+.065$. The lower bound on $\lambda^2$ minus the comparison upper bound is at least
$$
  \left(5\xi/6+.00237\right)^2-.0025
            -7(\xi+.065)/36-.263\xi^{4/3}-.000004 .
$$
At $.645$ this exceeds $.004$ (use $.645^{4/3}<.558$) and its derivative is positive throughout $[.645,1]$, bounding $\xi^{1/3}$ by one. Thus $x_6<.020$.

## 5. A diagonal bound from ordered angular differences

Use angles in the additive circle group. For the finitely many noncentral sites generate the subgroup of their angles and quotient it by its torsion subgroup. The quotient is finitely generated free abelian and has a translation-invariant total order, for instance a lexicographic one. Say a difference is positive here only when its quotient is strictly positive.

On **every** positive shell each torsion coset holds fewer than $p n$ sites, $p=.006$. Otherwise take the $u\ge p n$ sites in one such coset. After subtracting one angle the residues are rational multiples of a full turn; their finite common denominator places them in a rotated regular polygon of that order (at least three since the $u$ angles are distinct and $p n>18$). Now $u^2\ge p^2 n^2\ge352n$, so [2690, any-order case][poly] gives more than $u/18>1$ rare distances in the full set. The hypothesis there includes equality. This proves the cap.

In particular any angle set $C$ on a shell has $|C-C|\ge2|C|-pn$ by taking a least quotient angle $c_0$ and using $(C-c_0)\cup(c_0-C)$: the two sets overlap only in torsion differences, with at most $pn$ from either. On the other hand $|C-C|\le2L+1\le n+1$ since every positive chord determines at most two angular differences. Thus
$$
                             x_1<.504 .                         \tag{10}
$$

Let $C,E$ be angle sets of sizes $a\ge b$ on positive shells, including the case of the same set. For a shift $t$ let $r_C(t)$ count the ordered representations of $t$ as a difference in $C$, and similarly for $E$. We claim
$$
 \sum_t r_C(t)r_E(t)\le ab^2-b^3/3+pn\, b^2 .                  \tag{11}
$$

To prove it, order the occupied quotient classes of $C$ with sizes $u_1,\ldots,u_d$ in increasing quotient order. For any $k$ distinct positive shifts, the number of ordered representations in total is at most
$$
 \sum_i u_i\min\left(k,\sum_{j>i}u_j\right)
       \le \int_0^a\min(k,x)\,dx .
$$
Indeed each subtracted element has at most one mate for each specified shift, and the mate must be higher. The displayed sum is the lower rectangle sum from the right-to-left cumulative sizes. Consequently the decreasing rearrangement $R_C(j)$ of the positive-shift multiplicities has each partial sum bounded by the corresponding partial sum of
$$
                         s_a(j)=(a-j+1/2)_+,\qquad j\ge1,
$$
since the latter sums equal the integral for integer $k$. Pad by zeros. Partial summation gives the same comparison after weighting by any nonnegative decreasing sequence of finite support.

By rearrangement, this comparison, and $s_a(j)\le a-b+s_b(j)$,
$$
 \begin{aligned}
 \sum_{t\ \mathrm{positive}} r_C(t)r_E(t)
 &\le\sum_j s_a(j) R_E(j)\\
 &\le(a-b)\sum_j R_E(j)+\sum_j s_b(j)^2
 \le(a-b)\sum_j R_E(j)+ b^3/3 .
 \end{aligned}
$$
The last square sum is $(4b^3-b)/12$. Let $\Gamma$ be the mass of $r_E$ on torsion shifts. This is the sum of squares of the torsion-class sizes in $E$, hence $\Gamma\le p n b$. Positive and negative contributions agree and $2\sum R_E=b^2-\Gamma$. The torsion contribution to the product sum is at most $a\Gamma$. Thus the whole sum is at most
$$
             (a-b)(b^2-\Gamma)+2b^3/3+a\Gamma
                   \le ab^2-b^3/3+p n b^2 .
$$
This proves (11), including unbalanced populations.

For $i\le j$ let $P_{ij}$ be the distribution of the distance between independent uniform samples of supported sites on shells $i,j$, retaining zero. Write $\langle\ ,\ \rangle_n$ for $n$ times the ordinary inner product on distance labels. If $a=x_i n,b=x_j n$, the number of ordered pairs of samples with equal angular differences is exactly the left side of (11), by rearranging the difference equality. Each distance combines at most two angular differences. Squaring and using $(u+v)^2\le2(u^2+v^2)$, we obtain
$$
          \|P_{ij}\|_n^2
                \le\frac2{x_i}\left(1-\frac{x_j}{3x_i}
                                           +\frac p{x_i}\right).
 \tag{12}
$$
The factor $n$ in the norm and the count $pn$ in (11) are both essential.

## 6. The remaining mixtures

Let $k$ be the number of shells with $x_i\ge .020$. There is at least one by $\sum_{i\le5}x_i>.30$ and at most five by Section 4. The last table of Section 3 and (10) exclude $k=1$. For $k=2$ we also have $x_2>.57-.504>.060$. The remaining lower bounds on $M=\sum_{i\le k} x_i$ and $x_k$ are recorded below.

For **different** unordered shell tags use target and pin fractions $a,b$ and $c',d'$ respectively, with the larger population as target in each. The successive-match estimate [2710 §5, first bound of (16)][prev] gives
$$
 \langle P_{ij},P_{i'j'}\rangle_n
      \le \frac{20}{ac'n}+\left(\frac{144}{abc'd'n}\right)^{1/3}
      \le .005+.0244(abc'd')^{-1/3}.                            \tag{13}
$$
For clarity this uses no size cutoff from that theorem. Split each target circle by the two turns of cosine into two monotone lists at any noncentral pin, assigning endpoints once. Apply the argument of (5) with four list pairs, gap scales $T_1,T_2$, and at most four pin pairs for fixed correspondences since the tags differ. The gap weight sum is at most $T_1T_2/6$. Ends and cuts cost at most 20 per pin pair, and lags cost at most $2an/T_1+2c'n/T_2$. For fixed gaps there are at most $2ac'n^2$ starting choices including direction. Upon normalization by $abc'd'n^3$, the bound is
$$
 \frac{20}{ac'n}+\frac2{c'T_1}+\frac2{aT_2}+\frac{4T_1T_2}{3bd'n}.
$$
Equalize its last three terms to obtain (13); the numerical version uses $a,c'\ge.020$ and $n\ge N$.

Mix the tags $i\le j\le k$ with weights $x_i/S$, where
$$
 S=\sum_{i\le j}x_i,\qquad Z=\sum_{j=1}^k j/x_j,\qquad J=\binom{k+1}2 .
$$
By (12) the diagonal part of the squared norm is at most
$$
 \frac{(8/3)S-(2/3)(k+1)M+2pJ}{S^2},
$$
since $\sum_{i\le j}x_j=(k+1)M-S$. For (13) majorize the sum over distinct tags by the full square and use Hölder:
$\sum_{i\le j}x_i^{2/3} x_j^{-1/3}\le S^{2/3}Z^{1/3}$.
Thus the norm squared is at most
$$
 \frac{8}{3S}-\frac{(2/3)(k+1)M-2pJ}{S^2}
                 +.005+.0244(Z/S)^{2/3}.                       \tag{14}
$$

Take the row bounds $M\ge M_0$, $x_k\ge\tau$ in the table. The diagonal bound decreases in $S$ for $S\ge (k+1)M/2$, a range guaranteed by ordering. Substituting the latter lower bound gives a decreasing function of $M$. With $S_0=(k+1)M_0/2$, the diagonal is therefore at most $4/(3S_0)+2pJ/S_0^2$.

For $Z/S$, reducing the excesses above $\tau$ proportionally until $M=M_0$ can only increase the ratio. On that ordered simplex the ratio is at most its maximum over the vertices: $Z$ is convex and $S$ positive affine, so an upper inequality $Z\le C S$ need only be checked at vertices. They are
$$
 x_1=\cdots=x_l=(M_0-(k-l)\tau)/l,\qquad
 x_{l+1}=\cdots=x_k=\tau,\quad 1\le l\le k ,
$$
as the differences with $x_{k+1}:=\tau$ obey $\sum_{i=1}^k i(x_i-x_{i+1})=M_0-k\tau$.

| $k$ | $M_0$ | $\tau$ | maximum $Z/S$ at these vertices |
|---:|---:|---:|---:|
|2|.57|.060|5000/153|
|3|.56|.020|163750/1053|
|4|.55|.020|276875/1274|
|5|.55|.020|220000/799|

These upper estimates in (14) give less than $1.97$ in every row, checked by isolating the positive fractional power and cubing. But any probability distribution on at most $L+1$ labels has squared norm at least $n/(L+1)>1.99$. This contradiction proves the conditional theorem. $\square$

[prev]: https://github.com/blakestone-x/math/blob/8c0737c09dc772bb05ae7b06393f0d0af3743e5c/Erdos-132-convex-lattice/successive-matches-cutoff-2710/theorem.md
[center]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[poly]: https://github.com/blakestone-x/math/blob/bc48af137f4dd53a3a5c35feadc1f82ce986c8f3/Erdos-132-convex-lattice/sparse-regular-polygon-2690/theorem.md
[vesz]: https://doi.org/10.1016/0012-365X(87)90027-6
[fan]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
