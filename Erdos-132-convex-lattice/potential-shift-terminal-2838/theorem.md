# A potential on matched twins and a conditional half-million terminal

**Conditional theorem 2838.** Let $P$ consist of $n\ge N=500{,}000$ distinct points of the plane. Normalize the second-largest positive distance to one and call the diameter $D>1$. Let $A$ be the diameter endpoints, $U$ the endpoints of pairs at distance $D$ or one, and $B=U\setminus A$. Let $H$ be the maximum number of sites of $U$ on a positive-radius circle.

In each full diameter fan of size $d\ge5$, mark the mates at positions $3,\ldots,d-2$ on its short arc, counting from one. Also mark the members of $B$ with exactly one unit neighbor. Write $c$ for the number of unmarked sites of $U$ divided by $n$. Count unmarked $Z\in A$ for which some unmarked $Y\in B$ has exactly two unit neighbors and both are diameter mates of $Z$. Write $\tau$ for this count divided by $cn$ (zero if $c=0$). All populations, witnesses, degrees, distances and multiplicities in these definitions refer to the **original** set, before any later removals. In particular $H$ uses all of $U$.

If $H/n$ is **at least** the entry below, then two distinct positive distances each occur on at most $n$ unordered pairs in $P$.

| $c$ | $\tau$ | $H/n$ threshold |
|---|---|---:|
| $[0,.47)$ | any | .0378 |
| $[.47,.50)$ | any | .0320 |
| $[.50,.52)$ | any | .0275 |
| $[.52,.54)$ | any | .0250 |
| $[.54,.55)$ | any | .0230 |
| $[.55,.56)$ | any | .0220 |
| $[.56,.565)$ | any | .0211 |
| $[.565,.57)$ | any | .0207 |
| $[.57,.575)$ | $\le.15$ | .0185 |
| $[.57,.575)$ | $>.15$ | .0203 |
| $[.575,1]$ | $\le.10$ | .0179 |
| $[.575,1]$ | $>.10$ | .0199 |

All decimals denote rationals. In the two split rows the larger threshold in fact works without any $\tau$ restriction. This is a conditional implication for [Erdős–Pach #132](https://www.erdosproblems.com/132); it makes no assertion that the required circle exists. **No seed theorem is used.**

**Method.** We adapt the refilled-shell approach of [2792][refill] and the guarded pool of [2813][guard]. Our lag argument works on *all* matches instead of forming an ordinary submatching. A potential removes coincident segment transitions with different radius tags. Those with repeated tags, including coincident ellipses, are billed to their endpoints at a discount. We use discrete lags throughout the prefix and five-shell tests and finish with a weighted angular mixture using [2790][fiber]. We give the changed proofs and all size-dependent estimates below. See [sources and replay](sources.md).

## 1. Basic inputs and pool sizes

Assume the circle hypothesis and suppose the rare-distance conclusion fails. By [2777 §1][prior], the diameter occurs at most $n$ times, every other positive length occurs more than $n$ times, and there are $L\le n/2$ distinct positive lengths. Let $g=|U|/n$, with $i,j$ the fractions of all sites marked in $A,B$ respectively. The diameter-fan facts and the unit-edge count there yield
$$
                         g>1-c/2+i .                             \tag{1}
$$
Indeed marked $A$ sites have no unit neighbors. Removing them and the marked $B$ sites loses at most $jn$ unit edges. The remaining supported sites span at most $3cn/2$ unit edges by the diameter or second-distance bound, so $1<3c/2+j$.

Choose a center $O$ attaining $H$ and let $x_1=H/n\ge x_2\ge\cdots$ be the fractions of $U$ on the distinct positive radii about $O$, with denominator $n$. Break ties arbitrarily and append zeros. Every circle with another center contains at most $\rho n$ supported sites for $\rho=.0434$. This is automatic if $x_1\le\rho$; otherwise apply [2483][center] since
$$
               2+(162L^2)^{1/3}\le2+(40.5 n^2)^{1/3}<\rho n .
$$
For a prefix of $s$ pin shells write $v=\sum_{i\le s}x_i$, $y=x_{s+1}$. Zero shells contain no pins.

We use the geometric setup and orders of [2777 §§1–2][prior], with the following exact restrictions. Give each pin $X$ a fixed witness $P_X$: a diameter mate for a site of $A$, a unit neighbor for one of $B$. The standard pool of anchors starts with $U$, with one such witness per anchor. The mixed pool starts with the unmarked sites of $U$; an $A$ anchor uses one witness and a $B$ anchor uses both end witnesses as in [2759 §3][mixed]. Remove the center if present, and omit any class of fewer than three anchors when necessary (at most five sites total, since each class so removed disappears). Witnesses need not be retained.

For a pin $X$ and anchor $Y$ discard the incidence if, for any chosen witness $w$ of $Y$, one of these holds:
$$
\begin{array}{ll}
 X=Y\ \text{or}\ XY\ge1,\\
 P_X w=D & (X\in B\ \text{or}\ Y\in B),\\
 P_X Y=D & (X\in B),\\
 Xw=D    & (Y\in B).
\end{array}                                                     \tag{2}
$$
Juxtaposition denotes distance. All other incidences are usable. The pool size $u=\xi n$ is taken after all anchor restrictions, **before** the per-pin discards (2).

### Standard pool preliminaries

In the standard pool, if $O$ is a site, first remove anchors assigned to extreme diameter mates of $O$ (the ends of its full diameter fan, including a sole mate). Let $a,b$ denote the fractions so removed from $A,B$ respectively, $d$ the fraction of all diameter mates of $O$, and $f$ the fraction of $B$ anchors assigned to $O$ before removals. Take all four numbers zero if $O$ is not a site. In particular $b\le2\rho$. From [2777 §1, (3)][prior] before its numerical rounding,
$$
 \xi_{\rm full}\ge 2/3-2b/3+d+f/3-30/n
                 \ge C_*+d+f/3,\qquad C_*=.6087.                \tag{3}
$$
This bound for the pool before shell restrictions allows the five small losses. It counts all but at most eight and four of the $a,d$ groups as unit isolates, with overlap at most two, and all but at most four and two of the disjoint $b,f$ groups as unit leaves. Deleting such isolates and leaves gives $g>2/3$ plus the isolate fraction and one third the leaf fraction. We also use $a+d\le i+14/n$ there: at most four unmarked per diameter fan, two fans contributing to $a$ and one to $d$, with overlap at most two.

### Four prefix choices

In every choice at most $yn$ anchors remain on any positive radius. Apply any final small-class omissions after the restrictions. The bounds below include the entire allowance of five losses for the center and the small classes. Put $z$ as follows.

* **Standard, empty prefix.** Remove all anchor sites on the selected shells and all diameter mates of $O$. If $O$ is a site and radius $D$ is selected but radius one is not, also remove all anchors on radius one. The total cost beyond the prefix is at most $dn$: in this last case the diameter mates already lie in the prefix and the unit shell population is at most $dn$ by sorting, even at a tie. By (3) we have $\xi\ge z=C_*-v$.
* **Mixed, refilled.** Restrict the anchor population on each selected shell to at most $yn$, keeping as many as possible. Here $yn$ is an integer, so there is no rounding cost. The loss on shell $j$ is at most $(x_j-y)n$, regardless of the proportion marked there. For $c\ge c_0$ we get
$$
          \xi\ge z=C-v+sy,\qquad C=c_0-.00001 .                  \tag{4}
$$
* **Standard, unguarded refill.** Use the same caps, and also remove all diameter mates of $O$. In (3) the extra removal beyond the caps costs at most $\min(d,y)$ in fractions: if radius $D$ is not in the prefix, then $d\le y$ anyway. Thus
$$
  \xi\ge z+Z,\qquad z=C_*-v+sy,\qquad
  Z=(d-y)_++f/3,\qquad d\min(f,y)\le 3yZ.                       \tag{5}
$$
The last inequality follows from $d\min(f,y)\le y f+(d-y)_+y$.

* **Standard, guarded refill.** Use the caps as above, and if $O$ is a site remove **both** the diameter mates of $O$ and every anchor at radius one. Use this choice for $c<.47$. The cap losses are at most $(v-sy)n$. Beyond this, the diameter mates cost at most $dn$, and the unit shell costs at most $yn$: either it was capped or it lies outside the prefix. Now (1) and $a+d\le i+14/n$ give
$$
       g-a-b-d-5/n>1-c/2-2\rho-30/n>.678.
$$
Thus $\xi\ge z=.678-v+(s-1)y$. The same bound holds with no extra removals if $O$ is not a site.

For mixed anchors (2) loses at most $6n$ incidences in the first row and $21$ per pin otherwise, as in [2777 §1][prior]. For standard anchors the loss is at most $(18s+8)n$ **plus** $d\min(f,y)n^2$ only in the unguarded refilled case. To check this, use [2737 §2][order]. The first row costs at most $6n$; any noncentral witness serves at most $4s$ pins by circle intersections. In the second row $P_X=O$ is impossible because the only mates of $O$ that can witness $Y\ne O$ are the removed extreme-mate assignments. For fixed $w$ there are at most $8s+1$ other possible pins since $P_X$ must be an extreme mate of $w$ unless $X=w$. The third row costs at most $8s+1$ per anchor in the same way, since $P_X=O$ is ruled out by removing all diameter mates. The fourth row costs at most $2s$ per anchor when $w\ne O$. For $w=O$ it requires a pin on radius $D$ and a $B$ anchor assigned to $O$ on radius one. The empty-prefix and guarded choices forbid this combination. With unguarded standard refill the corresponding loss is at most $d\min(f,y)n^2$ because at most $yn$ unit-shell anchors remain.

## 2. Charging all matches

We first work with any fixed positive pin radii $R_i,R_j$, using the two mixed lists or the four separate lists **on both sides**. We use an integer $T\ge4$ in the mixed case and $T\ge2$ in the standard case. The proof in this section is also valid for the full standard pool before any shell exclusions; the mixed case uses the cap $yn$ on each anchor shell.

### Orders and omissions

We recall precisely the input from [2737 §2][order], [2759 §3][mixed] and [2777 §2][prior]. In the standard pool each class has its strictly convex cyclic order. For each pin split the usable anchors into two strictly increasing distance lists per class. In the mixed pool the usable anchors instead admit two such lists in a common cyclic **block** order. Each block is a singleton or a twin, an inner $B$ site $Y$ and an outer $A$ site $Z$ with both end witnesses of $Y$ at diameter distance from $Z$. Such a $Y$ necessarily has exactly these two unit neighbors; the twins form a matching. In an increasing list an intact twin is always read $Y$ then $Z$, with no tie. Each list traverses a subsequence of the block order or its reverse, each block in a single run. Assign unit-spaced cyclic ranks to the anchors, using separate class cycles for standard anchors. In mixed lists contract each twin's two ranks to their midpoint **only for counting gaps**. In either case the total traversed span at a pin is at most $u$.

Let $\theta$ be the number of remaining twins divided by $u$, or zero for standard anchors. Always $0\le\theta\le1/2$. In mixed refill every remaining twin's outer member contributes to the original count defining $\tau$. With $\tau\le p$,
$$
      \theta\le pc/\xi\le pc_0/z\qquad (z>0),                    \tag{6}
$$
since (4) holds also with $c$ in place of $c_0$ and $c/(c-\ell)$ decreases weakly for fixed $0\le\ell<c$, here $\ell=.00001+v-sy$.

For each pair of increasing lists from two fixed pins, take **all** matches between entries of equal distance. They form a strictly ordered partial matching. Join each match to its successor. Call the two projected rank gaps $g_1,g_2$, measured along the actual traversals, and each such join a transition.

Omit a transition if on either side it is between different blocks and its two projected anchors are collinear with $O$. For standard lists take all blocks to be singletons. Each side of each standard list pair has at most two omissions of this kind: the projected transitions are consecutive sides in the restricted convex order on its matched anchors. At most two sides of a strictly convex polygon have supporting lines through $O$, by supporting rays from an exterior point and the elementary boundary and interior cases. With fewer than three projected entries the claim is immediate.

In a mixed list pair, on either fixed side there are at most **40** such transitions. The ones of types $AA$ and $BB$ contribute at most two each by restricting to the corresponding class of matched anchors: these transitions remain consecutive. For the others, the transitions between projected runs of different blocks form a path on the runs. One parity of its edges retains at least half of the collinear $AB$ or $BA$ transitions with no shared blocks. In each retained transition choose an end witness of its one $B$ site protecting the $A$ site, that is, covering it by the closed unit disk. This exists because the endpoints are not twins. It misses at most four other retained $A$ sites: each miss is a diameter mate of that witness and each full fan has at most four unmarked mates. Make a conflict when the chosen witness at one transition misses the $A$ endpoint of another. Outdegree at most four gives average undirected degree at most eight in every induced graph. Repeatedly selecting a vertex of degree at most eight and deleting its closed neighborhood retains an independent subfamily of at least one ninth the size.

The surviving endpoints have at most one member per block, with all selected $B$ witness disks covering all selected $A$ sites. Hence they are in strictly convex position in their restricted block order by the protected-selection property of [2777 §2][prior]. Each retained transition joined consecutive **matched** entries, so it is a genuine side in this restricted polygon. At most two can have lines through $O$. The total bound per side is therefore $2+2+2\cdot9\cdot2=40$, without assuming convexity of the entire mixed order.

### Coincidences and the potential

A match is **nonordinary** if its two unordered (pin radius, anchor radius) pairs agree with repetitions, and ordinary otherwise. Fix a correspondence between two pairs of anchors. On either side the two squared distances as the pin varies over its circle trace a translated linear image of a circle, an injectively parametrized ellipse or, for collinear anchor vectors relative to $O$, a segment with at most two preimages per point. Except for coincident ellipses or coincident supporting lines of segments, at most four ordered pin pairs realize a given correspondence. Indeed distinct ellipses meet at most four times by restricting a quadratic to a parametrized circle; for the other cases use line intersections including the preimages. For fixed pins a correspondence accounts for at most one transition: the strictly different matched distances determine the order, and entries have fixed list memberships.

Coincident ellipses force **both** matches nonordinary by the two coordinate extrema separately: the squared maximum and minimum distances determine the sum and absolute difference of the radii. After omissions any segment comes from an internal twin. Two such segments in a transition must have the inner members matched to each other and the outer members to each other. Their ordered anchor vectors from $O$ are $a,\alpha a$ and $a',\alpha'a'$, where $\alpha,\alpha'\notin\{0,1\}$ since the sites are noncentral and distinct. The first segment's line has slope $\alpha$ and intercept $(1-\alpha)(R_i^2-\alpha|a|^2)$, as in [2777 §2][prior]. Coincidence requires
$$
            \alpha'=\alpha,\qquad
            R_i^2-R_j^2=\alpha(|a|^2-|a'|^2).                    \tag{7}
$$
If $R_i=R_j$ both matches are nonordinary. If $R_i\ne R_j$ and either match is nonordinary, that match exchanges radii: $(|a|,|a'|)=(R_j,R_i)$ or $(|\alpha a|,|\alpha a'|)=(R_j,R_i)$. Either gives $\alpha=-1$ by (7), making **both** matches nonordinary.

Call a pair of such twins $Y,Z$ and $Y',Z'$ **special** at the ordered pin radii if (7) holds and the two radius tags of the inner members are different. This definition does not require both matches to be present. Such pairs require distinct pin radii, and the outer tags too are different. The groups $(\alpha,|a|)$ and $(\alpha,|a'|)$ of collinear twins are paired injectively by (7). Each group has size at most $yn$ by the shell cap, and the total number of twins is $\theta u$. Thus for each ordered pair of pin radii the number of special pairs is at most $yn\,\theta u$.

Give a match of the inner members of a special pair potential $\psi=-1/2$, a match of the outer members potential $+1/2$, and every other match potential zero. This is well defined by the twin matching and vanishes on nonordinary matches. Charge each retained transition
$$
         [\,1-(g_1+g_2)/T+\psi_{\rm start}-\psi_{\rm end}\,]_+ .   \tag{8}
$$
On a coincident-line transition from a special pair, both gaps vanish and the potential difference in (8) is $-1$, giving charge zero.

For a nonempty matched list pair the number of matches is at most one plus the summed charges **before omissions**, the sum of the two projected gaps divided by $T$, and $\psi_{\rm last}-\psi_{\rm first}$. This follows by telescoping. Each omitted transition costs at most two in mixed lists and one in standard lists. Thus the additive error per pin pair, after division by $2n$, is at most $e/n$, where
$$
 (\eta,e)=
 \begin{cases}
 (1,324)&\text{mixed},\qquad 4(1+1+2\cdot80)/2=324,\\
 (2,40)&\text{standard},\qquad16(1+4)/2=40 .
 \end{cases}
$$
The corresponding summed gap cost before division is at most $4\eta u/T$: each side telescopes over total span at most $u$, repeated once per opposed list.

### Nonordinary coincidence charge

For the remaining coincident transitions both matches are nonordinary. Their total cost in (8) is at most $1-2/T$ **per nonordinary match**. Indeed the tent is bounded by the mean of $[1-2g/T]_+$ over the two projections by convexity. On one projection, if the two blocks have sizes $b,b'$ and are different, then $g\ge(b+b')/2$. Allocate $(1-2b/T)/2$ and $(1-2b'/T)/2$ at the two endpoints; these are nonnegative for the stated lags. An internal projection costs $1/2$ at each end. A twin entry has at most one internal role, and with it at most one external role; with no internal role it has at most two external roles. A singleton has at most two external roles. In every case the sum is at most $1-2/T$ per entry. Each match belongs to just one list pair for its two pins. This charges only coincident transitions; noncoincident ones are counted separately below.

### Noncoincident transitions

At fixed pin radii we sum these charges over all ordered pin pairs. First use the baseline tent $[1-(g_1+g_2)/T]_+$. Two unordered anchor pairs have at most two correspondences with at most four pin pairs each. For two internal twins there is **only one** possible correspondence, since each is read inner first.

For an upper bound replace each projected gap by the shorter cyclic gap. Dividing the unordered pair counts by $u$, each separate side is dominated against decreasing convex functions by unit masses at $1,2,\ldots$, summing over its class cycles. In mixed order a mass $\theta$ moves from gap one to gap zero. Indeed between different blocks, contracting to midpoints can only decrease the sum by Jensen: the function of the directed gap $d$ is convex since applying a decreasing convex function at $\min(d,u-d)$ is taking the maximum of its values at $d,u-d$. Choose the cut outside the blocks. Among uncontracted pairs there are at most $u$ pairs at any positive integer shorter gap. The internal pairs change individually from one to zero. This is the gap summation of [2737 §3][order], retaining the actual twin fraction.

Summing the tent in two coordinates, the unit grid contributes $(T-1)(T-2)/6$. Each shift contributes $\theta(1-1/T)$; the quadratic cross term vanishes since the tent in total gap is affine on $[0,2]$. Subtract half the contribution at $(0,0)$ for the missing correspondence. Thus the baseline sum is at most $8u^2 D_T$, with
$$
                  D_T=(T-1)(T-2)/6+2\theta(1-1/T)-\theta^2/2.    \tag{9}
$$

It remains to allow **increases** over the baseline. For $a=(g_1+g_2)/T$, $0\le\delta\le1$, convexity gives
$$
 [1-a+\delta]_+-[1-a]_+\le\delta([2-a]_+-[1-a]_+)\le\delta[2-a]_+ .
$$
Pay $\tfrac12[2-a]_+$ for each special **outer** match at the start or special **inner** match at the end. This suffices since the positive part of the potential difference is at most half the number of those roles. Such a transition must go between blocks on both sides: nothing follows the outer or precedes the inner in its own block. Both projected images are then ellipses after omissions, and the special match precludes coincidence.

Fix a special start. There are two possible traversal directions on each side. In either direction, the possible gaps to later entries are dominated against decreasing convex tents by
$$
                         3/2,\ 5/2,\ 7/2,\ldots .
$$
In fact the start is at a twin midpoint. List all slots in that direction beginning with the first beyond the twin, extending to one traversal at most; their uncontracted distances from the fixed midpoint start at $3/2$ with step one. For subsequent twin blocks Jensen bounds the total for their two entries by the uncontracted total. We may include missing entries and extend to infinity. The same argument in reverse holds at a fixed special end. With two such gap coordinates write
$$
          P_T=\sum_{a,b\ge0}\left[2-\frac{3+a+b}T\right]_+
              =\frac{(2T-3)(2T-2)(2T-1)}{6T},
$$
summing over integers. For each start or end this gives at most $8P_T$, by four direction choices, at most four pin pairs per prescribed correspondence with that endpoint fixed, and the factor $1/2$. Using the group count following (7), the total increase at distinct ordered pin radii is at most
$$
                         16P_T\,yn\,\theta u .                    \tag{10}
$$
It is zero at equal radii or with standard lists. This completes the transition estimate.

## 3. Weighted prefix inequality

Independently sample two pins, each site on shell $i\le s$ having probability $a_i/(mn)$, where $a_1=1+(w-1)h/x_1$, $a_i=1$ for $i>1$, $w\ge1$, $0\le h\le x_1$. Put
$$
 m=v+(w-1)h,\qquad q=v+(w^2-1)h,\qquad
 E=\begin{cases}6w+21m&\text{mixed},\\w(18s+8)&\text{standard}.\end{cases}
$$
Thus $\sum a_i x_i=m$ and $\sum a_i^2 x_i\le q$. All tests have $v>0$. For unguarded standard refill use $w=1$ only; guarded standard refill permits any $w\ge1$. Let $\lambda n$ be the expected number of usable anchors and $\mathcal E$ the expected number of equal-length matches between the two pins' usable anchors. Set $F=d\min(f,y)$ for unguarded standard refill, and zero otherwise. By (2) and the counts above,
$$
       \lambda\ge \xi-(E/n+F)/m,\qquad
       \lambda^2\le\mathcal E/(2n).                              \tag{11}
$$
The second bound is Cauchy–Schwarz on the at most $n/2$ length masses.

We use two modes:
* Mode 0: $w=1$, $X=v/s$.
* Mode 1: $s\ge2$, $v\le sh$, $X=h$.

In either case $x_1\ge X$. Choose integer lags $t\ge u_0\ge r$ for both pin indices equal to one, exactly one equal to one, and neither, respectively. Require $r\ge4$ mixed, $r\ge2$ standard; for $s=1$ take all three equal.

### Charging the coincidences

Set
$$
 \begin{aligned}
  Q&=yq(1-2/t)-2(1/r-1/t)(s-1)y^2,\\
  W&=y^2(v-X)\big(2w(1-2/u_0)+(s-2)(1-2/r)\big).
 \end{aligned}
$$
For an empty prefix instead set $Q=yq(1-2/t)$ and $W=0$. The nonordinary coincidence charge of §2 contributes at most $(\xi Q+W)/m^2$ to the upper bound on $\mathcal E/(2n)$.

Indeed, for equal pin shells the two anchor radii must agree. Given the first incidence, there are at most $yn$ second anchors and then two second pins by circle intersections since the anchors are noncentral. Thus the contribution is at most
$$
 \frac{\xi y}{m^2}
 \left(\sum_{i=1}^s a_i^2 x_i(1-2/t)-2(1/r-1/t)(v-x_1)\right).
$$
Use $v-x_1\ge(s-1)y$, or discard that subtraction in the empty-prefix case where we may later enlarge $y$.

For different pin shells $i,j$, nonordinary matches exchange the radii, possible only with refill. There are at most $yn$ choices of each anchor. Choose the pin on the smaller shell first, then the other in at most two ways. The unweighted count for these ordered shells is at most $2n^3y^2\min(x_i,x_j)$. Summing over the two orientations involving shell 1 costs at most $2w(v-x_1)$ in weighted minima, and for the rest $\min(x_i,x_j)\le x_i$ gives $(s-2)(v-x_1)$. Apply the respective discounts $1-2/u_0$ and $1-2/r$ and use $x_1\ge X$; for $s=1$ the sum is empty and $v=X$. This proves the bound with $W$.

### Combining the charges

Define
$$
\begin{aligned}
 J&=(wX)^2/t+2wX(v-X)/u_0+(v-X)^2/r,\\
 R&=\frac4N\big(w^2D_t+2w(s-1)D_{u_0}+(s-1)^2D_r\big),\\
 G&=\frac{8\theta y(s-1)}N\big(2wP_{u_0}+(s-2)P_r\big)
\end{aligned}
$$
with $G=0$ for standard lists. Then §2 gives
$$
 \frac{\mathcal E}{2n}
 \le\frac eN+\frac{2\eta\xi J+\xi^2 R+\xi G+\xi Q+W}{m^2}.       \tag{12}
$$
For the gap term the actual mass of shell 1 is $a_1 x_1\ge wX$ and total mass $m=wX+v-X$. Moving mass from the others to shell 1 cannot increase the quadratic form since $1/t\le1/u_0\le1/r$. The counts (9) and (10) were summed over all pin pairs at given radii, so weight them by $a_i a_j/(m^2n^2)$ and divide by $2n$. Use $a_1\le w$ and $n\ge N$. This gives $R$ and $G$, respectively. Empty pin shells cause no problem: the discrete upper charges for them are nonnegative and the actual mass is zero.

In (9), (12) and the definition of $G$, we may replace $\theta$ by $1/2$ for mixed lists, or by $pc_0/z$ from (6) when that is at most one. Indeed $D_T$ increases on $[0,1]$ for the mixed lags. The standard lists have $\theta=0$.

Require $z>0$, $m^2>R$, and for unguarded standard refill also $v^2-R>6vy$. Then a necessary inequality is
$$
 \boxed{\big((m^2-R)z-2mE/N-Q-2\eta J-G\big)z-em^2/N-W\le0.}     \tag{13}
$$
In fact $\lambda^2\ge\xi^2-2\xi(E/n+F)/m$ from (11), even when the lower bound for $\lambda$ is negative. Combining with (12) and dividing by $\xi>0$ gives
$$
          (m^2-R)\xi-2mF\le 2mE/N+Q+2\eta J+G+(em^2/N+W)/\xi .
$$
In the unguarded case $m=v$, and (5) gives $2mF\le6vyZ<(v^2-R)Z$ when $Z>0$, both sides zero for $Z=0$. Thus the left side is at least $(m^2-R)z$. Using $\xi\ge z$ on the right proves (13).

## 4. Descent and the full five-shell test

Write $v_s=x_1+\cdots+x_s$. First take $h$ equal to the hypothesized threshold. Use the following choices:
* $c<.47$: guarded standard, $s=10$, $C=.678$, stop at $.25$.
* $.47\le c<.56$: mixed refill, $s=10$, stop at $.25$.
* $.56\le c$: mixed refill, $s=13$, stop at $.30$.

In each mixed choice take $c_0$ equal to the lower endpoint of the applicable theorem row. Use $p=.15,.10$ in the corresponding low-$\tau$ rows, and the direct bound $1/2$ on $\theta$ in all other mixed rows. For $v=v_s$ at most the given stop, sorting yields
$$
      h\le v\le\text{stop},\qquad
      0\le y\le Y(v)=\min\{(v-h)/(s-1),v/s\}.
$$
The exact checks in §5 disprove (13) throughout these domains. Hence $v_s$ exceeds the stop. By decreasing order $v_7\ge7v_s/s$, so $v_7>.175$ for the guarded choice and $v_7>.16$ for both mixed choices.

Next set $h=0$ and use mode 0, with $0\le y\le v/s$. Use guarded standard below $.47$ as before, mixed with $c_0=.47$ and $\theta$ bounded by $1/2$ otherwise. The same check excludes $v_7$ from the respective lower endpoints through $.34$. Thus $v_5\ge5v_7/7>.24$. The check at $s=5$ excludes $[.24,.37]$, proving
$$
                              v_5>.37 .                            \tag{14}
$$
All tests use the same original shell populations. The anchor restrictions, matches and lags can be chosen afresh.

### The fifth population

Set $\nu=.044$. Suppose $x_5\ge\nu$. Sample uniformly among the first five shells, then uniformly on the sampled shell. Use the full standard pool of (3), with no prefix or extra opposite-radius removals. As in [2813 §4][guard], the one-shell loss count outside the exceptional radii in (2) costs at most $26/(N\nu)$ in $\lambda$. Pins at radius one can lose an extra $dn$ anchors and pins at radius $D$ an extra $fn$, each shell sampled with probability at most $1/5$. We have both $d+f\le3(\xi-C_*)$ by (3) and $d+f\le x_1+x_2$ since the two groups are at distinct radii when $O$ is a site, and otherwise empty. For $0\le\alpha\le1$,
$$
 \lambda\ge b:=\xi-\frac{26}{N\nu}
      -\frac{3\alpha(\xi-C_*)+(1-\alpha)(x_1+x_2)}5.
$$

Using the standard lists in §2 with the same integer $T$ for all 25 ordered shell pairs gives
$$
 \lambda^2\le\frac{40}N+\frac{4\xi}T+
       \frac{4\xi^2}N\frac{(T-1)(T-2)}6
                       \left(\frac15\sum_{j=1}^5\frac1{x_j}\right)^2
       +\left(1-\frac2T\right)
             \left(\frac{\xi}5+\frac2{25}\sum_{j=1}^5(j-1)x_j\right).       \tag{15}
$$
Indeed Cauchy–Schwarz in (11) holds for these sampling weights as well. The baseline sum at fixed radii contributes $4\xi^2 D_T/(n x_i x_j)$ conditionally after normalization. In the same-shell case, for each fixed pair of pins there are at most $u$ first anchors and two second anchors at the required radius and distance, by circle intersections (the second pin is noncentral). The conditional nonordinary count divided by $2n$ is thus at most $\xi$. For different shells use the anchor on the smaller exchanged shell first and get at most $\min(x_i,x_j)$. Apply the nonordinary discount of §2. No shell cap was used here.

For each row of the following table use $\lambda^2\ge2\ell b-\ell^2$.

| $\xi$ | $\ell$ | $\alpha$ | $T$ |
|---|---:|---:|---:|
| $[C_*,.75]$ | .61 | 1 | 24 |
| $[.75,1]$ | .67 | .85 | 21 |

The lower bound minus the right side of (15) is concave in $\xi$ for fixed populations and concave in the populations for fixed $\xi$ (the square of a sum of positive convex functions is convex). Check both endpoints of each $\xi$ interval. At either endpoint use the ordered populations $x_1\ge\cdots\ge x_5\ge\nu$ with $.37\le v_5\le1$. Their vertices have the first $r$ entries equal to $\nu+(v_5-5\nu)/r$ and the rest $\nu$, for $r=1,\dots,5$ and $v_5=.37,1$. Indeed taking successive differences down to $\nu$ gives nonnegative coordinates whose positive weighted sum lies between two strictly positive bounds. At all 40 tests the margin exceeds $.003$, a contradiction. Thus $x_5<\nu$.

### One to four large shells

Let $k$ count the shells with $x_i\ge\nu$. By (14), $1\le k\le4$,
$$
                 v_k>.37-(5-k)\nu,\qquad x_{k+1}<\nu.
$$
Use $s=k$, $h=0$, mode 0, $C=C_*$, and set
$$
                   M_1=M_2=.52,\qquad M_3=M_4=.513.
$$
From the lower endpoint $.37-(5-k)\nu$ through $M_k$ we exclude (13) in two parts:
1. At or below $.32$ when nonempty, use standard empty prefix with $y$ replaced by $\nu$ (it occurs only in $-Qz$).
2. At or above $.32$ use standard unguarded refill with $0\le y\le\nu$.

Hence $v_k>M_k$.

## 5. Exact certificates for (13)

The [checker](verify.py) supplies integer witnesses with rational arithmetic. Its initial domains are the first-stage rows in table order split at $v=sh$ when strictly interior, the two seven-shell and two five-shell tests, and the one-to-four-shell tests with the empty-prefix part first where present. In a refilled domain write $y=q'Y(v)$ with $0\le q'\le1$, using $Y(v)=v/s$ in the seven- and five-shell steps and $Y(v)=\nu$ in the tail. In an empty-prefix domain take $Y=\nu$, $q'=1$ identically.

Each tree is stored in preorder. A 0 bisects $v$ and a 1 bisects $q'$, lower child first. Leaves give $(10w,t,u_0,r,\text{mode},\text{angle})$. The angle flag selects $pc_0/z$ rather than $1/2$ for mixed lists. The ordering and side conditions follow by endpoint tests: $z$ is separately affine, the angle flag when used requires $pc_0/z\le1$, and in the unguarded standard test $v^2-6vy>R$ is increasing in $v\ge.32$ for fixed $y\le.044$. In every case $Q,W,G\ge0$ by the cap conditions and lag order, so strict positivity of the left side of (13) itself implies $m^2>R$.

On each rectangle the left side of (13) has degrees at most four in $v$ and **three** in $q'$. Indeed $y$ and $z$ are separately affine, and $m^2 z^2$ has degrees at most $(4,2)$. Both $Rz^2$ and $Gz$ are polynomial even under the angle flag, since $z^2$ and $z$ clear the denominators of the quadratic and linear expressions in $\theta$. The $-Qz$ term can be cubic: writing $z=C-v+\kappa y$, the possible cubic term is $2(1/r-1/t)(s-1)\kappa y^3$ in refill. The other terms, including $W$, have degrees at most $(3,2)$.

Rescale the leaf coordinates to $[0,1]$. At each of $0,1/3,2/3,1$ in the second variable the script recovers the degree-four Bernstein coefficients from the first-variable values at $0,1/4,1/2,3/4,1$, checking those identities exactly. For each resulting quadruple $a,b,c,d$ let $A'=(27b-8a-d)/6$ and $B'=(27c-a-8d)/6$. The degree-three coefficients in the second variable are
$$
                a,\quad (2A'-B')/3,\quad (2B'-A')/3,\quad d .
$$
This also handles a constant second variable. The script checks the cubic identities and compares the tensor with direct evaluation at local coordinates $(1/3,1/4)$ as an extra check. The tensor Bernstein basis is nonnegative and sums to one, so positivity of all 20 coefficients proves strict positivity throughout a leaf. The 31 initial domains produce 122 leaves, with all 2,440 coefficients greater than $10^{-6}$. These are exact checks of finite inequalities, not sampling assumptions on possible populations.

## 6. A weighted angular mixture

Use $p_2=48/N<.01^2$. By [2744][R] any group at a fixed positive radius with pairwise angles differing by rational turns has size $M$ satisfying $M^2<48n$, or it would lie in a regular polygon forcing more than $n/75$ rare distances. As in [2790 §4][fiber], quotient the finitely generated group of noncentral angles in turns by its torsion subgroup and order the quotient translation-invariantly. Taking differences from a point of a least class on shell 1 and including their negatives gives at least $2x_1n-.01n$ angular differences since the overlap is only in torsion. But chords determine differences up to sign, so there are at most $2L+1\le n+1$. Thus $x_1\le(1+.01+1/N)/2<.52$, ruling out $k=1$.

For each tag $i\le j\le k$ let $P_{ij}$ be the length distribution of two independent uniform samples from the two original shells, including zero. Use $\langle P,Q\rangle_n=n\sum_\ell P(\ell)Q(\ell)$. For different tags take the unrounded [2759 §4, (8)][mixed], and for the diagonal use [2790, (1)][fiber]:
$$
\begin{aligned}
 \langle P_{ij},P_{ab}\rangle_n
 &\le 20/(n x_i x_a)+(144/(n x_i x_j x_a x_b))^{1/3}
                                  &&((i,j)\ne(a,b)),\\
 \langle P_{ij},P_{ij}\rangle_n
 &\le 2/x_i-2x_j/(3x_i^2)+2p_2/(3x_i^2x_j).
\end{aligned}                                                     \tag{16}
$$
Indeed use differences of the two angle sets of sizes $r=x_j n\le s=x_i n$, with $M$ the largest actual fiber size in either. Equal distances group differences up to sign, multiplying the sum of squared multiplicities by at most two. Thus the diagonal is at most $2n(r^2s-r^3/3+rM^2/3)/(r^2 s^2)$, yielding (16).

Both numerical bounds are nonincreasing in their populations preserving the displayed order: for the diagonal this follows directly by the two partial derivatives using $x_j\le x_i$. In the right sides use $N$ instead of $n$ and shrink the numerical populations to $X_i=\nu+\gamma(x_i-\nu)$ with $\gamma\in[0,1]$ chosen so $\sum_{i\le k}X_i=M_k$. Keep the **distributions** unchanged.

Write $J_*=\binom{k+1}2$. Assign each tag a nonnegative coefficient $b_{ij}$, not all zero. Mix the $P_{ij}$ with weights $b_{ij}X_i/S$, where $S=\sum b_{ij}X_i$. For positive $l_{ij}$ define
$$
\begin{aligned}
 V&=\sum_{i\le j} b_{ij}\,(2l_{ij}X_i+1/(l_{ij}^2 X_j))/3,\\
 H_*&=\sum_{i\le j}b_{ij}^2\big(2X_i-2X_j/3+2p_2/(3X_j)\big)
       +\frac{20}N\left(\left(\sum b_{ij}\right)^2-\sum b_{ij}^2\right)
       +.0661(1-1/J_*) V^2 .
\end{aligned}
$$
The mixture's squared norm is at most $H_*/S^2$. In fact, the distinct-tag cube-root term before division by $S^2$ uses products of $b_{ij}X_i^{2/3}X_j^{-1/3}$ over different tags. Their sum is at most $1-1/J_*$ times the square of the sum of the factors by Cauchy–Schwarz, and the latter sum is at most $V$ by AM–GM. Also $(144/N)^{1/3}<.0661$.

For fixed coefficients and parameters the function $H_*-1.998(2S-1)$ is convex since $V$ is nonnegative convex. We certify that it is negative by vertex tests on simplices. The initial ordered simplex has vertices with first $r$ entries $\nu+(M_k-k\nu)/r$ and remaining entries $\nu$, for $r=1,\dots,k$, by successive differences. In the checker a pair of zero-based vertex indices splits at that edge's midpoint, replacing the first and then the second indexed vertex for the two covering children. Each leaf gives $1000 b_{ij}$ followed by $100 l_{ij}$, each in lexicographic tag order.

| $k$ | simplex leaves | maximum vertex $H_* /(2S-1)$, rounded up |
|---:|---:|---:|
| 2 | 3 | 1.983581 |
| 3 | 4 | 1.983327 |
| 4 | 25 | 1.996511 |

Thus throughout the ordered simplex an available mixture has $H_*<1.998(2S-1)\le1.998 S^2$. But there are at most $L+1$ labels, so every such mixture has squared norm at least $n/(L+1)\ge2N/(N+2)>1.998$. This contradiction proves the conditional theorem. $\square$

[mixed]: https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
[order]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[center]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[R]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[prior]: https://github.com/blakestone-x/math/blob/36e34fe1b504f738dfa0fadf10bc50247672688c/Erdos-132-convex-lattice/symmetric-two-list-terminal-2777/theorem.md

[refill]: https://github.com/blakestone-x/math/blob/f616b7193137ad5c47ffe1858df8cc49b26efaa3/Erdos-132-convex-lattice/refilled-pin-shells-terminal-2792/theorem.md

[guard]: https://github.com/blakestone-x/math/blob/1759928b98eea577ce527f269adc41fc3ae93121/Erdos-132-convex-lattice/guarded-refill-descent-2813/theorem.md
[fiber]: https://github.com/blakestone-x/math/blob/26b762606e5462cfc5bf2e42218831f236ac7585/Erdos-132-convex-lattice/ordered-fiber-angular-energy-2790/theorem.md
