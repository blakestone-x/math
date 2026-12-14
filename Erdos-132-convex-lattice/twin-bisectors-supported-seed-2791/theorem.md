# A starting circle at one million sites, using mixed translations and twin bisectors

Let $P$ consist of $n$ distinct points of the Euclidean plane, with $L$ distinct positive distances. Normalize the two greatest distinct distances to $D>1$ and one. Write $A$ for the diameter endpoints, $B$ for the endpoints of unit pairs not in $A$, $U=A\cup B$, $u=|U|$, $x=u/n$. Let $H$ be the largest population of **all of $U$** on a circle of positive radius.

In each full fan of $d\ge5$ diameter mates of a site ordered along their short arc, mark the mates in positions $3,\ldots,d-2$, one-based. In $B$ mark all sites with exactly one unit neighbor. Use the original set for both tests. Let $C$ be the number of unmarked sites of $U$ divided by $n$, **before** any further trimming. This is the retained fraction of [2759][b2759].

**Theorem 2791.** Suppose $n\ge N=1{,}000{,}000$, $L\le n/2$, and the second distance occurs on more than $n$ unordered pairs. Then $H/n$ is strictly greater than the value in the applicable row.

| $C$ | lower threshold |
|---|---:|
| $[0,.50)$ | .0330 |
| $[.50,.52)$ | .0275 |
| $[.52,.54)$ | .0250 |
| $[.54,.55)$ | .0225 |
| $[.55,.56)$ | .0215 |
| $[.56,1]$ | .0205 |

All terminating decimals are exact. This is a **conditional concentration estimate**, not an unconditional size threshold for [Erdős–Pach #132](https://www.erdosproblems.com/132). We use the structural arguments of [2776][b2776], not its numerical thresholds. We refine its frame bound using [2786][b2786], and distinguish the effects of a physical twin chord on a similarity class and on heavy scalar matches.

## 1. Combined output classes in the frame estimate

The elementary facts of [2776 §1][b2776] hold here: $A,B$ are separately in strictly convex position by their witness disks, so every line contains at most four sites of $U$. The unit bound in subsets gives $x>2/3$, since the unit pairs all lie in $U$. The original mark count of [2758 §1][b2758] also gives
$$
                      x>1-C/2.                                  \tag{1}
$$
Indeed marked diameter mates have no unit neighbor, by the two surviving rays on either side and the at-most-one shared diameter mate with another site. Deleting them and the $\ell$ marked unit leaves loses at most $\ell$ unit pairs, so $n<\ell+3Cn/2$ and $\ell\le u-Cn$. For $C\le.57$, [2758 (2)][b2758] further gives $|B|\ge (1-C)n-2$; there $\ell>.025n\ge2$ suffices, and no two-million-site cutoff is needed.

Consider a family of distinct ordered pairs, or of distinct ordered triples, of anchors in $U$, with distinct entries in each tuple. In one direct congruence class of $t$ tuples let $g_i$ be the direct isometry from tuple $i$ to a fixed ordered template. They are distinct. Suppose at most $d$ have the same rotation angle. For a normalizing anchor count $v$, put $a=t/v$, use any $q\ge H/v$, and define
$$
 f_d(a)=\min\left\{a,\sqrt{\frac{d a}{v}
  +\frac{3a^{3/2}}{2\sqrt v}
  +\sqrt{\frac{a^3}{4v}+\frac{12a^4}{u}}+q^2}\right\}.             \tag{2}
$$
The number of directed matches $z'=g_k^{-1}g_i z$ for pins $z,z'\in U$, counted at most once per $(i,k,z)$, divided by $uv^2$, is at most $a f_d(a)$. This expression is nondecreasing in $a,1/v,1/u,q$ separately.

To see this, define $N_{zk}=\#\{i:g_k^{-1}g_i z\in U\}$. In $\sum_{z,k}N_{zk}^2$ the terms for $i,j$ of the same angle cost at most $udt^2$. For different angles, $g_i g_j^{-1}$ is a nonidentity rotation about some $w$. At each such $w$ put
$$
 r_y=\#\{k:g_k^{-1}w=y\},\quad F_w=\max_y r_y,\quad
 E_w=\sum_y r_y(r_y-1),\quad J_w=\sum_y(r_y-\sqrt t)_+ .
$$
Then $E_w$ counts precisely the ordered pairs with center $w$. We have $F_w\le H$ since the inverse images of any template endpoint other than $w$ under the frames of one fiber are distinct points on a circle of positive radius. As in [2776 §1][b2776],
$$
 \sum_w E_w\le t^2,\qquad E_w\le t^{3/2}+H J_w,\qquad \sum_w J_w\le t .
$$
Indeed different fibers indexed by $(w,y)$ intersect in at most one frame, since two point images fix a direct isometry. For the $k'$ fibers of size greater than $\sqrt t$ with total size $J$, Cauchy–Schwarz on frame loads gives $J^2/t\le J+(k')^2$, hence $J\le t+k'\sqrt t$. The middle bound follows by splitting each $r_y$ at $\sqrt t$ in $\sum r_y^2$.

Fix $w$ and a nonzero relative angle $\theta$ there. For $R_\theta$ rotation about zero define
$$
 W_\theta=\sum_y r_y\,\#\{z\in U:R_\theta z+(I-R_\theta)y\in U\}.
$$
For two terms indexed by different $y$, the translations are different; a common input gives two outputs in $U$ with the prescribed nonzero difference. The uniform translation bound $R_{2,2}\le12$ of [2786][b2786] thus gives by Cauchy–Schwarz
$$
 W_\theta^2/u\le F_w W_\theta+12t^2,\qquad
 W_\theta/u\le G(F_w),\quad G(s)=s/2+\sqrt{s^2/4+12t^2/u}.
$$
Here the input determines either output bijectively in the plane. This combines both output classes without a factor of two. Each pair $i,j$ at that angle costs at most $W_\theta$ in the second moment, taking the input $g_k^{-1}g_j z$; no distinctness of the relative angles is needed.

The slope of $G$ is at most one, so $G(F_w)-G(\sqrt t)\le\min(J_w,H)$. Charge $J_w$ on the first $\min(E_w,t^{3/2})$ units of weight and $H$ on the remaining at most $HJ_w$. Hence
$$
 \frac1u\sum_{z,k}N_{zk}^2
 \le d t^2+\tfrac32 t^{5/2}+\sqrt{t^5/4+12t^6/u}+H^2 t .
$$
Cauchy–Schwarz over the $ut$ choices of $z,k$ and the trivial match cap $ut^2$ prove (2).

## 2. Mixed lists and two facts about physical twins

Suppose $C\ge.57$. Assume toward contradiction $H/n\le h=.0205$. Take the unmarked sites as anchors, omitting a remaining class of size below three if necessary. Write $v$ for the resulting count, so $v\ge Cn-4$. Use **all** $U$ as pins. We record the imports from [2776 §§2–3][b2776] and [2737 §2][b2737] to specify their exact use.

* Choose one fixed witness per pin (a diameter mate in $A$, unit neighbor in $B$), one fixed diameter mate per $A$ anchor, and the two extreme unit witnesses per $B$ anchor. Use exactly [2776 (2)][b2776] as the usability test. Its loss is at most $27u$ incidences: the four rows cost at most $6u,13u,4u,4u$, using at most four surviving mates per original diameter fan and at most two nonleaf $B$ anchors per common unit witness. The $B$ anchors have at least two unit neighbors; no unit-degree restriction on surviving $A$ anchors is used.
* The anchors have a single cyclic order of singleton blocks and disjoint twin blocks by outward normals. At each pin the usable anchors split into two linear lists in forward normal order, increasing and decreasing in distance. The full $+$ cycle expands each twin as inner $Y$ then outer $Z$, the full $-$ cycle as $Z,Y$; they serve the increasing and decreasing lists respectively. A usable twin block is on one side. In either forward list a pair of rays from the pin has positive determinant except for the two members of one twin, where it is negative. These are the protected and twin comparisons of [2776 §2][b2776]; no joint convexity is assumed. They use only the geometric usability tests.
* Count a triple of consecutive positions of a full cycle, including wrap, if read forward in its corresponding list. The incidence loss above gives at least $uv\phi$ occurrences, $\phi=1-160/v$: if $d_X$ anchors are discarded at pin $X$, at least $v-5d_X-4$ survive as triple starts. The profile is the ordered triple of original distance ranks; it determines the sign. At a pin the sum of absolute outer rank spans $j$ over occurrences is at most $4L$. Using weights $(6-j)_+$, squared profile weights sum to at most $2L\sum_{j=2}^5(j-1)(6-j)^2\le50n$. Thus the number of ordered equal-profile matches, including self-pairs, divided by $uv^2$ satisfies
$$
                 \nu\ge x(6\phi-2n/v)^2/50,                       \tag{3}
$$
by Cauchy–Schwarz; $6\phi>2n/v$. Here $v>4$, so the first and third positions of a triple cannot be twins. A fixed ordered tuple occurs at most once at a given pin even across the signs because its middle site has just one side.

In the orientation-preserving twin coordinates of [2737 §2][b2737] the extreme unit witnesses are $T_1=(-s,0)$, $T_2=(s,0)$, and
$$
       Y=(0,b),\quad Z=(0,c),\qquad
       b=\sqrt{1-s^2}>0,\quad c=\sqrt{D^2-s^2}>b,\quad s>0 .
$$
In particular $ZT_1=ZT_2=D$ and $Y\in B$. Write $\delta=c-b$.

**First fact.** Every original site $X\ne Z$ has $XY<XZ$, even without a usability test. Indeed $2s\le D$ implies $c\ge\sqrt3s$, and $c\le1+b$ since $\delta\le1$. Therefore $3(1-b^2)\le(1+b)^2$, so $b\ge1/2$ and $m=(b+c)/2>s$. If $X=(z,y)$ has $y\ge m$, the larger distance to $T_1,T_2$ exceeds one and must be $D$. Both can be $D$ only for $X=Z$ in this half-plane. Otherwise the other is at most one. Adding squares gives $2z^2+2m^2\le c^2+b^2$, hence $|z|\le\delta/2$, whereas subtracting gives $4s|z|\ge D^2-1=2m\delta$, impossible.

Call two ordered triples of the same shape when related by a similarity, either determinant allowed. Among distinct ordered triples with **singleton middle**, at most one through a given middle has any prescribed shape. Indeed the preceding neighbor changes from outer to inner or stays fixed when passing from $+$ to $-$, and the following neighbor changes from inner to outer or stays fixed. By the first fact, one adjacent length weakly decreases, the other weakly increases, and at least one change is strict if the tuples differ. These ordered adjacent lengths cannot have a common scale factor.

**Second fact.** At most two physical twin chords have perpendicular bisector through any one point $O$. For twins indexed by $i$, let $n_i$ be the upward unit vector of that frame and $\theta_i=\arccos b_i$. The closed arc of radius $\theta_i$ about $n_i$ consists of strictly exposing normals of $Y_i$ among $B$, since each is a positive multiple of a nonnegative combination of the two end normals. These arcs are disjoint. Also
$$
 \delta_i b_i\le D-1\le\delta_i,
$$
because $\delta_i=(D^2-1)/(c_i+b_i)$, $c_i\ge D b_i$ and $c_i+b_i\le D+1$.

For chords with bisector through $O$, $n_i\cdot(Y_i-O)=-\delta_i/2$. Testing any fixed member of $B$ in these supporting half-planes shows the normals lie in one open semicircle. For $i$ preceding $j$ there, their counterclockwise separation satisfies $\theta_i+\theta_j<\gamma<\pi$, so $\delta_i\cos\gamma<\delta_j$ and $\delta_j\cos\gamma<\delta_i$. Write $Y_i-O=-\delta_i n_i/2+p_i n_i^\perp$ with counterclockwise perpendicular. Then
$$
          -\delta_i\cos\gamma/2+p_i\sin\gamma
                =n_j\cdot(Y_i-O)<-\delta_j/2,
$$
forcing $p_i<0$; reversing roles gives $p_j>0$. There can be no middle normal among three.

## 3. Scalar costs and the mixed comparison

Take $\alpha=5/2$, $b_4=\alpha/(\alpha^2-4)$, $r=hn/u$, $r_0=\alpha/\sqrt u$; thus $8<\alpha\sqrt u\le hn$. Group the two signs by actual ordered tuples. We use [2776 §3][b2776] as follows:

* Congruent matches force a direct correspondence of pins because of the positive determinant for the first and last rays. In any such match both triples have the same twin slots by the adjacent determinant test.
* For noncongruent triples with at least one collinear, at most eight matches are possible by the two affine difference equations and the four-point line bound. For noncollinear triples those equations give an invertible affine pin map with linear part $K$. All nonscalar cases ($K^{\mathsf T}K$ nonscalar) with more than $\alpha\sqrt u$ matches together cost at most $16\alpha^2 b_4^2u^2$ before normalization. This is the conic-package bound there: for $\alpha>2$, heavy conics have total incidences at most $\alpha b_4u$ and number at most $b_4\sqrt u$, with at most four packages per ordered heavy pin-conic pair and likewise for heavy anchor-conic pairs. Both signs together are used for the threshold, and their charges are included. This argument uses only the line and pin/tuple uniqueness bounds and $\alpha\sqrt u>8$, not the former numerical value of $\alpha$ or $N$.
* For the remaining scalar cases the triples have the same shape. Indeed the anchor map in the two affine equations has linear part $K^{-\mathsf T}$. Take the respective circumcenters as origins and write the target anchors as $\lambda Q a_i$ for source anchors $a_i$, with $Q$ orthogonal and $\lambda>0$, $\lambda\ne1$. The pin equations give $X=\lambda Q^{\mathsf T}X'$ by subtraction, and then $|X|=\lambda R$ and $|X'|=R$ where $R$ is the source circumradius. Thus the source pins are on a circle about the source circumcenter of radius **the target circumradius**, and conversely. There are at most $H$ matches per tuple pair, across both signs.

Here is a smaller aggregate scalar charge whenever a twin is present. Fix the sign, the choice of which side of the ordered comparison to treat as source, a twin slot on that side (first two or last two positions), and the opposite triple. For scalar noncongruent matches the source pins lie on circles of the same positive radius fixed by the opposite triple. Each center supports at most two source triples: the center is on the bisector of the twin in the chosen slot, and that physical twin fixes the triple in the specified cycle and slot. This uses the second fact in §2. For the populations $h_i$ of $U$ on distinct circles here,
$$
                        \sum_i(h_i-\alpha\sqrt u)_+\le u.
$$
Indeed if $l$ of them exceed that threshold with total population $J$, distinct circles meet in at most two points and $J^2/u\le J+2l^2$, whence $J\le u+l\sqrt{2u}$. Thus after paying $\alpha\sqrt u$ per ordered tuple pair, there is at most $2u$ excess for the fixed choices. With two signs, two sides, two slots and $v$ opposite triples per sign this costs at most $16uv$ globally. This is an upper bound even with duplicate assignments; only excess, not the baseline charge, needs this enumeration.

### Summing the classes

Let $T$ be the number of physical twin blocks. Put
$$
                 \tau=T/v,\qquad S=1-2\tau,\qquad M=\min(1,2S).
$$
In each full cycle there are $\tau v$ triples with a twin in the first two positions, $\tau v$ in the last two, and $Sv$ ordinary triples with singleton middle. In (2) take $d=12$, $q=hn/v$, and write $f=f_{12}$. At a fixed frame angle in a direct class, the displacement of the first two entries is fixed and nonzero; [2786][b2786] permits at most twelve occurrences in $U$, and the displacement and first position then fix all entries of the tuple.

1. **Two ordinary triples.** Their geometric union over the signs has at most $Mv$ distinct tuples, since a change at a singleton middle requires a neighboring twin, affecting at most $2T$ middles. Each ordered shape has at most $Sv$ tuples by the first fact in §2. For a fixed source direct class of mass $a$ (size divided by $v$), let $s$ be the mass of its shape, $m$ the mass of the whole ordinary union. Its own class costs at most $a f(a)$ by (2). Other classes of that shape cost at most $ar(s-a)$ and other shapes at most $ar_0(m-s)$, outside the global nonscalar charge. Indeed only scalar noncongruent comparisons can need more than $\alpha\sqrt u$ there, and only within the shape. Since $r\ge r_0$, $a\le s\le S$, $m\le M$, summing gives the normalized bound
$$
       O=M\left[rS+r_0(M-S)+
                     \max_{0\le a\le S}\{f(a)-r a\}\right].        \tag{4}
$$

2. **Same twin slot.** Use the physical twin chords, ordered inner to outer and grouped by length. Equal-length chord matches force the direct pin correspondence by the negative determinant in list order; reversing both directions leaves the correspondence unchanged. For fixed chords and a source pin there are at most two matches, one per slot over both signs, since a usable pair has just one side and the target pin is forced. For different lengths the triples are noncongruent; pay the baseline $\alpha\sqrt u$ for each of two signs times two slots, outside the two global charges. As in [2776 (6)][b2776], the resulting bound is
$$
       V=2\tau\left[2r_0\tau+
                     \max_{0\le a\le\tau}\{f(a)-2r_0a\}\right].    \tag{5}
$$
Indeed each length class of mass $a$ costs at most $2a f(a)$ internally and $4r_0a(\tau-a)$ going to other lengths.

3. **Different slot types**, including ordinary versus twin. These comparisons are noncongruent. Only same-sign matches are possible by rank monotonicity. Paying $\alpha\sqrt u$ per tuple pair in each sign costs at most $2r_0(1-S^2-2\tau^2)$ outside the global charges.

Combining gives
$$
 \nu\le O+V+2r_0(1-S^2-2\tau^2)
            +16/v+16\alpha^2 b_4^2u/v^2 .                       \tag{6}
$$

### Exact mixed check

For each closed $C$ interval below let $b$ be its lower endpoint minus $.00001$, so $v\ge nb$. The displayed lower bound $X$ for $x$ uses (1) and $x>2/3$.

| $C$ | $X$ |
|---|---:|
| $[.57,.58]$ | .71 |
| $[.58,.60]$ | .70 |
| $[.60,.65]$ | .675 |
| $[.65,1]$ | $2/3$ |

In (3) use $x=X$, $v=Nb$ in $\phi$, $n/v\le1/b$. In (2), (4)–(6) use $u=NX$, $v=Nb$, $q=h/b$, $r=h/X$, $r_0=\alpha/\sqrt{NX}$ except bound $u/v^2$ separately by $1/(Nb^2)$. These weaken the comparison by monotonicity: for (4), the inner expression at fixed $a$ is $f(a)+r(S-a)+r_0(M-S)$, and the maximum is nondecreasing in $S$ for fixed $M$ since $r\ge r_0$. The expression in (5) uses $2r_0(\tau-a)$ similarly.

The checker takes a $1/2048$ grid in $a,\tau$, rounding each maximum by prefix maxima with the right endpoint for $f$ and left endpoint for the subtracted multiple of $a$. In each $\tau$ box use largest $M,S$ in (4), largest $\tau$ in (5), and smallest $S,\tau$ in the third term of (6). The 4,096 boxes give the lower bound in (3) greater than (6) by more than $1/10000$. This contradicts $H/n\le.0205$ throughout $C\ge.57$.

## 4. One-polygon comparison for smaller retained pools

We prove each implication $C\le c_0\Rightarrow H/n>h$ below.

| $c_0$ | $h$ | $R$ |
|---:|---:|---:|
| .50 | .0330 | .0730 |
| .52 | .0275 | .0740 |
| .54 | .0250 | .0740 |
| .55 | .0225 | .0750 |
| .56 | .0215 | .0760 |
| .57 | .0205 | .0765 |

Take **all** $v=|B|$ original $B$ anchors and all $u$ supported pins. Write $b=v/n$. Now $b\ge 1-c_0-2/n>.42$ and $x>1-c_0/2$. Use the one-polygon argument [2776 §5][b2776], [2758 §§2,4][b2758], with $k=6$ and the new frame bound (2). More precisely, take ordered consecutive edges of the full counterclockwise $B$ polygon appearing forward in one of the two monotone lists at each pin, using the single-witness exclusions [2758 (3)][b2758]. Write $\nu$ here for the number of ordered equal-rank-profile matches of these edges divided by $uv^2$. The original incidence loss is at most $76u+2H(3u-2n)$, and the total rank gap is at most $2L$ per pin. The weighted count with gap weights $(6-j)_+$ gives
$$
 \frac{\nu}{x}\ge\frac{(6\phi-1/b)^2}{55},\qquad
 \phi=1-\frac{76}{v}-\frac{2(H/n)}b(3-2/x),                     \tag{7}
$$
when the parenthesis is positive. This is [2776 (8)][b2776] with $\sum_{i=1}^5 i^2=55$.

Write $a_i$ for the edge length-class masses (fractions of $v$), $W=\sum_i a_i^2$. Within each class the orientation forces direct pin correspondence; all edge directions are distinct in a strictly convex polygon, so (2) applies with $d=1$ and $q=H/v$. For different classes use the unchanged [2758 (10)][b2758]. With
$$
 \begin{aligned}
 \alpha&=12/5,\quad T=450,\quad b_p=\alpha/(\alpha^2-p)\quad(p=2,4),\\
 c&=\frac{x}{b}\left(\frac1T+\frac1v\right),\qquad
 \beta=\frac{1+T/v}{b}\left(\alpha\sqrt{x/n}+\frac{4T}{3n}\right),\\
 R_0&=\alpha b_2^2\sqrt{x/n}\left(\frac2b+\frac{b_2^2x}{b^2}\right)
                      +\frac{4\alpha^2 b_4^2 x}{nb^2},
 \end{aligned}
$$
this yields
$$
 \nu\le\sum_i a_i f_1(a_i)+c+\sqrt{c^2+\beta(1-W)}
                              +(1-W)H/u+R_0 .                   \tag{8}
$$
The imported unequal-edge argument uses two strictly convex output classes, $\alpha>2$, $\alpha\sqrt u>8$ and a single polygon of full-cycle edges. Its popular-transition deletions cost at most $(1-W)H/u+R_0$, and its remaining normalized mass $m$ satisfies $m^2\le2cm+\beta(1-W)$ by the unwrapped interval argument. None of these estimates assumes the old numerical cutoff.

Suppose $H/n\le h$. For comparison replace $n$ by $N$, $b$ by $1-c_0-2/N$, $H/n$ by $h$ throughout (7)–(8), with $u=nx,\ v=nb$. This reduces the lower parenthesis and increases the upper estimate weakly. As in [2776 §5][b2776], compare **after dividing by $x$**. On $[1-c_0/2,1]$ the lower parenthesis decreases, and the upper estimate divided by $x$ is nonincreasing for each fixed mass vector. Indeed $f_1$ decreases weakly with $x$, $c/x$ is constant, $\beta/x^2$ decreases, and the nonconstant part of $R_0/x$ is proportional to $2/(b\sqrt x)+b_2^2\sqrt x/b^2$, decreasing because $b_2^2 x<2b$.

Take 64 equal closed $x$ subintervals, right endpoints for (7) and left for (8). Only **after** this reduction apply $\sqrt y\le R/2+y/(2R)$ at the upper-bound evaluation point. Since $\sum a_i=1$, the right side of (8) is bounded above by
$$
 c+R_0+R/2+\max_{0\le a\le1}
 \left\{ f_1(a)+(1-a)h/x+\frac{c^2+\beta(1-a)}{2R}\right\}.        \tag{9}
$$
Bisect the $a$ interval, using right endpoints in $f_1$ and left endpoints in $1-a$. On all 1,490 terminal boxes the checker verifies positive lower parenthesis and a gap greater than $1/10000$ between the lower bound in (7) and (9) divided by $x$. This gives all six implications. Together with §3 they cover the stated table including each breakpoint.

**Reproduction.** Run `python3 -IB verify.py` and compare [replay.txt](replay.txt). The checks use rational arithmetic and integer square root, rounding each square root in an upper estimate strictly upward to the next multiple of $10^{-12}$. They fail if any required comparison is unresolved. [Antecedent hashes](antecedents.sha256) refer to the following immutable public files.

[b2737]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[b2758]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/b-cycle-angle-energy-2758/theorem.md
[b2759]: https://github.com/blakestone-x/math/blob/96455501efe13d3b652d894279d28e8b2d69e7b9/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
[b2776]: https://github.com/blakestone-x/math/blob/c22054df83ecc8c34a8bed2d4c341b8e38449a4a/Erdos-132-convex-lattice/mixed-triple-profiles-2776/theorem.md
[b2786]: https://github.com/blakestone-x/math/blob/8ade9cda80bb7bd18a7810a860e503650d94e6cd/Erdos-132-convex-lattice/top-rank-translation-multiplicity-2786/theorem.md
