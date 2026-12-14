# A symmetric two-list terminal for 1,500,000 sites

**Conditional theorem (2777).** Let $P$ be a set of $n\ge N=1{,}500{,}000$ distinct planar points. Normalize the second-largest positive distance to one and write $D>1$ for the diameter. Write $A$ for all diameter endpoints, $U$ for all endpoints at distance $D$ or one, and $B=U\setminus A$. Let $H$ be the largest number of sites of $U$ on a positive-radius circle.

In every full diameter fan of size $d\ge5$ mark the mates in angular positions $3,\ldots,d-2$ on its short arc, counting from one. Also mark every site of $B$ with exactly one unit neighbor. Let $c$ be the number of unmarked sites of $U$ divided by $n$. If $H/n$ is **at least** the entry in the applicable row, then two distinct positive distances in $P$ each occur on at most $n$ unordered pairs.

| Retained fraction $c$ | Required $H/n$ |
|---|---:|
| $[.615,1]$ | .0125 |
| $[.610,.615)$ | .0142 |
| $[.606,.610)$ | .0157 |
| $[.600,.606)$ | .0162 |
| $[.590,.600)$ | .0173 |
| $[.580,.590)$ | .0181 |
| $[.570,.580)$ | .019 |
| $[.560,.570)$ | .020 |
| $[.550,.560)$ | .0215 |
| $[.540,.550)$ | .025 |
| $[0,.540)$ | .0275 |

All decimals are exact. $H$ uses the original $U$ before marking; all distances, multiplicities and degrees are measured in $P$. This is a terminal implication for [Erdős–Pach #132](https://www.erdosproblems.com/132), **not** an existence proof for the starting circle. No seed assertion is used.

The new step is a symmetric lag test for pins of **different** radii: both sides may use two mixed lists. The obstacle is that two collinear anchor pairs can produce coincident lines even with distinct radius tags. Restricted convex orders bound problematic nonpartner transitions, and matched groups of internal twins pay a separate angular charge. At low retained density we also recover a larger standard pool. The underlying geometry and unrounded counting estimates are from [2737][T] and [2759, corrected version][P], not their larger-$n$ conclusions. We give the changed arguments, constants and exact certificate below.

## 1. Anchor pools

Assume failure. As in [2759 §1][P], the diameter has multiplicity at most $n$, so every other distance has multiplicity greater than $n$ and the number of positive lengths satisfies $L\le n/2$. The unit pairs in any subset number at most $3/2$ times its size, using [Vesztergombi][V] if the unit distance is second there. Diameter mates lie on a short arc of width at most $\pi/3$; only the two extremes, or the sole mate, can witness another site. A witness of $X$ means a diameter mate for $X\in A$ and a unit neighbor for $X\in B$. Marked diameter mates have no unit neighbor. Among $B$ sites with the same unit witness at most two have another unit neighbor. These are the fan facts of [2737 §1][T]. Writing $i,j$ for the fractions marked in $A,B$ and $g=|U|/n$, unit-edge deletion gives
$$
        1<3c/2+j,\qquad g=c+i+j>1-c/2+i.                      \tag{1}
$$

Choose a center $O$ attaining $H$. Let $x_1=H/n\ge x_2\ge\cdots$ list the fractions of $U$ at each positive radius about $O$, with denominator $n$. Resolve ties arbitrarily; append zeros. By [2483][C] every other center has at most $\rho n$ supported sites on any one circle, for $\rho=.03001$: this is automatic if $H\le\rho n$ and otherwise follows since
$$
 2+(162 L^2)^{1/3}\le2+(40.5 n^2)^{1/3}<\rho n.
$$

Use the pools and incidence tests of [2759 §2][P]. For precision, supported pins $X$ have one fixed witness $P_X$. The standard anchor pool starts with $U$, with one witness per anchor. The mixed pool starts with the unmarked sites; its $B$ anchors use both end witnesses among their unit neighbors. Remove $O$ as an anchor and omit any class of fewer than three anchors when necessary, costing at most five sites in total. Other anchor restrictions are given below. Witnesses need not be retained sites. For an anchor $Y$ discard the incidence with $X$ if, for **any** of its chosen witnesses $w$, one of these occurs:
$$
\begin{array}{ll}
 X=Y\text{ or }XY\ge1,\\
 P_X w=D & (X\in B\text{ or }Y\in B),\\
 P_X Y=D & (X\in B),\\
 Xw=D & (Y\in B).
\end{array}                                                     \tag{2}
$$
Here $XY$ denotes distance. Call other incidences usable.

For a prefix of $s$ pin shells put $v=\sum_{i\le s}x_i$, $y=x_{s+1}$. Exclude these shells from the anchors. Write $u=\xi n$ for the common anchor population after restrictions, **before** (2). In each case we use $\xi\ge C-v$.

* For mixed anchors we may take $C=c_0-.00001$ at a positive lower endpoint $c_0\le c$. Each unit witness has at most two mixed $B$ anchors, and each diameter fan has at most four mixed $A$ anchors. As in [2759 §2][P], (2) loses at most $6n$ incidences from its first row and at most $21$ per pin otherwise.
* For standard anchors, if $O$ is a site remove all anchors assigned to extreme diameter mates of $O$. Let $a,b$ be the fractions so removed from $A,B$, let $d$ be the fraction of all diameter mates of $O$, and $f$ the fraction of $B$ assigned to $O$. Take them all zero if $O$ is not a site. Then $b\le2\rho$. Before prefix exclusions the retained fraction $\xi_{\rm full}$ satisfies
$$
 \xi_{\rm full}\ge 2/3-2b/3+d+f/3-30/n\ge .6265+d+f/3.        \tag{3}
$$
This is the unrounded standard refund of [2759 §2][P]: among the $an$ and $dn$ groups at most eight and four sites respectively may not be unit isolates, with overlap at most two by circle intersections. Among the disjoint $bn$ and $fn$ groups at most four and two sites respectively may not be unit leaves. Deleting isolates and leaves gives $g>2/3$ plus the isolated fraction and one third of the leaf fraction. Subtract $a+b$ and allow the five further losses.

  When $O$ is a site, if the prefix includes exactly one of the two radii $1,D$, exclude the other radius too. This costs at most $dn$: if the extra radius is one, the selected diameter radius is no smaller in population, including at ties. Consequently $C=.6265$ works for every standard prefix. Now the count in [2759 §2][P] gives at most $(18s+8)n$ discarded incidences.

  **Low-density refund.** In fact $a+d\le i+14/n$. In each of the at most two diameter fans giving $a$ all but at most four sites were marked in the original full fan; the $d$ group contributes at most four unmarked sites too. Their overlap is at most two as above. Thus, using (1), after charging the whole extra radius one still has
$$
 \xi\ge g-a-b-d-5/n-v>1-c/2-2\rho-30/n-v.
$$
In particular take $C=.6699$ for $c\le.54$ and $C=.6649$ for $c\le.55$.

## 2. Two mixed lists on each side

We record the order input of [2737 §2][T], with the precise applicability explained in [2759 §3][P]. In the standard pool each of $A,B$ is strictly convex in its own order. For a pin, its usable anchors form at most four strictly increasing distance lists, two angular halves per class. The mixed pool instead has two increasing lists in a single cyclic order of blocks. Each block is either a singleton or a twin consisting of an inner $B$ site $Y$ and an outer $A$ site $Z$ at diameter distance from **both** end witnesses of $Y$. This exceptional relation is a matching. In an ascending half-list the intact twin is always read $Y$ then $Z$; its two contracted ranks coincide only for accounting, never in distance. In each half-list the blocks form a subsequence of the cyclic block order or its reverse, with no repetition of blocks. The total contracted span of both lists is at most $u$.

For any nonpartner pair, an end witness of a $B$ site can be chosen whose disk contains the other site. If a selection contains at most one site per block and the chosen $B$ end disks cover all selected $A$ sites, the selected points are strictly exposed in their union and their cyclic order agrees with their restricted block order. Indeed the $A$ normals expose globally, and the chosen $B$ normals then expose throughout the selection; the relative order of the normal directions agrees by the protecting-end comparison of [2759 §3][P]. No convexity of the full block order is assumed.

Call a match of two usable incidences of equal length **ordinary** if their unordered (pin radius, anchor radius) tags differ, counting repetitions. For fixed pins and one pair of half-lists the ordinary matches are an ordered partial matching, by strict monotonicity. Join each to its successor in this matching.

### Nonpartner collinear transitions

On one side of such a matching at most 102 transitions **between different blocks** join anchors collinear with $O$. To see this, keep only those transitions. The projected matched sequence on that side uses each block in a single run of one or two entries. Between different blocks, the transitions are edges of the path of runs. Greedily select transitions sharing no block, losing a factor at most three: each selection removes itself and at most its two neighbors. Choose for every $B$ endpoint an end witness protecting its opposite endpoint on that transition. Each such end can miss at most four other selected $A$ sites, because all misses are diameter mates of the end witness and the original mixed fan cap was four. Declare a conflict when one transition's chosen end misses an $A$ endpoint of the other. Each transition generates at most eight outgoing conflicts, so every induced conflict graph has average degree at most 16. Repeatedly retain a vertex of degree at most 16 and remove its closed neighborhood, keeping a fraction at least $1/17$.

The surviving endpoints now satisfy the protected-selection property above. Each surviving transition joined consecutive **matched** entries in that half-list; after taking only the surviving endpoints no other selected block lies between them along that traversal. Hence each is a consecutive side in the restricted convex order. This is where the use of a single ordered matching matters: the transition need not have been a side in the full order. At most two supporting lines of a strictly convex polygon through $O$ can be side lines, by the tangent rays from an exterior point or the elementary interior and boundary cases. With fewer than three surviving endpoints the bound is immediate. Thus $3\cdot17\cdot2=102$ suffices on each side.

### Symmetric lag charge

Take positive pin shells $i,j$ and choose a positive integer lag $T\ge2$. For two mixed lists on each side, omit a transition whenever either projection is collinear with $O$ **between different blocks**. For each pin pair the four list pairs lose at most $4(1+2\cdot102)=820$ matches including final matches. Give each remaining transition the weight $(1-j_1/T-j_2/T)_+$, with $j_1,j_2$ its two contracted rank gaps; total gap loss is at most $4u/T$, by telescoping once per opposed list. We use the summation of [2737 §3, (6)][T]: in each gap coordinate the normalized unordered-pair counts against a decreasing convex tent are bounded by masses $1/2,1/2,1,1,\ldots$ at $0,1,2,\ldots$. This follows by contracting each twin to its midpoint, using convexity between different blocks and charging at most $u/2$ changes from gap one to gap zero within twins. Summing the two-coordinate tent gives
$$
    D_T=(T-1)(T-2)/6+(T-1)/T.
$$

For each of two correspondences of a fixed pair of unordered anchor pairs there are at most four pin pairs, **apart from coincident supporting lines of two segment images**. Indeed the two squared distances trace a translated linear image of a circle, an injectively parametrized ellipse or a segment with at most two preimages per point. Distinct ellipses have at most four intersections by restricting a quadratic to a circle. Coincident ellipses would have equal first-coordinate extrema, forcing identical radius tags, contrary to ordinariness. A line meets an ellipse in at most two points, and distinct lines have at most one intersection. A fixed correspondence and pin pair gives at most one transition since the matched lengths are distinct and ordered. Thus the discrete weighted count is at most $8u^2D_T$.

After omission, two segment images can occur together only for two internal twins. In the forced order write the two anchor vectors as $a,\alpha a$ and $a',\alpha'a'$ from $O$, with $\alpha,\alpha'\notin\{0,1\}$. The first supporting line in squared-distance coordinates has slope $\alpha$ and intercept $(1-\alpha)(R_i^2-\alpha|a|^2)$, for pin radius $R_i$. Coincident lines require
$$
       \alpha'=\alpha,\qquad R_i^2-R_j^2=\alpha(|a|^2-|a'|^2).    \tag{4}
$$
For equal shells this would violate ordinariness. For unequal shells group internal collinear twins by $(\alpha,|a|)$. Equation (4) gives a partial one-to-one matching of groups. Both first-coordinate tags differ because the pin shells differ and no anchor shell is a pin shell.

For groups of sizes $bn,dn$ paired in (4), the distinct-tag inequality [2759 §4, (8)][P] bounds the number of matching first-coordinate pairs divided by $n^3$ by
$$
               20bd/n+(144/n)^{1/3}(x_i x_j b d)^{2/3}.         \tag{5}
$$
Indeed apply that estimate with pin-shell subsets as the two target sets and group starts as the other two sets, then multiply by $x_ix_jbd$. Each start specifies its entire internal twin; weighting the transition by at most one is safe. If there are $\theta u$ twins, then $0\le\theta\le1/2$, each $b,d\le y$, and
$$
 \sum bd\le y\theta\xi,\qquad
 \sum (bd)^{2/3}\le y^{1/3}\sum\sqrt{bd}\le y^{1/3}\theta\xi .
$$
These sums are per ordered shell pair. This pays for all segment coincidences; one cannot treat (4) as impossible at unequal radii.

## 3. Necessary polynomial tests

Sample pins independently with multiplier $a_1=1+(w-1)h/x_1$ on shell 1, $a_i=1$ on shells $2,\ldots,s$, and no others, where $w\ge1$ and $0<h\le x_1$. The sampling probability per site is $a_i/(mn)$, with
$$
 m=v+(w-1)h,\qquad \sum_{i\le s}a_i^2 x_i\le q=v+(w^2-1)h.
$$
Let $\lambda n$ be the average number of usable anchors and $\mathcal E$ the expected number of matches between two independent pins. As in [2759 §3][P],
$$
 \lambda^2\le\mathcal E/(2n),\qquad
 \lambda\ge\xi-E/(nm),\quad
 E=\begin{cases}
  6w+21m&\text{mixed},\\ w(18s+8)&\text{standard}.
 \end{cases}                                                    \tag{6}
$$
The first inequality is Cauchy–Schwarz on the $L\le n/2$ length masses. The nonordinary part of $\mathcal E/(2n)$ is at most $\xi yq/m^2$: pin shells must agree and so must anchor shells; given a first incidence, at most $yn$ second anchors and then two second pins qualify.

Use one of two modes:
* Mode 0: $w=1$, $X=B_0=v/s$.
* Mode 1: $s\ge2$, $v\le sh$, $X=h$, $B_0=(v-h)/(s-1)$.

For $y\le Y$, define $G=0$ for the standard pool or $s=1$. Otherwise take positive $l_1,l_2$ and put
$$
 \begin{aligned}
 U_j(P)&=(2l_j P+144Y/(N l_j^2))/3,\\
 G&=(s-1)(2w U_1(X B_0)+(s-2)U_2(B_0^2))/2
                +10Y(s-1)(2w+s-2)/N .
 \end{aligned}
$$
In the mixed pool (5) summed with multipliers and divided by $2m^2$ contributes at most $\xi\theta G/m^2$ to the normalized match estimate. To see the fractional-power step, the sum of $a_i a_j(x_i x_j)^{2/3}$ over $i\ne j$ is at most
$$
 (s-1)\big(2w(X B_0)^{2/3}+(s-2)(B_0^2)^{2/3}\big)
$$
by the two-mode argument of [2759 §4, following (9)][P]: at fixed $x_1$ equalize the other masses by concavity of the sum of $2/3$ powers and convexity of the sum of $4/3$ powers. The unweighted part is maximized by equalizing all masses in mode 0; in mode 1 it is nonincreasing as $x_1$ grows above $h\ge v/s$, as is the extra term proportional to $x_1^{-1/3}((v-x_1)/(s-1))^{2/3}$. Then use $(144Y/N)^{1/3}P^{2/3}\le U_j(P)$.

### Lag test

For mixed anchors set $\eta=1$, $D_T$ as in §2; for standard ones use the unmodified [2737 §3][T] with $\eta=2$, $D_T=(T-1)(T-2)/6$. Put $e=410$ when mixed and $s\ge2$, and $e=40$ otherwise: the latter cases are precisely the old standard or equal-shell lag estimates. Use integer lags $t\ge u_0\ge r\ge2$ respectively for both indices 1, exactly one index 1, and neither. Write
$$
 R=\frac4N\big(w^2D_t+2w(s-1)D_{u_0}+(s-1)^2D_r\big).
$$
In mode 0 require $t=u_0=r$ and put $J=v^2/t$. In mode 1 put
$$
 J=(wh)^2/t+2wh(v-h)/u_0+(v-h)^2/r.
$$
The upper bound on $\mathcal E/(2n)$ is
$$
  e/N+\frac{\xi yq+2\eta\xi J+\xi^2 R+\xi G/2}{m^2}.
$$
Indeed the discrete count in §2 cancels the two pin populations after weighting, and the final-match and omission debit is $820/(2n)$ in the new estimate. For the gap terms moving mass from the others to shell 1 does not increase the quadratic form since $1/t\le1/u_0\le1/r$; its mass is at least $wh$. Use $\theta\le1/2$. Padded shells are harmless because all discrete bounds added for them are nonnegative, with no sampling on an empty shell.

For $z=C-v>0$ and $m^2>R$ this yields the necessary test
$$
       \big((m^2-R)z-2mE/N-qY-2\eta J-G/2\big)z-e m^2/N\le0 .    \tag{7}
$$
In fact $\lambda^2\ge\xi^2-2\xi E/(nm)$, and $(m^2-R)\xi-em^2/(N\xi)$ is increasing for $\xi\ge z$.

### Adjacent profile test

For mixed $s\ge2$ take an integer $T\ge2$ and
$$
 K(z)=T(zm-(12w+146m)/N)-m,\qquad B_T=(T-1)T(2T-1)/6.
$$
For $K(z)>0$ it is necessary that
$$
 K(z)^2-zB_T qY-4z^2 B_T(w+s-1)^2 F(\theta)/N-zB_T G\theta\le0,   \tag{8}
$$
where $F(\theta)=1+4\theta-17\theta^2/2$ on $[0,1/3]$, $(2-\theta)^2/2$ on $[1/3,1/2]$.

This uses [2759 §4, (7)–(10)][P] for actual adjacent slots in the mixed anchor order, **not** the arbitrary transitions of §2. The same derivation permits 146 in place of the previous conservative 250: the weighted edge count is at least $n^2\xi m-2n(6w+21m)-104nm$ by two losses per unusable incidence plus 102 marked boundaries and two cuts per pin. Rank gaps sum to at most $2L\le n$ per pin; the positive tent and Cauchy–Schwarz give the lower side with this $K$. The upper side uses the same discrete correspondences, equal-shell charges and distinct-tag estimate as in [2759 §4][P], with $N$ replacing the old lower population bound. The geometric input requires at least three blocks, ensured by $\xi\ge z>.2$ in the mixed tests. Dividing the profile estimates by $\xi$ first permits replacement of $\xi$ by $z$ as there.

## 4. Prefix and tail certificates

The chains below list $C$, cap and population entries in units of $10^{-5}$. The positive keys indicate the mixed row at lower endpoint $\mathrm{key}/1000$. The other rows are standard.

| Key | $C$ | cap | chain |
|---:|---:|---:|---|
| 615 | 61499 | 3400 | 1250, 1590, 1932, 2269, 2602, 2928, 3264, 3752, 4471, 9102, * |
| 610 | 60999 | 3400 | 1420, 1833, 2268, 2713, 3156, 3586, 4018, 4986, 6939, * |
| 606 | 60599 | 3400 | 1570, 2049, 2577, 3144, 3740, 4362, 5033, 5781, * |
| 600 | 59999 | 3400 | 1620, 2114, 2660, 3252, 3895, 4602, 5405, 6411, * |
| 590 | 58999 | 3400 | 1730, 2261, 2859, 3526, 4278, 5144, * |
| 580 | 57999 | 3400 | 1810, 2362, 2984, 3680, 4457, 5372, * |
| 570 | 56999 | 3400 | 1900, 2477, 3130, 3860, 4689, 5714, * |
| 560 | 55999 | 3400 | 2000, 2604, 3289, 4063, 4946, 6001, * |
| 550 | 54999 | 3400 | 2150, 2801, 3549, 4406, 5419, 6755, * |
| 540 | 53999 | 2850 | 2500, 3278, 4212, 5365, 6936, 11068, * |
| -1 | 66990 | — | 2750, 3611, 4611, 5768, 7183, 24000 |
| -2 | 66490 | — | 2850, 3748, 4805, 6056, 7735, 24000 |
| 0 | 62650 | — | 3400, 4460, 5727, 7248, 9210, 24000 |

Use $h$ equal to the initial population entry after rescaling. A transition $a\to b$ in position $s$ forces the first $s+1$ populations to sum to more than $b$ when the first $s$ sum to at least $a$. Indeed otherwise $a\le v\le b$ and
$$
 Y(v)=\min\{v/s,\ (v-h)/(s-1)\text{ if }s>1,\ b-v\}
$$
bounds $y$ from above, and the tests exclude this entire interval. For a star, assume $x_1$ is at most the cap and take $a\le v\le s\cdot\mathrm{cap}$, dropping the last affine form from $Y$. The tests exclude this too, forcing $x_1$ above the cap.

Thus for $c\ge.55$ the applicable mixed row gives $x_1>.034$ and then key 0 applies. For $.54\le c<.55$ key 540 gives $x_1>.0285$, then key $-2$ applies. For $c<.54$ use key $-1$ directly with the assumed $x_1\ge.0275$. All routes give
$$
                       \sum_{i\le6}x_i>.24.                    \tag{9}
$$

Here and below the finite certificate is [verify.py](verify.py), evaluated entirely over the rationals. The method is the Bernstein test of [2759 §5][P]. Split at every interior intersection of the displayed affine forms, including $sh$ if interior. On each resulting piece take witnesses in order; depth $d$ uses the next $2^{-d}$ of the **entire piece**. Exact coverage is checked, with both endpoints included. Each depth is followed by seven integers:
$$
                  (\pm 10w,t,u_0,r,\mathrm{mode},10^4l_1,10^4l_2).
$$
The positive sign uses (7); negative uses (8) with $T=t$ and unused $u_0=r=0$. Unused Young parameters are also zero. All auxiliary domain and positivity conditions follow from the endpoints, as $m$ increases and $K(C-v)$ is concave. The left sides are polynomials in $v$ of degree at most four. On each subinterval substitute $v=a'+(b'-a')t'$ and recover the degree-four Bernstein coefficients by exact interpolation at $t'=0,1/4,1/2,3/4,1$, checking all five identities.

Each coefficient is $A-BF(\theta)-G'\theta$ with $B\ge0$, or constant. Its minimum is found by testing $0,1/3,1/2$ and $(4B+G')/(17B)$ if $B>0$ and this lies in $(0,1/3)$, since the second piece is concave. Every coefficient exceeds $10^{-10}$, hence the corresponding necessary inequality is impossible by the nonnegative unit-sum Bernstein basis. There are 367 chain subintervals (49 profile) and 14 additional tail subintervals below.

## 5. Fewer than five large shells

Put $\tau=.031$. If $x_5\ge\tau$, sample uniformly over the first five shells, then uniformly within the sampled shell. Use the **full** standard pool of (3), without any prefix or opposite-radius deletion. As in [2759 §6][P], the incidence loss outside the two exceptional radii is at most $26/(N\tau)<.00056$ in $\lambda$ by the single-shell count. Pins on radius one can lose at most $dn$ extra anchors and pins on radius $D$ at most $fn$, each pin shell weighted by at most $1/5$. Thus
$$
 \lambda\ge\xi-.00056-(d+f)/5
       \ge .4\xi+.3759-.00056=:b(\xi).
$$
In the last step $d+f\le3(\xi-.6265)$ by (3). The same real-lag and exchanged-radius bounds of [2759 §6][P] give
$$
 \lambda^2\le40/N+(72/N)^{1/3}\xi^{4/3}
          \left(\sum_{j=1}^5x_j^{-1/3}/5\right)^2
          +\xi/5+(2/25)\sum_{j=1}^5(j-1)x_j .
$$
Specifically, use real $T^3=3n x_i x_j/\xi$ in the standard lag with $D_T\le T^2/6$ via the continuous tent integral. A nonordinary match with the same pin radius costs at most $\xi$ conditionally; with different pin radii the two radii must be exchanged, costing at most $\min(x_i,x_j)$.

Substitute $b^2\ge1.48 b-.5476$, $(72/N)^{1/3}<.03635$, and $\xi^{4/3}\le1.24\xi-.24$ by convexity and the endpoints of $[.6265,1]$. The resulting margin of lower over upper is affine in $\xi$ and concave in the ordered populations for fixed $\xi$, since the square of a sum of positive convex functions is convex. Test the endpoints and the six ordered-simplex vertices: all entries $\tau$, or the first $r$ entries raised to $\tau+(1-5\tau)/r$, $1\le r\le5$. These vertices follow by taking successive differences. Rounding each inverse cube root upwards to thousandths by exact cubes still gives margin greater than $.005$ at all twelve tests. Thus $x_5<\tau$.

Let $k$ count the shells $x_i\ge\tau$. Then $1\le k\le4$ by (9), and $x_1>.04$. For $s=k$ use the standard lag test with $h=.034$, $C=.6265$, $Y=\tau$ and
$$
 .24-(6-s)\tau\le v\le M_s,\qquad
            (M_1,M_2,M_3,M_4)=(.510,.518,.504,.486).
$$
Key $-3$ in the checker excludes these four intervals with the same certificate. The lower endpoints are guaranteed by (9) and $x_{k+1}<\tau$. Hence $\sum_{i\le k}x_i>M_k$.

## 6. Radial distribution mixture

Now set $p=.00566$. The [torsion cap of 2744][R] gives fewer than $pn$ points at a common positive radius with pairwise angle differences rational in turns: $p^2N\ge48$, and more than $n/75$ rare distances would contradict failure. As in [2759 §7][P], the quotient of the finitely generated angle group by torsion admits a translation-invariant order. Taking differences from one site in a least class and their negatives gives at least $2x_1n-pn$ differences on shell 1, since the overlap is only in torsion. Chords give at most $2L+1\le n+1$, so $x_1\le(1+p+1/N)/2<.510$, ruling out $k=1$.

For completeness, on a tag $i\le j\le k$ use the length distribution $P_{ij}$ of two independent uniform samples from the two original shells, including length zero. With $\langle P,Q\rangle_n=n\sum_\ell P(\ell)Q(\ell)$, use the unrounded distinct-tag and diagonal inequalities [2759, (8) and (12)][P]:
$$
\begin{aligned}
 \langle P_{ij},P_{ab}\rangle_n
    &\le 20/(n x_i x_a)+(144/(n x_i x_j x_a x_b))^{1/3}
                                    &&((i,j)\ne(a,b)),\\
 \langle P_{ij},P_{ij}\rangle_n
    &\le 2(1-x_j/(3x_i)+p/x_i)/x_i .
\end{aligned}
$$
They apply to the same original sites and remain upper bounds when the numerical populations are decreased preserving order, by monotonicity. Replace them numerically by $X_i=\tau+\alpha(x_i-\tau)$, choosing $\alpha\in[0,1]$ so their sum is $M_k$. Keep the distributions unchanged.

Write $J_*=\binom{k+1}2$, $S=\sum_{i\le j}X_i$, and take the mixture with weights $X_i/S$ per tag $i\le j$. By summing as in [2759 §7][P], its squared norm is at most
$$
 \frac{(8/3)S-A+c_* T_*^2}{S^2},\quad
 T_*=\sum_{i\le j} X_i^{2/3}X_j^{-1/3},
$$
where $A=\tfrac23(k+1)M_k-2pJ_*-20J_*(J_*-1)/N>0$ and $c_*=.0458(1-1/J_*)$. Indeed $\sum_{i\le j}X_j=(k+1)M_k-S$, and the discarded diagonal in $T_*^2$ is at least $T_*^2/J_*$ by Cauchy–Schwarz, with $(144/N)^{1/3}<.0458$.

For positive $t,l_{ij}$ let $V=\sum_{i\le j}(2l_{ij}X_i+1/(l_{ij}^2 X_j))/3$. By AM–GM and $-1/S^2\le t^2-2t/S$, an upper bound is
$$
                      (8/3-2At)/S+At^2+c_*(V/S)^2.             \tag{10}
$$
To prove (10) less than $1.99$, subtract $1.99$ and multiply by $S$. The result is convex since $V$ is positive convex and $V^2/S$ is convex by the perspective of the square. Thus vertex tests suffice on each simplex with fixed parameters. Initial vertices have first $r$ entries $\tau+(M_k-k\tau)/r$ and remaining entries $\tau$, for $r=1,\dots,k$. The rational list in **verify_angles** uses zero-based pairs of vertex indices to split at the edge midpoint, replacing the first and then the second indexed vertex to give the two covering children. Each leaf specifies $100t$ and then $10l_{ij}$ in lexicographic tag order.

| $k$ | cells | maximum vertex bound, rounded up |
|---:|---:|---:|
| 2 | 3 | 1.977558 |
| 3 | 7 | 1.976415 |
| 4 | 36 | 1.989975 |

But the mixture has at most $L+1$ labels, so its squared norm is at least $n/(L+1)\ge2N/(N+2)>1.99$. This contradiction proves the conditional theorem. $\square$

[P]: https://github.com/blakestone-x/math/blob/ebd9041cd8ee87ba21b8c12493fcd2f0b5e3ad28/Erdos-132-convex-lattice/adjacent-mixed-profiles-terminal-2759/theorem.md
[T]: https://github.com/blakestone-x/math/blob/f11c4d7e4913d171da7c88469dd43ec638494026/Erdos-132-convex-lattice/twin-order-supported-density-2737/theorem.md
[C]: https://github.com/blakestone-x/math/blob/09c8b65915ddd9ba99a38cf55aea064c43d3b703/Erdos-132-convex-lattice/common-center-and-convex-shell-tail-2483/theorem.md
[R]: https://github.com/blakestone-x/math/blob/3f5ed43185bdc0731704c327f2021167f50d0557/Erdos-132-convex-lattice/torsion-path-projection-2744/theorem.md
[V]: https://doi.org/10.1016/0012-365X(87)90027-6
