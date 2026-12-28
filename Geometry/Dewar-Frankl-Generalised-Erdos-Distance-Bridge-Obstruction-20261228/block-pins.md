# Pinned distances in unions of sets with small doubling

**Research draft for review · 27 December 2026.** Sections 1–5 give an elementary plane argument. The applications in §§6–7 are conditional on the cited research drafts. Throughout, distances are Euclidean, $D_x(P)$ counts distinct positive distances from $x$ into $P$, and $S(P)=\sum_{x\in P}D_x(P)$. Put $L=\log(2n)$.

## 1. A dichotomy

Let $P$ consist of $n\ge 2$ distinct points anywhere in the real plane. Suppose it is partitioned into $m$ nonempty sets $A_i$, with
$$
 H\ge\max(2,L),\qquad |A_i|\ge n/H,\qquad |A_i-A_i|\le H|A_i|.
$$
In particular $m\le H$. At least one of the following holds with an absolute constant in the first alternative.
$$
 \boxed{\quad S(P)\gg n^2/m
 \quad\text{or}\quad
 \exists B\subset P,\quad |B|\ge n/2,\quad |B-B|\le nH^{5500}.\quad} \tag{1}
$$
The large exponent makes the estimates explicit. Of particular interest is $H=L^{O(1)}$. The pieces may overlap spatially, have different shapes or be collinear. No assumption on the field, grid, scale, ambient region or relative orientation of the pieces is needed. The argument also applies to a positive fraction by counting just the distances there.

The issue is that a distance at a pin can recur across different pieces. For a triple of pieces $X,Y,Z$ we bound the triples $x\in X,y\in Y,z\in Z$ with $|x-y|=|x-z|$ and $y\ne z$. The pairs $y,z$ whose bisector contains only one pin of $X$ cost at most $|Y||Z|$. For all other pairs we exploit repeated directions in $X-X$. The costs from the one-pin case explain the factor $m$ in (1).

## 2. Two counting tools

For a direction $\ell$ (a one-dimensional linear subspace) write $\pi_\ell$ for orthogonal projection onto $\ell$ and $\ell^\perp$ for the perpendicular direction. Use $jA$ for $j$-fold addition, $0A=\{0\}$, and $2\cdot A$ for dilation.

**Addition.** We use the inequality
$$
 |C-D|\,|V|\le |C-V|\,|V-D|.
$$
Choose one representation of each difference and send $(c-d,v)$ to $(c-v,v-d)$. The sum of the entries recovers the difference and then both chosen representatives. In particular one may take $V=C\cap D$.

If $|A-A|\le K|A|$ then $|iA-jA|\le K^{i+j}|A|$ for all nonnegative integers $i,j$. To see this, choose nonempty $F\subseteq A$ minimizing $\lambda=|F-A|/|F|\le K$. For every finite set $C$ we have $|F+C-A|\le\lambda |F+C|$. Add the translates $F+c$ one at a time. If the part already present is $F'+c$, the increase in the expanded union after subtracting $A$ is at most
$|F-A|-|F'-A|\le\lambda(|F|-|F'|)$, including $F'=\varnothing$. Iteration gives $|F-jA|\le\lambda^j|F|$. Apply the difference inequality through $F$.

**Lines.** For $M$ real planar points, the number of distinct lines with at least $k\ge2$ of the points is
$$
 O(M^2/k^3+M/k).                                                   \tag{2}
$$
Here is the crossing argument for the Szemerédi–Trotter estimate in this form. Given $h$ such lines, draw the straight edges joining consecutive points along each line. The graph is simple with $e\ge h(k-1)$ edges. No vertex lies in an edge interior. There are at most $\binom h2$ pairs of edges crossing in their interiors, counting all pairs separately at a multiple crossing. Each such pair has four distinct endpoints. Removing one edge per crossing pair leaves a plane graph with at most $3M$ edges. For $e\ge6M$, retain vertices independently with probability $p=6M/e$ and use the same deletion argument on the induced drawing. Then
$p^2e\le3pM+p^4\binom h2$, so $e^3\ll M^2 h^2$. This gives the first term of (2), and $e<6M$ gives the second.

## 3. Directions and projections

In this section let $K\ge\max(2,L)$, $n/K\le|A|\le n$ and $|A-A|\le K|A|$. Set
$$
 N=nK^4,\qquad s_A(\ell)=|(A-A)\cap\ell|,\qquad t_A(\ell)=s_A(\ell^\perp).
$$
The origin is included. Every fiber of $\pi_{\ell^\perp}$ on $A$ has size at most $s_A(\ell)$ by subtracting one point. Also
$$
 |\pi_{\ell^\perp}(A-A)|\,s_A(\ell)\le N.                        \tag{3}
$$
Translate $(A-A)\cap\ell$ by one representative per projection. The translates are disjoint inside $2A-2A$. The same proof works for the perpendicular direction with $t_A$.

Except for at most one direction, we have
$$
 \sum_{\ell:\ s_A(\ell)\ge2} s_A(\ell)^2\ll nK^9 L, \qquad
 \#\{\ell:s_A(\ell)\ge2\}\ll nK^9 .                              \tag{4}
$$
For the second estimate the exceptional direction may also be counted. Indeed two directions with $s_A>\sqrt N$ would give more than $N$ distinct sums in $2A-2A$ by linear independence. For a dyadic $2\le u\le\sqrt N$ and $u\le s_A(\ell)<2u$, each line parallel to $\ell$ through $A$ carries at least $u$ points of $2A-A$, by translating the differences. There are at least $|A|/(2u)$ such lines per direction. The set $2A-A$ has size at most $N$. Thus (2) bounds the number of directions in the bin by
$$
 \ll (N^2/u^2+N)/|A|\ll nK^9/u^2.
$$
There are $O(L)$ nonempty bins since $s_A\le n^2$. Summing with and without the square weight proves (4). In particular on any list of $O(nK^9)$ distinct directions, entries with $s_A=1$ can be included in the first estimate of (4).

For a finite planar set $W$ of size $1\le M\le n^2$, on any list of $d$ distinct directions define $p_\ell=|\pi_\ell W|$. Outside an absolute constant number of directions one has
$$
             \sum_\ell p_\ell^{-2}\ll L/M+d/M^2 .                \tag{5}
$$
Indeed for $h\le M/4$, take all $a$ directions with $p_\ell\le h$ and the occupied lines parallel to the respective $\ell^\perp$. Their union has at most $ah$ distinct lines and exactly $aM$ incidences. Its consecutive-edge graph has at least $aM-ah\ge aM/2$ edges. If it has fewer than $6M$ edges then $a<12$. Otherwise the crossing bound above gives $(aM)^3\ll M^2(ah)^2$, or $a\ll h^2/M$. In the increasing order of $p_\ell$, discard the first 12 directions or the whole list if shorter. Every remaining rank $j$ with $p_\ell\le M/4$ satisfies $j\ll p_\ell^2/M$. Such directions number $O(M)$, so summing the harmonic series and charging the larger projections at most $16d/M^2$ proves (5). This proof works also for projections onto perpendicular directions by reindexing.

## 4. A bound for three pieces

Assume each of $X,Y,Z$ satisfies the size and doubling assumptions of §3. They need not be distinct. Count only $y\ne z$ whose perpendicular bisector contains at least two points of $X$. Write $T_\ell$ for the number of triples under consideration with $y-z$ in direction $\ell$. Necessarily $t_X(\ell)\ge2$. By (4) there are $d\ll nK^9$ candidate directions. For each fixed direction,
$$
                         T_\ell\le |X||Y|,                        \tag{6}
$$
since $z$ must be the reflection of $y$ across the line through $x$ perpendicular to $\ell$.

**First bound.** Take $W=Y-Z$, $M=|W|$, $\pi=\pi_{\ell^\perp}$ and $p_\ell=|\pi W|$. For this direction $\pi y=\pi z$, and by the difference inequality and (3),
$$
 |\pi Y\cap\pi Z|\le\frac{|\pi(Y-Y)|\,|\pi(Z-Z)|}{p_\ell}
                  \le\frac{N^2}{s_Y(\ell)s_Z(\ell)p_\ell}.
$$
Each projected value costs at most $s_Ys_Z$ target pairs. Each pair has at most $t_X$ pins because they lie on one perpendicular line. Thus $T_\ell\le N^2 t_X(\ell)/p_\ell$.

**Second bound.** Enlarge $N$ to $nK^6$ for this bound. Assume $U=Y\cup Z$ also satisfies §3 with this $K$. Take $W=X-Y$, $\pi=\pi_\ell$ and $p_\ell=|\pi W|$. The midpoint condition is $2\pi x=\pi(y+z)$. The sets $C=2\cdot\pi X$ and $D=\pi(U+U)$ satisfy $|C-D|\ge p_\ell$ since $2\cdot\pi Y\subseteq D$. We have $|C-C|\le N/t_X$ by (3) and $|D-D|\le N/t_U$ by the same argument. Translating $(U-U)\cap\ell^\perp$ by representatives in $2U-2U$ now fits inside $3U-3U$. Thus $|C\cap D|\le N^2/(t_X t_U p_\ell)$. For each common value there are at most $t_X$ pins. There are at most $s_U$ choices of $y-z$. Together with $\pi(y+z)$ the difference fixes $\pi y$, hence there are at most $t_U$ choices for $y$, each fixing $z$. This proves $T_\ell\le N^2 s_U(\ell)/p_\ell$.

**Summation.** In either bound let $M$ denote the corresponding size of $W$. If $M\ge nK^{50}$ then
$$
                   \sum_\ell T_\ell\ll |X||Y|+n^2K^{-6}.          \tag{7}
$$
Indeed discard the at most 12 directions in (5) and at most one more from (4) for $t_X$ or $s_U$, paying (6). For the rest, (4), (5) and Cauchy–Schwarz give at most
$$
 (nK^6)^2\,(O(nK^9 L))^{1/2}(O(L/M))^{1/2}
        \ll n^2 K^{33/2} L\sqrt{n/M}\ll n^2 K^{-6}.
$$
Here $d\ll nK^9\le M$ up to an absolute constant. In the second bound the list size comes from $t_X\ge2$ even if $s_U=1$. In fact that bound also works without repeated pins when $y\ne z$, by using $s_U\ge2$ instead.

## 5. Summing over the partition

For $X,Y,Z$ from §1, suppose $|X-Y|>nH^{2700}$. If $|Y-Z|\ge nH^{50}$ use the first bound of §4 with $K=H$. Otherwise $U=Y\cup Z\subseteq P$ has
$$
 |U-U|\le4nH^{50}\le H^{53}|U|,
$$
so use the second bound with $K=H^{53}$, since $53\cdot50=2650$. Including the pairs with at most one pin on the bisector, the total for this triple of pieces is
$$
                     \ll |Y||Z|+|X||Y|+n^2 H^{-6}.               \tag{8}
$$

Call $Y$ a neighbor of $X$ if $|X-Y|\le nH^{2700}$. If some $X$ has neighbors of total size at least $n/2$, let $B$ be their union. Any two neighbors $Y,Z$ have
$$
                 |Y-Z|\le |Y-X|\,|X-Z|/|X|\le nH^{5401},
$$
so $|B-B|\le nH^{5403}$. Otherwise retain only arms from $X$ to its nonneighbors, for every $X$. There are at least $n^2/2$ ordered arms, all at positive distance. The sum of squares of their counts at each pin and radius is $O(mn^2)$ by (8), summing over all triples of pieces and adding at most $n^2$ coincidences $y=z$. Cauchy–Schwarz gives $S(P)\gg n^2/m$. This proves (1).

## 6. Consequences for pin counts and arbitrary graphs

For the arithmetic application impose one of the following extra hypotheses on the points under consideration, allowing fixed parameters $d_0,C_0$.

* Up to direct similarity they consist of algebraic integers in a field of degree at most $d_0$, with all conjugates bounded by $n^{C_0}$.
* They lie in at most $\exp(L^{\eta'})$ translates of the integer combinations of $d_0$ arbitrary complex generators with coefficients bounded in magnitude by $n^{C_0}$, for fixed $0<\eta'<1/(4+4C_{\rm p})$.

Assume [finite degree §1](hinge-transfer/star/finite-degree.md) or [arbitrary translates §6](hinge-transfer/star/translated.md) respectively and their dependencies, including the indicated arguments of [Price v1](https://hexagonmath.org/pdf/2612.03581v1) and the proposed pinned estimate of [Zou v1](https://www.proofforum.org/abs/PF:2026.000053) with exponent $C_{\rm p}$. These preprints and the linked arguments have not been independently certified here.

Suppose a fixed positive fraction is partitioned as in §1 with $H=L^{O(1)}$ and $m$ pieces and meets the extra hypothesis. Then
$$
          S(P)\gg\frac{n^2}{m+\sqrt L\,(1+\log L)^C}.               \tag{9}
$$
Apply (1) to the fraction, enlarging $H$ by a fixed factor if needed. In its second case the set $B$ has size comparable with $n$ and log doubling $O(1+\log L)$, so the cited arithmetic bound gives the second denominator term. The bounds on coefficient sizes or conjugates persist with an enlarged fixed exponent on a positive fraction. The strict margin in $\eta'$ persists as well.

Estimate (9) applies afresh to every fixed positive fraction of the partitioned set. If its size is $a$, intersect each piece with that fraction and discard intersections of size less than $a/(2m)$. At least $a/2$ points remain. The surviving intersections have doubling at most a fixed power of $L$ by the original size bounds. Apply (9) on them. In particular, for
$$
 m=O(L^b),\qquad \max(b,1/2)<r,
$$
all but $o(n)$ pins of each such fraction see at least $n/L^r$ radii into it. Otherwise the low pins themselves contradict (9) on a positive fraction.

Consequently under [all bridge trees §4](hinge-transfer/star/all-trees.md) and its additional assumptions, including the dense rooted drawing results, the proposed sharp lower bound for a fixed connected simple graph with $v$ vertices and $k\ge3$ bridges follows whenever
$$
             b<\tfrac12+\frac1{3(k-2)}.
$$
Indeed choose $r$ strictly between $\max(b,1/2)$ and the right side and use the hereditary pin condition just obtained. The count is of labeled edge-length records on injective drawings and is $\gg n^{v-1}/L^{k/2}$. Without the extra arithmetic hypothesis the same argument works for the partitioned positive fraction if the second alternative of (1) is excluded on every fixed positive fraction, for every fixed power of $L$ as doubling bound.

## 7. Application to the radial condition for three bridges

Assume the inputs of [rich motions §§4–7](pin-couplings/rich-motions.md), including the orientation, curve, dense drawing and arithmetic arguments there. The use of §§4 and 7 there concerns only their implications prior to the arithmetic contradiction. On a fixed positive fraction $S$ satisfying either arithmetic hypothesis of §6, suppose
$$
          \sum_{x\in S,r>0} a_r(x)^2\ll n^2 L^{7/3-\epsilon}
$$
for fixed $\epsilon>0$. Here $a_r(x)$ counts targets in $S$ at distance $r$ from $x$, after an allowed symmetric deletion of $O(n^2/L^\gamma)$ ordered pairs for fixed $\gamma>0$. For every fixed connected simple graph with three bridges the proposed lower bound is $\gg n^{v-1}/L^{3/2}$, extending the sufficient exponent $11/6-\epsilon$ in that argument.

For clarity, suppose a sequence violates this bound by a factor tending to zero. Choose
$$
       0<b<5/6,\qquad 3/2+b>7/3-\epsilon,\qquad
       \max(b,1/2)<r_0<5/6 .
$$
The strict saving permits [rich motions §4](pin-couplings/rich-motions.md) with this $b$ for a three-arm star. Its disjoint pieces of size at least $n/(16 L^b)$ and doubling $L^{O(1)}$ cover all but $o(n)$ points of $S$. Thus $m=O(L^b)$, and §6 gives a contradiction.

For three bridges in series the auxiliary path result already suffices. For branching with arbitrary attachments, use [rich motions §7](pin-couplings/rich-motions.md) through its low-multiplicity estimate but **before** its single-piece arithmetic conclusion. On its positive fraction of good roots the low-pin deletion is available for any $r_0$ above. The orientation exponents of §4 there require only $b\le3/2$ and a positive saving below $3/2+b$. For every further fixed positive fraction the small exceptional-motion case again gives a short list and hence a contradiction. The large-motion case on every such fraction gives the same maximal disjoint packing as in §4 there, with a uniform doubling exponent and the original threshold $n/(16L^b)$. Thus a positive fraction is partitioned into $O(L^b)$ pieces as before. Apply §6 with $k=3$. This argument uses no assertion about low radii into points outside the good-root set.

Without either arithmetic hypothesis, the same contradiction up to (1) shows that under this radial condition a violating sequence must have **a fixed positive fraction with polylogarithmic doubling**, subject to the stated graph and incidence inputs. This does not establish the sharp pinned conjecture on arbitrary sets of polylogarithmic doubling.

## 8. Finite verification

[Script](check_block_pins.py) · [Recorded output](block-pins-results.txt)

The script checks both directional bounds, including the projection estimates before replacing the sumsets by powers of $K$. It compares the partitioned triple counts with direct radius counts on six finite configurations, tests the neighbor argument at the attained difference thresholds, and enumerates projection collisions on a $24\times24$ grid. It checks the numerical exponent margins separately. These tests exercise finite steps of the proof. They cannot certify its asymptotic conclusions or the inputs of §§6–7.
