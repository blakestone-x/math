# Two million sites: a conditional terminal via adjacent profiles and radial mixtures

**2759. Theorem.** Let $P$ consist of $n\ge N=2{,}000{,}000$ distinct points of the Euclidean plane. Let $A$ be the endpoints of diameters, $U$ the endpoints of pairs at either of the two largest distinct distances, $B=U\setminus A$, and $H$ the largest population of $U$ on a positive-radius circle. Normalize the second distance to one, writing the diameter as $D>1$. Define the **retained fraction** $c$ as follows:

1. In each full fan of $d\ge5$ diameter mates of a site, in angular order on their short arc, mark mates in positions $3,\ldots,d-2$ (one-based).
2. Mark each site of $B$ with exactly one unit neighbor.
3. Divide the number of **unmarked** sites of $U$ by $n$.

If $H/n$ is at least the entry of the applicable row, there are two distinct positive distances in $P$ each occurring on at most $n$ unordered pairs.

| $c$ | required $H/n$ |
|---|---:|
| $[.65,1]$ | .0085 |
| $[.64,.65)$ | .010 |
| $[.62,.64)$ | .011 |
| $[.61,.62)$ | .013 |
| $[.60,.61)$ | .016 |
| $[.58,.60)$ | .0175 |
| $[.56,.58)$ | .021 |
| $[.53,.56)$ | .024 |
| $[0,.53)$ | .028 |

All terminating decimals are exact. $H$ uses **all** supported sites $U$, before marking; all multiplicities and ranks are in the original set. This is a terminal implication, not a claim that its starting circle exists or an unrestricted solution to [Erdős–Pach #132](https://www.erdosproblems.com/132). We use no seed result. See [sources and replay](sources.md).

**Method.** We strengthen the weighted shell tests of [2737][old] in three ways. A refund for the diameter fan at the chosen center covers an opposite-radius loss. A second test on *adjacent* mixed profiles uses the direction of a two-site block, with a separate estimate for coincident line images. Finally a perspective inequality keeps the populations of both ends of each radial tag in the terminal mixture.

## 1. Consequences of failure

Suppose the conclusion fails. Every diameter pair gives unique opposite supporting extrema in its direction. During a half-turn these unordered extrema change at most once per hull-edge normal modulo a half-turn, so there are at most $n$ diameter pairs (one in the collinear case). Thus every other distance occurs at least $n+1$ times. The number $L$ of distinct positive lengths satisfies
$$
             (L-1)(n+1)+1\le\binom n2,\qquad L\le n/2.
$$
In any subset the unit pairs number at most $3/2$ times its size, by the diameter bound and [Vesztergombi's second-distance bound][vesz]: if present they are at the largest or second-largest distance there.

Use the fan facts from [2737 §1][old]. Diameter mates of $T$ lie on a short arc of width at most $\pi/3$. Call its end mates, or the sole mate, extreme. A witness for a site of $A$ is a diameter mate, for a site of $B$ a unit neighbor. Only extreme diameter mates of $T$ can witness a site other than $T$. The marked diameter mates have **no** unit neighbor: for a putative unit neighbor $Z\ne T$, at most one mate of $T$ can be at distance $D$ from $Z$ (two intersections would be too far apart). Hence the unit disk at $Z$ covers a predecessor and successor, strictly containing the open intervening arc. Likewise among all $B$ sites at distance one from any one $T$, at most two can have another unit neighbor, by applying the short-arc argument on the unit circle there.

In particular, if the fractions of marked $A,B$ sites are $i,j$ and $g=|U|/n$, then
$$
                1<3c/2+j,\qquad g>1-c/2+i
$$
by deleting those sites when counting unit pairs. For later use, deleting **any** $a$ isolated sites and $b$ sites of unit degree one in $U$ gives $|U|>2n/3+a+b/3$ by the same argument.

Let $O$ be the center of an attaining circle for $H$. List the fractions of $U$ on distinct positive radii about $O$, in units of $n$:
$$
                    x_1=H/n\ge x_2\ge\cdots .
$$
Break ties arbitrarily and pad by zeros. Any circle of a different center contains at most $\rho n$ sites of $U$, with $\rho=.0273$. Indeed if $H>\rho n$, apply the common-center assertion of [2483][center] on $P$, since $2+(162L^2)^{1/3}\le2+(40.5n^2)^{1/3}<\rho n$. Otherwise the claim is immediate.

## 2. Pools and losses

For each supported pin $X$ choose a fixed witness $P_X$. The **standard** anchor pool starts with $U$, the **mixed** pool with the unmarked sites. In both, remove $O$ if present. Choose one witness per anchor, except that mixed $B$ anchors use the two end witnesses among all their unit neighbors as in [2737 §2][old]. We may remove any remaining class of fewer than three sites; allowing up to four losses total covers initial and final small-class removals. The mixed pool has at most four $A$ sites in each full diameter fan and at most two $B$ sites per unit witness. No unit-degree condition on a retained $A$ site is needed.

With $s$ selected pin shells, discard incidences at an anchor $Y$ if for **any** of its chosen witnesses $w$ one of the following holds:
$$
\begin{array}{ll}
 X=Y\ \text{or}\ XY\ge1,\\
 P_X w=D &\text{and }(X\in B\text{ or }Y\in B),\\
 P_X Y=D &\text{and }X\in B,\\
 Xw=D    &\text{and }Y\in B .
\end{array}                                                       \tag{1}
$$
Here juxtaposition denotes distance. Other incidences are called usable. Write $u=\xi n$ for the common pool size **after** all anchor restrictions, before (1).

### Mixed

The first row costs at most $6n$ globally, by the diameter and unit counts. The other rows cost at most $21$ per pin: in the second row, apart from $Y=P_X$, the witness is one of at most two extreme mates of $P_X$, each accounting for at most $4+2$ anchors. The third row costs at most four by the diameter-fan cap. In the fourth, apart from $Y=X$ already charged, only extreme mates of $X$ can serve, with at most two $B$ sites each. This includes $O$ as a possible witness.

For the prefix of the first $s$ shells write $v=\sum_{i\le s}x_i$, $y=x_{s+1}$. Excluding these shells from the anchors gives
$$
 \xi\ge C-v,\qquad C=c_0-.00001                                      \tag{2}
$$
for any applicable lower endpoint $c_0>0$ from the table, since at most five other sites were lost.

### Standard, and a refund

If $O$ is a site, remove all anchors assigned to the extreme diameter mates of $O$. Write $a,b$ for the removed fractions in $A,B$ respectively under this rule, $d$ for the fraction of all diameter mates of $O$, and $f$ for the fraction of $B$ sites assigned to $O$. Take all four quantities zero for $O\notin P$. The different-center bound gives $b\le2\rho$, since these $B$ sites lie on at most two unit circles centered away from $O$. The group $an$ has at most eight sites not guaranteed isolated, $dn$ at most four. They overlap in at most two sites, by intersection of equal diameter circles at $O$ and at either extreme mate. The two disjoint $B$ groups of sizes $bn,fn$ have at most four and two sites respectively not guaranteed to be unit leaves. Thus the deletion inequality of §1, also allowing the center and small classes, gives before prefix exclusions
$$
  \xi\ \ge\ 2/3-2b/3+d+f/3-30/n
                \ \ge\ C+d+f/3,\qquad C=.630 .                    \tag{3}
$$

By the count in [2737 §2][old], (1) in this standard pool discards at most $(18s+8)n$ incidences **apart from** the opposite radii $1,D$ when $O$ is a site. More specifically the possible extra losses are the third row with $P_X=O$ and the fourth row with $w=O$. Indeed every noncentral witness is assigned to at most $4s$ pins by circle intersections. Rows two and three then cost at most $8s+1$ pins per anchor each when $P_X\ne O$, by extremality at $w$ or $Y$. Row two with $P_X=O$ was removed by the extreme-mate rule; row four with $w\ne O$ costs at most $2s$ pins per anchor. Add $6n$ for the first row.

For prefix tests exclude the first $s$ shells from the anchors. If $O$ is a site and exactly one of the two radii $1,D$ is selected, also exclude the opposite shell. This still gives
$$
                              \xi\ge C-v .                           \tag{4}
$$
If the extra radius is $D$ its population fraction is $d$. If the extra radius is one, then the selected $D$ shell has fraction $d$ at least as large by prefix order. Thus the extra exclusion is entirely refunded by (3), including at ties. With these restrictions there are no exceptional incidences beyond the stated count.

## 3. Orders and a lag test

We recall the precise order input of [2737 §§2–3][old], applied after all pool restrictions. Each class separately is in strictly convex position, since its witness disks cover its class and strictly expose the corresponding sites by tangency. The usable anchors of either class form two strictly monotone distance lists, in forward or reverse class order.

In the mixed pool we also have **two** lists for the classes together. Here is the structure needed below.

* At a $B$ anchor $Y$ take the closed arc $I_Y$ spanned by the two end unit normals $Y-T_1,Y-T_2$ within an open semicircle. These arcs are disjoint since all their directions strictly expose the respective sites in $B$. An $A$ site $Z$ outside **both** end unit disks must have $ZT_1=ZT_2=D$. Such pairs $Y,Z$ are a matching, called twins. In coordinates $T_{1,2}=(\mp a,0)$, $Y=(0,\sqrt{1-a^2})$ the twin is $Z=(0,\sqrt{D^2-a^2})$; the other intersection is too far from $Y$. The end witnesses are the extremes of the diameter fan at $Z$ and determine $Y$ uniquely. For every pin usable at $Y$, (1) places it within the two end disks, so $XZ>XY$ strictly.
* The fixed counterclockwise block cycle uses one diameter normal at each untwinned $A$, the sum of its two indicated diameter normals at each twinned $A$, and inserts $Y$ at a direction in $I_Y$, tied with $Z$ if twinned. The following detail matters: **among nonpartners** the order of a $B$ site relative to an $A$ site agrees with using any end normal whose disk covers that $A$ site. Indeed for an $A$ normal inside $I_Y$, positive horizontal coordinate of the site in the above coordinates requires the right witness for protection, negative the left. These two groups occur in that order by strict exposure, with $Y$ inserted between them. Zero coordinate inside the arc requires a twin. Outside $I_Y$ there is no change. Thus replacing any such $B$ directions by ends protecting all selected $A$ sites preserves the restricted cyclic order when there are no selected partners.
* For each pin the two angular halves cut by the line in direction $P_X-X$ give strictly monotone lists in this block cycle. Each usable site has its chosen direction strictly on its corresponding side. A twin block has one common direction, including when only one member is usable. Read each half in **increasing** length order, so any intact twin is read $Y$ then $Z$, independently of the side. For lag accounting only, the two slots of a twin are replaced by their midpoint.

These geometric statements in [2737 §2][old] use that mixed $B$ sites have at least two witnesses, that all diameter normals expose in the full set, and the tests (1). Their proofs impose no extra unit degree on $A$ and do not use the starting circle size or any deletion of extreme-mate groups. In particular a witness need not be a retained site. We do **not** claim that the combined cycle is a convex polygon.

Fix $h\le x_1$ positive and $w\ge1$. Weight each pin on shell $i\le s$ by the multiplier $a_i$, with
$$
 a_1=1+(w-1)h/x_1,\quad a_i=1\ (i>1),\quad
 m=\sum a_ix_i=v+(w-1)h,\quad
 \sum a_i^2x_i\le q=v+(w^2-1)h.
$$
In averages sample pins with probabilities $a_i/(mn)$ per site. Zero shells do not contribute. Let $\lambda n$ be the mean number of usable anchors, $\mathcal E$ the expected number of equal-length matches between the usable lists of two independent pins. Cauchy–Schwarz on the $L$ length masses yields
$$
          \lambda^2\le\mathcal E/(2n),\qquad
          \lambda\ge\xi-E/(nm),\qquad
 E=\begin{cases}
   6w+21m&\text{mixed},\\
   w(18s+8)&\text{standard}
 \end{cases}                                                        \tag{5}
$$
in the prefix tests.

Call a match ordinary if the two unordered pairs of pin and anchor radii about $O$ differ, retaining repeated radii. For fixed positive pin shells $i,j$ write $\mathcal E^o_{ij}$ for the conditional mean ordinary count. For every integer $T\ge2$ we use [2737 §3, (5)][old]:
$$
 \frac{\mathcal E^o_{ij}}{2n}
   \le \frac{40}n+\frac{2\eta\xi}{T}
      +\frac{4\xi^2}{nx_ix_j}
              \begin{cases}D_T&i=j,\\ Q_T&i\ne j.\end{cases}
$$
Here $d_T=(T-1)(T-2)/6$ and
$$
\begin{array}{c|ccc}
 &\eta&D_T&Q_T\\\hline
 \text{standard}&2&d_T&d_T\\
 \text{mixed}&1&d_T+(T-1)/T&(T-1)(4T-5)/12+(T-1)/(4T).
\end{array}
$$
This input charges successive ordinary matches. In the mixed unequal-shell estimate it uses the **separate** lists on the second side, not two combined orders. It is independent of the incidence-loss estimate. In prefix tests the nonordinary charge in $\mathcal E/(2n)$ is at most $\xi y q/m^2$: pin shells must agree and anchor shells agree by disjointness of the two sets of radii. Given one incidence there are at most $yn$ second anchors of the required radius and then at most two second pins.

Choose integer lags $t,u_0,r,l\ge2$ respectively for $(1,1)$, exactly one index 1, equal other indices, unequal other indices. Define
$$
 R=\frac4N\left(w^2D_t+2w(s-1)Q_{u_0}
                    +(s-1)(D_r+(s-2)Q_l)\right).
$$
For $s=1$ use $w=1$, $J=v^2/t$. For $s>1$ there are two options:

1. If $w=1,\ t=r,\ u_0=l,\ r\ge l$, use $J=v^2(1/r+(s-1)/l)/s$.
2. Otherwise require $t\ge u_0,\ r\ge l$ and $K=(1/r+(s-2)/l)/(s-1)\ge1/u_0$. Use
$$
 J=(wh)^2/t+2wh(v-h)/u_0+(v-h)^2K .
$$

Then the weighted ordinary charge is at most $40/N+(2\eta\xi J+\xi^2 R)/m^2$. Indeed the last term cancels $x_ix_j$ using the weights, with $a_1\le w$. For $J$, since $1/r-1/l\le0$, replace the sum of squares over all shells in option 1 or the last $s-1$ in option 2 by its equal-population lower bound. In option 2 moving mass from the other shells into the first cannot increase the resulting form since $1/t\le1/u_0\le K$, so use first mass $wh$.

Put $z=C-v$. On an interval where $z>0$, $m^2>R$ and $y\le Y(v)$ we obtain the necessary **lag test**
$$
   \left((m^2-R)z-2mE/N-qY(v)-2\eta J\right)z-40m^2/N\le0.       \tag{6}
$$
This follows from (5) using $\lambda^2\ge\xi^2-2\xi E/(nm)$ and the increase of $(m^2-R)\xi-40m^2/(N\xi)$, with $\xi\ge z$.

## 4. Adjacent mixed profiles

For this section only, use the mixed pool with prefix exclusions. The following estimate addresses the small starting fractions. Take at least three blocks, automatic in the uses below since $z>.3$ there and every block has at most two sites. Let $t_*$ count the twin blocks and $\theta=t_*/u\le1/2$.

### Which seams can be collinear?

Between adjacent blocks, each reading direction allows one potential seam: from the last site of the earlier block to the first of the next, with the inner twin always read first. Mark a boundary if **either** seam joins two sites collinear with $O$. At most $102$ boundaries are marked.

In fact choose one offending seam for each marked boundary. Greedily retain boundaries sharing no block, losing a factor at most three since each choice removes itself and at most two neighbors. For each $B$ endpoint choose an end witness protecting its partner across that seam: the two endpoints are in different blocks. Within-class protection is automatic. The end witness may miss other selected $A$ sites only at distance $D$ from the witness, so misses at most four by the fan cap. Make a conflict between two retained boundaries whenever a chosen $B$ witness of one misses any $A$ endpoint of the other. Each boundary generates at most eight outgoing conflicts, so every induced graph has average degree at most $16$. Iterated selection of a vertex of degree at most $16$ followed by removal of its closed neighborhood yields an independent family of size at least $1/17$ of this matching.

All surviving endpoints are strictly exposed in their own union by the $A$ normals and the chosen $B$ end normals. They have no two sites in the same block. Their cyclic order is preserved by these choices, by §3, hence is their convex order. Each chosen seam consists of adjacent blocks, so it now joins **consecutive vertices** of this restricted convex polygon. There are at most two sides whose supporting lines pass through $O$ (none for interior $O$, at most two at the boundary or by the two supporting rays externally). If fewer than three vertices survived the bound is immediate. This proves $3\cdot17\cdot2=102$. No assertion about skipped chords in a nonconvex order is needed.

### Lower bound from rank gaps

For a pin, form the full two half-lists by block directions, making cuts between blocks; directions exactly on a cut are unusable and may be assigned consistently to an adjacent half. Take the ascending reading on each half, with intact blocks as in §3. Keep edges between consecutive slots within the half, only if both are usable and the edge is not on a marked boundary. Do not join across missing entries. The two cuts and the marked boundaries cost at most $104$ edges per pin, and an unusable incidence costs at most two. Every kept edge gives an increasing profile $(p_1,p_2)$ of original positive-distance ranks. Their gaps sum to at most $2L\le n$ at each pin, by monotonicity on the two usable lists. No tie within either list is allowed by the order input.

Let $\mathcal P$ be the sum over profiles of the square of their weighted occurrence count, using multipliers $a_i$, **not** probabilities. For integer $T\ge2$ put
$$
  B_T=(T-1)T(2T-1)/6,\qquad
  K(\xi)=T(\xi m-(12w+250m)/N)-m .
$$
The weighted edge count is at least $n^2\xi m-2n(6w+21m)-104nm$. Hence the weighted sum with tent $(T-(p_2-p_1))_+$ is at least $n^2 K(\xi)$. The sum of squared tent weights of possible profiles is at most $LB_T$. Thus for $K(\xi)>0$,
$$
             \frac{\mathcal P}{2\xi n^3}\ge
                           \frac{K(\xi)^2}{\xi B_T}.               \tag{7}
$$

### Upper bound: discrete intersections

With a fixed pin radius $R_i$ and fixed ordered anchors at vectors $a,b$ from $O$, the two squared distances are a translate of a linear image of the pin circle. Independent vectors give an injectively parametrized ellipse. Collinearity gives a segment with at most two preimages per point, since the anchors are noncentral. Apart from coincident ellipses or coincident supporting lines of two segments, at most four pin pairs realize an equal profile for a prescribed correspondence: two distinct ellipses meet in at most four points by restriction of a quadratic to a circle; the other cases follow by line intersection including preimages.

Let $b_*$ be the number of boundaries touching a twin, at most $\min(2t_*,u-t_*)$. There are at most $d_*=t_*+2b_*$ fixed directed edges (internal and both possible directed seams at these boundaries), and $k_*=u-t_*-b_*$ undirected singleton-singleton edges. Between two fixed directed edges there is a single correspondence, otherwise at most two. Thus for a pair of pin shells the discrete-intersection count is at most
$$
 4(d_*^2+4d_* k_*+2k_*^2)
    =8\left((u+b_*)^2-\tfrac12(t_*+2b_*)^2\right)
    \le8u^2 F(\theta),
$$
where
$$
 F(\theta)=
 \begin{cases}
   1+4\theta-17\theta^2/2&0\le\theta\le1/3,\\
   (2-\theta)^2/2&1/3\le\theta\le1/2.
 \end{cases}
$$
Indeed the bracket increases up to $b_*=u-t_*$. A correspondence for an undirected edge is counted by the identification of endpoints; given pins, strict rank order determines its actual reading. After weighting, the contribution to $\mathcal P/(2\xi n^3)$ is at most $4\xi F(\theta)(w+s-1)^2/N$.

### Upper bound: coincidences

Coincident ellipses force equality of the unordered pairs of first-coordinate radii (pin, first anchor), since coordinate extrema determine the sum of squares and product. Hence by the prefix exclusion the pin shells agree and the first anchor radii agree. Per first occurrence there are at most $yn$ possible second starts, at most two outgoing possibilities at each start, and then at most one second pin per outgoing edge. The outgoing bound holds also at twins: the inner member starts only an internal edge, the outer starts at most one seam per direction.

All segment images now come from collinear **internal twins**. For the ordered twin vectors $a,\alpha a$, $\alpha\notin\{0,1\}$, its line in squared coordinates has slope $\alpha$ and intercept
$$
                  (1-\alpha)(R_i^2-\alpha|a|^2).
$$
For equal pin shells a coincident line likewise forces equal first anchor radii. There are at most $yn$ second starts, the end is fixed by $\alpha$, and the line permits at most two pin preimages. Thus in either equal-shell coincidence case the conditional count per first occurrence is at most $2yn$; these cases are disjoint according to the first image. Their combined normalized charge is at most $qy$ since shell $i$ gives at most $n x_i u$ first occurrences before weighting.

For different pin shells $i,j$ coincident lines can occur. Group collinear twins by $(\alpha,|a|)$. For each group at pin radius $R_i$ at most one target group at $R_j$ can correspond, and the matching of groups is injective in both directions:
$$
        R_i^2-R_j^2=\alpha(|a|^2-|a'|^2).
$$
Let $b n,d n$ be the two group sizes. They are bounded by $yn$ each. First-coordinate equalities have **distinct unordered radius tags** since $i\ne j$ and pins and anchors occupy disjoint radii. We use the following unrounded estimate, also needed in §7. For two distinct unordered radius tags, sample uniformly and independently on subsets of those circles with fractions $a,b$ and $a',d$ of $n$ respectively. Let $P_1,P_2$ be the two resulting distance distributions. Then
$$
   n\sum_\ell P_1(\ell)P_2(\ell)
         \le \frac{20}{aa'n}
                    +\left(\frac{144}{aba'dn}\right)^{1/3}.       \tag{8}
$$
This is the distinct-tag estimate proved in [2737 §7][old] before rounding. To recall the count: target circles of fractions $a,a'$ each give two monotone lists about a pin by the cosine formula. Charge successive matches on each list pair with real lags $T_1,T_2$ on the two target sides, dropping collinear transitions at the two cuts of each circle. There are at most $20$ omissions and ends per pin pair; the two total gap losses are at most $2an/T_1+2a'n/T_2$. At each pair of positive integer shorter gaps there are at most $2aa'n^2$ correspondences and four pin pairs per correspondence, as in the discrete-intersection count. Summing the tent by its integral gives $T_1T_2/6$. After normalization the three terms beyond $20/(aa'n)$ are $2/(a'T_1),2/(aT_2),4T_1T_2/(3bdn)$; equalize them. Only nonempty groups are used. For a target set of one or two sites the estimate also follows immediately from a bound of $2/\max(a,a')$ by fixing the pin on the larger target side and using at most two partners per length; this is absorbed by the first term.

Apply (8) with the pin-shell subsets as targets $a=x_i,a'=x_j$ and group starts as the other two subsets. A start determines its unique end. Thus first-coordinate equality alone bounds the number of profile matches divided by $n^3$ by
$$
            20bd/n+(144/n)^{1/3}(x_ix_jbd)^{2/3}.
$$
Sum over matched groups using $\sum b,\sum d\le\theta\xi$,
$\sum bd\le y\theta\xi$ and
$\sum (bd)^{2/3}\le y^{1/3}\sum\sqrt{bd}\le y^{1/3}\theta\xi$.

### A polynomial profile test

Combining these estimates gives an upper bound for the left side of (7):
$$
  \frac{4\xi F(\theta)(w+s-1)^2}{N}+qy+
   \theta\left\{
        \tfrac12(144y/N)^{1/3}\sum_{i\ne j} a_i a_j(x_i x_j)^{2/3}
                +\frac{10y(s-1)(2w+s-2)}N
          \right\}.                                               \tag{9}
$$
Take $s\ge2$. The off-diagonal sum is at most
$$
      (s-1)\left(2w(XB)^{2/3}+(s-2)(B^2)^{2/3}\right)
$$
with either of these choices:

* $w=1,\ X=B=v/s$, by concavity of $x^{2/3}$ and suppression of the diagonal using Cauchy–Schwarz.
* $v\le sh,\ X=h,\ B=(v-h)/(s-1)$. To see this, hold $x_1=x$ fixed. Equalize the other populations to $b=(v-x)/(s-1)$ by the same argument. Apart from a factor $s-1$ the bound is
$$
  2\big(x^{2/3}+(w-1)h x^{-1/3}\big)b^{2/3}+(s-2)b^{4/3}.
$$
Its unweighted part is nonincreasing in $x$ for $x\ge b$, since the total of the $2/3$ powers is nonincreasing and the sum of their squares nondecreasing. The extra term is nonincreasing as well. Thus take $x=h\ge v/s$, including zero remaining mass by continuity.

For $Y=Y(v)\ge y$ and any positive $l_1,l_2$, put
$$
 \begin{aligned}
 U_j(P)&=(2l_j P+144Y/(N l_j^2))/3,\\
 G&=(s-1)(2wU_1(XB)+(s-2)U_2(B^2))/2
                            +10Y(s-1)(2w+s-2)/N .
 \end{aligned}
$$
Weighted AM–GM bounds the braces of (9) by $G$. If $z=C-v>0$ and $K(z)>0$, the necessary **profile test** is
$$
   K(z)^2-zB_T qY
      -4z^2 B_T(w+s-1)^2 F(\theta)/N-zB_T G\theta\le0.            \tag{10}
$$
Indeed divide (7) and (9) by $\xi$ before replacing $\xi$ by $z$: $K(\xi)/\xi$ is positive and increasing, while the divided upper bound is nonincreasing. We will exclude **all** $\theta$ in each use; the matching fraction need not be the same between tests.

## 5. Exact prefix certificates

The following chains use units of $10^{-5}$ for populations, but not for $c_0$. Use $h$ equal to the first entry rescaled. For the mixed rows take $C=c_0-.00001$; the standard row has $C=.630$.

| pool | $c_0$ | prefix chain |
|---|---:|---|
| mixed | .65 | 850, 1061, 1290, 1550, 1840, 2210, 3000, 5000, * |
| mixed | .64 | 1000, 1275, 1540, 1860, 2330, 3090, 4200, 6000, * |
| mixed | .62 | 1100, 1405, 1705, 1990, 2280, 2600, 3070, 3700, 5500, * |
| mixed | .61 | 1300, 1690, 2090, 2470, 2850, 3220, 3900, 4900, * |
| mixed | .60 | 1600, 2120, 2690, 3310, 4010, 4750, * |
| mixed | .58 | 1750, 2310, 2940, 3620, 4390, 5320, * |
| mixed | .56 | 2100, 2780, 3570, 4550, 5800, * |
| mixed | .53 | 2400, 3150, 4040, 5070, 6360, 8100, * |
| standard | — | 2800, 3660, 4680, 5900, 7600, 20000 |

Each numerical transition $a\to b$ in position $s$ forces the first $s+1$ populations to sum to more than $b$ (after rescaling). Otherwise $v$ lies in $[a,b]$ and $y\le Y(v)$, taking the minimum of
$$
 v/s,\qquad (v-h)/(s-1)\ \text{if }s>1,\qquad b-v .
$$
For a terminal star test use $[a,.028s]$ with the last form omitted; this excludes $x_1\le.028$. Thus in all cases $x_1\ge.028$, and the standard row gives
$$
                       x_1+\cdots+x_5>.20 .                       \tag{11}
$$

Here are the finite-certificate details, with the actual rational witness list and evaluator in [verify.py](verify.py). Split each interval at all interior intersections of the displayed forms, also splitting at $sh$ if interior. The list for each step covers the consecutive pieces in order: depth $d$ takes the next $2^{-d}$ of the **whole current piece**. The code checks that the coverage is exact. After the depth:

* A positive first entry means $(10w,t,u_0,r,l)$ in (6), using option 1 when applicable.
* A negative entry means $(-10w,T,10^4 l_1,10^4 l_2,b_0)$ in (10); $b_0=0,1$ respectively denotes the first or second population choice after (9).

On each resulting subinterval both left sides are polynomials of degree at most four in $v$. All auxiliary positivity and ordering restrictions hold by endpoint checks (in particular $m$ is increasing and $K(z)$ is concave in $v$). Substitute $v=a'+(b'-a')t'$ for the subinterval $[a',b']$. The script recovers the degree-four Bernstein coefficients, checking the identity at $t'=0,1/4,1/2,3/4,1$. In (10) each coefficient has form $A-B F(\theta)-G'\theta$ with $B\ge0$. Test its minimum at $0,1/3,1/2$ and also $(4B+G')/(17B)$ if $B>0$ and this lies in $(0,1/3)$, since the second piece is concave. Every coefficient exceeds $10^{-7}$, contradicting the corresponding necessary test by nonnegativity and unit sum of the Bernstein basis. These are interval certificates, not sampled population values.

## 6. Four or fewer large shells

Put $\tau=.030$. Suppose $x_5\ge\tau$. Use the **full standard pool** of (3), without excluding any shells, sampling pins with probability $1/5$ for each of the first five shells and uniformly there. The first inequality in (5) still holds. On a single shell the standard loss bound outside exceptional radii costs at most $26/(N\tau)<.00044$ in $\lambda$. A pin on the unit shell can cost at most $dn$ extra anchors, and a pin on the diameter shell at most $fn$ by the assignments at $O$. Thus
$$
       \lambda\ge \xi-.00044-(d+f)/5
           \ \ge\ .4\xi+.378-.00044=:b(\xi)
$$
by (3), including when $O$ is absent. This use of the refund does not presume either shell is selected.

In the standard lag estimate use real $T>0$ and replace $d_T$ by $T^2/6$ (integrate the decreasing tent over the quadrant as in [2737 §6][old]). For shell pair $i,j$ take $T^3=3n x_i x_j/\xi$. After averaging, the ordinary contribution to $\mathcal E/(2n)$ is at most
$$
          40/N+(72/N)^{1/3}\xi^{4/3}
                         \left(\sum_{j=1}^5 x_j^{-1/3}/5\right)^2.
$$
For a nonordinary match with the same pin shell $i$ the anchors have equal radii. Given a first incidence, fixing the second pin gives at most two second anchors, so the conditional charge is at most $\xi$. With different pin shells $i,j$ the radii must be exchanged. There are at most $n^2 x_ix_j$ first incidences and $2n\min(x_i,x_j)$ matching second incidences per first, by fixing either end. The average nonordinary charge is therefore at most
$$
                    \xi/5+(2/25)\sum_{j=1}^5(j-1)x_j .
$$

Now $b(\xi)^2\ge1.4 b(\xi)-.49$, $(72/N)^{1/3}<.0331$, and $\xi^{4/3}\le1.24\xi-.24$ by convexity on $[.630,1]$ and the endpoint checks. With these substitutions the lower bound on $\lambda^2$ minus the upper bound on $\mathcal E/(2n)$ is affine in $\xi$. At either endpoint it is concave in the five populations, since the squared sum of positive convex functions is convex. Test the ordered simplex $x_1\ge\cdots\ge x_5\ge\tau$, $\sum_{i\le5}x_i\le1$ at the all-$\tau$ vertex and those with the first $r$ entries equal to $\tau+(1-5\tau)/r$ and the remainder $\tau$, $1\le r\le5$. These are the vertices by successive differences. At all twelve tests the margin exceeds $.03$ even rounding each $x_j^{-1/3}$ upward to the next thousandth by cubing. This contradicts (5), so $x_5<\tau$.

Let $k$ count the shells with $x_i\ge\tau$. By (11), $1\le k\le4$. For $s=k$ the same standard prefix test (6) with $Y(v)=\tau$ excludes the interval
$$
       [.20-(5-s)\tau,M_s],\qquad
       (M_1,M_2,M_3,M_4)=(.510,.510,.505,.500).
$$
These ten subintervals are in the final witness row of [verify.py](verify.py), with the identical Bernstein criterion. Hence $M=\sum_{i\le k}x_i>M_k$.

## 7. Mixing the radial tags

Use $p=.0049$. At any fixed radius, any group of sites with pairwise angle differences rational in turns has fewer than $pn$ elements: otherwise they lie in a rotated regular polygon by a common denominator, and $p^2N\ge48$ invokes [2744][torsion] in $P$, giving more than $n/75$ rare distances.

The finitely generated group of noncentral angles in turns modulo one, quotiented by torsion, has a translation-invariant total order. A shell of size $x_1 n$ has at least $2x_1 n-pn$ angular differences by subtracting a site in a least quotient class and including both signs (the intersection lies in torsion). The differences number at most $2L+1\le n+1$ since chords determine them up to sign. Thus $x_1\le(1+p+1/N)/2<.510$, excluding $k=1$.

For $1\le i\le j\le k$ form the distance distribution $P_{ij}$ of independent uniform samples from the two original supported shells, **including zero**. Write $\langle P,Q\rangle_n=n\sum_\ell P(\ell)Q(\ell)$. For different tags use (8) with $a=x_i,b=x_j$ and similarly for the second tag. For a single tag the diagonal estimate from [2737 §7][old] with our torsion cap is
$$
        \langle P_{ij},P_{ij}\rangle_n
             \le \frac{2}{x_i}\left(1-\frac{x_j}{3x_i}+\frac p{x_i}\right).
                                                                    \tag{12}
$$
To recall this bound, take sets of $a=x_i n,\ b=x_j n$ angles. For either set of size $e$ the decreasing multiplicities of differences of positive quotient have partial sums up to $l$ bounded by $\int_0^e\min(l,x)\,dx$, by counting possible higher-class partners of each subtracted site. This is the partial-sum bound from the sequence $(e-j+1/2)_+$, $j\ge1$. By rearrangement and partial summation, the sum of products of the two positive-quotient multiplicity lists at matching shifts is at most
$(a-b)(b^2-\Gamma)/2+b^3/3$, with $\Gamma$ the mass of torsion shifts in the smaller set: use $(a-j+1/2)_+\le a-b+(b-j+1/2)_+$ and sum squared midpoint values under the integral. Add the negative shifts and at most $a\Gamma$ for torsion, where $\Gamma\le pnb$. This gives at most $ab^2-b^3/3+pnb^2$ equal angular-difference pairs across the two sets, by rearranging a difference equality. Passing to lengths combines at most two differences, proving (12).

Reduce the numerical populations to $X_i=\tau+\lambda(x_i-\tau)$ with $\lambda\in[0,1]$ chosen so $\sum X_i=M_k$. This leaves the actual distributions unchanged. The bounds (8) and (12) can only increase when evaluated at the reduced populations; in (12) the derivative in the larger variable is negative when it is at least the smaller, and dependence on the smaller is decreasing. Use weights $X_i/S$ per tag $(i,j)$, where
$$
   J_*=\binom{k+1}2,\qquad
   S=\sum_{i\le j}X_i,\qquad T_*=\sum_{i\le j} X_i^{2/3}X_j^{-1/3}.
$$
The squared norm of the weighted mixture is at most
$$
       \frac{(8/3)S-A+c_* T_*^2}{S^2},\qquad
       A=\tfrac23(k+1)M_k-2pJ_*-\frac{20J_*(J_*-1)}{N}>0,
       \quad c_*=.04161(1-1/J_*).                                 \tag{13}
$$
Indeed $\sum_{i\le j}X_j=(k+1)M_k-S$ in the diagonal sum. For distinct tags the first term of (8) cancels the two numerator weights. For the second, $(144/N)^{1/3}<.04161$ and removing the diagonal products from $T_*^2$ leaves at most $(1-1/J_*)T_*^2$ by Cauchy–Schwarz.

### A short simplex certificate

Choose positive constants $l_{ij}$ separately for every tag and put
$$
       V=\frac13\sum_{i\le j}(2l_{ij}X_i+1/(l_{ij}^2 X_j)).
$$
Then $T_*\le V$ by AM–GM. For any $t>0$ the expression in (13) is at most
$$
                 \frac{8/3-2At}{S}+At^2+c_*(V/S)^2,                \tag{14}
$$
using $-1/S^2\le t^2-2t/S$. To check that (14) is below $1.99$ on a simplex it suffices to test its vertices: subtract $1.99$ and multiply by $S$. The result is convex because $V$ is positive convex and $V^2/S$ is convex (the perspective of the square, nondecreasing in its nonnegative numerator variable).

The ordered simplex $X_1\ge\cdots\ge X_k\ge\tau$, $\sum X_i=M_k$, has vertices with first $r$ entries $\tau+(M_k-k\tau)/r$ and remaining entries $\tau$, for $r=1,\ldots,k$. The function **verify_angles** in [verify.py](verify.py) gives the eight simplex tests explicitly. A pair of zero-based vertex indices splits the edge at its midpoint; replacing the first index and then the second gives the two covering children in that order. Each leaf supplies $100t$ followed by the $10l_{ij}$ in lexicographic tag order.

| $k$ | cells | largest vertex bound, rounded up |
|---:|---:|---:|
| 2 | 3 | 1.976742 |
| 3 | 2 | 1.982527 |
| 4 | 3 | 1.974394 |

Every mixture is supported on at most $L+1$ labels and hence has squared norm at least $n/(L+1)\ge2N/(N+2)>1.99$, the final contradiction. $\square$

[old]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[center]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[torsion]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[vesz]: https://doi.org/10.1016/0012-365X(87)90027-6
