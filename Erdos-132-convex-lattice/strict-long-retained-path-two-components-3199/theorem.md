# The strict two-component long-path branch at orders 25 and 26

Let $S$ be 25 or 26 distinct planar points. Normalize its two
largest realized lengths to $D>1$ and one, and write
$$
 p=D^2-1,\qquad m=\min_{X\ne Y}XY,\qquad
 w=\sqrt{D^2-1/4}-\sqrt3/2,\qquad p=w^2+\sqrt3\,w.
$$
Write $\mu(r)$ for unordered multiplicity. A realized length
is rare if $\mu(r)\le |S|$. A selector is a diameter isolate
unit from two different original diameter mates of one pivot.
A cut is an actual unit pair of diameter isolates. Retention
suppresses only original true leaves strictly intermediate among
their pivot's diameter mates, and never changes the point set
or pair counts.

**Theorem.** If the original diameter graph has exactly
two edge-bearing components, one with a retained path of at
least eight vertices, and $m<w$, then two distinct distances
are rare. There is no additional restriction on cuts, pins,
the realized palette, or the original hull. This is a strict
minimum theorem, not a claim for the weak band $m\ge w$.

We first prove the theorem under the additional premise of
no selector. The last section removes that premise using
the published exclusions of actual selectors.

## 1. Original scale and the unit/short-minimum accounts

Assume failure. The original diameter graph is a forest by
[2199][forest], the diameter is rare, and each smaller length
occurs at least $n+1$ times. Set $\rho^2=1-1/D$.
The original rolling half-period separates the two component
blocks by two ordinary jumps, with coordinate exchange at
the wrap [1964][word], [2870, §1][angle]. Their projected
direction gaps each cost at least $2\psi$ where
$\psi=\arccos(1/D)=2\arcsin(\rho/\sqrt2)\ge\sqrt2\rho$:
the sum of two facing oriented diameter vectors is a sum
of exchanged-head vectors, each of length at most one
because the endpoints are in different original components.
The six successive full fan turns of eight consecutive
retained sites lie in the long block and do not overlap the
open jump gaps. For any adjacent pair of these turns,
Ptolemy on the true three-edge subpath gives
$z z'\ge D(D-1)$ for the adjacent two-step chords $z,z'$,
since the first and third edges cross and the outer chord
is a nondiameter. Each turn is at least its two-step chord
divided by $D$. Thus their product is at least $\rho^2$.
Use three disjoint adjacent pairs of turns, with total at
least $6\rho$. The half-turn budget gives
$$
                       (6+4\sqrt2)\rho\le\pi .
$$
This is the local angular argument of [2870, §§1–2][angle],
without importing that theorem's separate lower bound on $D$.

Using $\sqrt2>707/500$ and $\pi<22/7$, put
$R=((22/7)/(6+4\cdot707/500))^2$. The exact rational
comparisons in the companion script are
$$
 \rho^2<R,\quad p<(1-R)^{-2}-1<163/1000,\quad
 w<W=56/625,\quad
 \left(\frac{D}{w}\right)^2
 =1+\frac{\sqrt3}{w}+\frac1{w^2}>144.
$$
For the last two, use $\sqrt3>433/250$, compare
$W^2+(433/250)W$ with $163/1000$, then
$1+(433/250)/W+1/W^2$ with 144. In particular
$$
 D<11/10,\qquad D/m>12,\qquad 8m<2\sqrt p,                  \tag{1}
$$
the last following from $m<p/\sqrt3$ and $p<3/16$.

Here are the original population and contact accounts in this
setting. Let $a$ count actives, $\beta$ multiedge components,
$s_*$ multiedge stars, $u$ omitted intermediate true leaves,
$i$ pins, and $B=n-a-i$ supported isolates. Let $c$ count
cut endpoints, $r$ occupied ordinary jumps and $g$ connected
cut components, so $c\ge2r,\ g\ge r$; these are all zero
without a cut. Let $k$ be the nonnegative original slot
deficit of [1960][cuts], and in the cut-free case
$k=a-\beta-u-e$ with $e$ actual active unit pairs and
[1964, §2][word]. Let $j$ count noncut doubles.

The active unit-disk intersection has strict interior by the
bounding-box center and $D/\sqrt2<1$. By [2255, §2][arcs],
its visible arcs are the retained centers, in their cyclic
order, with no triple and at most one double per junction.
Compressing a repeated single advance removes only an
intermediate mate of the fixed pivot: both ends of the run
stay, and its compression neither removes a jump endpoint
nor crosses an ordinary jump. The noncut doubles use no
fan side by the no-selector premise. Nor can one use an
occupied ordinary side: the actual cut strictly separates
the two candidate support centers and a noncut double would
have to cross that cut with both its unit contacts
[1960, §1][cuts]. Thus $j\le2(2-r)$.
The exact cut identity [1960][cuts] is
$$
 \mu(1)-n=j+2r-g-i-\beta-u-k .
$$
The same identity holds for $r=g=0$ without cuts because
the original active count is $e$, and the other unit pairs
number $n-a-i+j$. This uses the active-only mark bound of
1964 even with zero or one isolate. In a failure $\beta\ge1$
and if there are no cuts richness forces $j\ge2$ and hence
at least two isolates. We obtain
$$
 j\ge1+\beta+u+i-r,\qquad
 i+\beta+u+g+k\le3,\qquad i\le2.                             \tag{2}
$$

For short minima use [2221, case (a), §§2–4][mixed] with
$D<1.1$, $m<w$ and the original two edge-bearing components.
The active minima are consecutive true sibling leaves by
[2787 A][siblings], at most $u+s_*$. Indeed a pivot with true leaves in a nonstar has a nonleaf mate,
which cannot be intermediate, so at most one true-leaf mate
is retained among the two extremes. A star can retain two
leaves. The
active-to-supported minimum pairs form a matching and every
support of an isolate in such a match is a diameter mate
of its active partner. Thus neither a cut endpoint nor a
noncut double can be matched in this way, and their number
is at most $B-c-j$. When $m<D-1$, no active-to-isolate
minimum contact exists, by the triangle inequality.
The pin-touching count, including active–pin pairs, is at
most $3i$ because the pin minimum graph has at most two
vertices and $|E|-\operatorname{vc}=0$.

Supported minimum edges join consecutive vertices of the
strict supported convex order. They cannot form a cycle
at the present population: $a\ge10$ gives $B\le16$, and
a cycle would be through the whole supported polygon.
Choose outward unit normals from actual supports. They
strictly expose their respective vertices, hence follow
the convex cyclic order. For consecutive normals their
minor angle is less than $\pi/2$ by $D+m<\sqrt2$; their
cyclic gap is below $4\pi/3$ from two consecutive normal
cones of width at most $2\pi/3$, since two incident
minimum edges subtend an interior angle at least $\pi/3$.
Thus the cyclic gaps are also minor gaps. Their polygon
has perimeter at least $4\sqrt2$ by the concave chord
lower bound up to $\pi/2$. Its width in each direction
is at most the supported width plus $D$ by subtracting
support positions. The integrated width would instead
give perimeter at most $Bm+\pi D<16W+(22/7)(11/10)<4\sqrt2$.
This is the local perimeter test of [3072][count], not
an application of its order-23/24 theorem. There are
at most $B-1$ supported minimum edges.

Add the four disjoint minimum contributions and use (2):
$$
 \begin{aligned}
 n+1 &\le (u+s_*)+(B-c-j)+(B-1)+3i,\\
 2a+(\beta-s_*)+(c-r) &\le n-3 .                             \tag{3}
 \end{aligned}
$$
The long path is nonstar, so $\beta-s_*\ge1$, and the
two components give $a\ge10$. Thus $a=10$ if $n=25$;
at $n=26$, $a=10$ or $11$.

## 2. Transfer across one supported minimum path

When all $B-1$ supported minimum edges occur, they form
one actual minimum path on the $B$ sites, with positions
$0,\ldots,B-1$. Call an active site matched if it is
in the active-to-supported minimum matching, and call a
diameter edge matched if both its ends are matched.
Its distinct supported partners at positions $l,t$,
$l<t$, have distance at least $D-2m$ and at most
$(t-l)m$. Thus (1) gives
$$
                         t-l\ge11 .
$$
Positions of partners at ends of matched diameters are
therefore confined to the two groups
$$
                         0{:}B-12,\qquad 11{:}B-1 .          \tag{4}
$$
Only $2\max(B-11,0)$ distinct positions are available
in either case used below. The endpoint groups in (4) are disjoint for the populations
below. A matched active isolated in the subgraph on matched
actives need not use these positions; it is explicitly excepted
in the counts.

Orient every matched diameter from the active matched at
the lower group toward that matched at the upper group.
For two such edges with partner coordinates $[l,t]$ and
$[l',t']$, the original oriented diameter vectors differ
by at most
$$
                     (|l-l'|+|t-t'|+4)m .                  \tag{5}
$$
The first two terms traverse actual path edges between
the corresponding support positions. The remaining four
terms account for all four actual mixed distances $m$.
For edges in different original components exchanged heads
have length at most one, so the sum of their oriented
vectors has norm at most two. The parallelogram identity
gives a difference at least $2\sqrt p$ with precisely those
orientations. These are the path-position comparisons of
[2954, §3][seats] with the stricter scale (1).

## 3. The active count eleven is impossible

This occurs only at $n=26$. All inequalities in (3) are
then equalities; $\beta-s_*=1$, $c-r=0$ implies no cuts,
and all $B-1$ supported minimum edges and all $B-j$
active-supported matches occur. Also $j=1+\beta+u+i$
from equality in the substitution in (3). The original
forest must be one of
$$
 P_9+K_2,\qquad (P_8+\text{one intermediate true leaf})+K_2,
 \qquad P_8+P_3 .
$$
Indeed if the long retained path has nine vertices the
other component is one edge, with no further actives.
If it has eight, the third remaining original active
either increases the other component to $P_3$ or is
omitted in the long one. Its omission adds only the
stated leaf to the original diameter graph.

For $P_9+K_2$ the number of matched actives is
$B-j=13-2i$, with $B=15-i$ and $i=0,1,2$.
At $i=0$ it exceeds eleven. At $i=1$ all eleven actives
are matched and each is an endpoint of a matched diameter,
but (4) allows only six seats. At $i=2$ there are nine
matched actives, of whom at most two can be isolated in
their induced diameter graph: deleting both unmatched
vertices from the long path leaves at most three runs
whose total size is seven, so at most two are singletons;
deleting one in each component allows at most one
singleton run in the long path and one in the edge;
deleting both in the edge leaves the whole long path.
Thus at least seven endpoints would use the four seats
of (4), impossible.

For the other two forests $j=3+i$, $i\le1$ by (2),
and $B-j=12-2i$. At $i=0$ this exceeds eleven. At
$i=1$ ten are matched, and deleting the one unmatched
active can leave at most two of them isolated: in a
path the maximum degree is two, and the possible
degree-three nonstar pivot cannot have three true leaves.
At least eight endpoints then need one of the six seats
of (4). This also is impossible.

## 4. Active count ten and the saturated no-cut reduction

Now the original graph is a bare $P_8+K_2$ with no
omitted vertices. If there is a cut, apply the no-selector
alternative of the all-order [2579 Corollary][barecuts],
which covers one or both occupied jumps and this literal
bare path. This excludes every such cut case. Henceforth
$c=r=g=0$.

The case $i=0$ is impossible: there are no active-active
minimum pairs (no true siblings), at most ten mixed
minimum matches and at most $B-1=n-11$ supported minimum
pairs. So $\mu(m)\le n-1$. If $i=1$, then $B=n-11$,
and the count of at least $n+1$ minima, together with
at most $B-1$ supported and three pin-touching minima,
forces all ten actives matched and all $B-1$ supported
minimum edges. Every active is an endpoint of a matched
diameter, but (4) allows only six or eight seats. Thus
$i=2$. The unit identity with $j\le4$ gives
$j=4$, $k=0$, and $\mu(1)=n+1$; both ordinary sides of
each jump are selected and all active mark slots occur.

Here $B=n-12$. Write
$$
 x=(B-1)-e_{BB},\quad y=(B-4)-e_{AB},\quad
 z=6-e_{\rm pin}
$$
for the nonnegative missing minimum counts in supported,
active-to-supported, and pin-touching pairs respectively.
The minimum count gives precisely the necessary bound
$$
                             x+y+z\le n-24 .                \tag{6}
$$
The absence of a supported minimum cycle means that its
graph has $x+1$ path components.

We exclude $x=0$. At $n=25$ at least eight actives would
be matched by (6). In a $P_8+K_2$ deleting at most two
actives leaves at most two matched isolated vertices,
by the same run count as above (if both deletions lie in
$P_8$, its six remaining vertices cannot be three singleton
runs). At least six endpoints would need the four seats
of (4), impossible. At $n=26$, if $y\le1$ then at
least nine actives are matched, and at least seven
endpoints would need the six seats. The sole remaining
one-path possibility is $y=2$, with eight matched actives
of which exactly two are isolated in the matched-active
graph.

If both unmatched actives are on $P_8$, its six surviving
vertices have exactly two singleton runs and one $P_4$
run. The single-edge component is also matched. In (5)
any matched diameter from the $P_4$ and the original
single edge use groups of width two in (4), so their
difference is at most $8m<2\sqrt p$, contradicting
the exchanged-head bound. If both unmatched actives lie
in the single-edge component, the entire $P_8$ is matched,
which already exceeds the six seats. If one unmatched
active is in each component, the one surviving matched
end of the edge is isolated, and one matched active of
$P_8$ must be isolated. Its other six matched sites are
a consecutive $P_6$.

In this last case the orientations from the lower to
upper groups of (4) on the matched $P_6$ are exactly
the alternating path orientations in the original rolling
block, up to reversing all of them together. Indeed along
this connected path the two groups give its bipartition.
Its two terminal vectors therefore differ by
$2D\sin(\Theta/2)$, where $\Theta<\pi$ is the sum of the
four original successive positive turns. The same
product bound as in §1 gives $\Theta\ge4\rho$.
Because $D<11/10$, $2\rho<1$, so
$$
 2D\sin(\Theta/2)\ge2D\sin(2\rho)
    \ge \frac{10}{3}D\rho
    > 8p/\sqrt3 > 8m .
$$
For the strict comparison use $p=D\rho^2(D+1)$ and
$8(D+1)\rho/\sqrt3<84/(5\sqrt{33})<10/3$.
But (5) for the two terminal diameters bounds their
difference by $8m$ on the two groups of width two.
This finishes the exclusion of $x=0$.

Thus $x\in\{1,2\}$, and (6) gives the required strict
bound on the number of missing supported sides. In the original bare $P_8$ all five local switch
marks are actual three-step units. Every consecutive
diameter direction in its alternating orientation turns
by an angle in $(0,\pi/3)$ (the two-step chord is at most
one). For consecutive turns $\alpha,\beta$ the squared
norm of the three-edge path sum gives the identity
$$
       p=8D^2\sin(\alpha/2)\sin(\beta/2)
                           \cos((\alpha+\beta)/2).
$$
For a fixed $\beta$, the dependent factor
$\sin(\alpha/2)\cos((\alpha+\beta)/2)$ has strictly positive
derivative $\tfrac12\cos(\alpha+\beta/2)$ on the full
angle interval. Comparing adjacent marked triples therefore
gives equality of turns two apart.

## 5. The wide parity row and a bare-arc debit

Up to reflection and choosing the start after a jump, the
active cyclic order is
$$
       P_0,P_2,P_4,P_6,A,P_1,P_3,P_5,P_7,B_0 ,
$$
where $AB_0=D$ is the bare edge. Here $B_0$ is a site
name (not the supported count $B$). This order follows
from the alternating original diameter cells and the
seam with coordinate swap. The four ordinary doubles
lie at the transitions between the two parity blocks and
the two singleton bare centers: their actual support
pairs are $(P_6,A),(A,P_1),(P_7,B_0),(B_0,P_0)$.
They divide the supported cyclic order into four sectors.
Inside a parity sector, all singles are supported by
an active site of that parity; inside either bare sector
all singles are supported by its named bare site.
The double sites bound the sectors and are not singles.
Since there are no cuts, every supported isolate is on
the active unit lens, so the orders of these sectors in
the supported convex polygon agree with the lens boundary.

The two-step spans have alternating values, one constant
value for the three sides of each parity row. Let the wide
row be one with the larger value, denoted $v$. The marked
three-step identity in §4 gives
$$
                    v\ge\sqrt{p/2}>3m ;
$$
indeed $p=w^2+\sqrt3w>18w^2$ because $17w<\sqrt3$.
All pairs in the wide row are separated by at least $v$:
extending a same-row chord strictly increases it by the
active acute-scan order in [3103, §1][pathorder], [1899][scan]. Only that
geometric order is used, without any selector or palette
assumption.

We need the order of the partners of matched actives of
the wide row. They lie in the opposite parity support
sector because each one's sole support is a diameter mate
of its active partner. These partner sites appear in the
same row order as their matched actives. Indeed the possible
supports of successive actives in one parity row are their
immediate neighbors in path order, hence are weakly ordered
in the other parity row. For distinct chosen supports use
the corresponding ordered boundary arcs. If two partners
share a support $C$, the two matched actives are its
distinct diameter mates. An original matched active $P$
and its partner $X$ on the circle about $C$ have an
unsigned angular offset $\theta$ at $C$ satisfying
$$
 \cos\theta=\frac{D^2+1-m^2}{2D},\qquad
 4D^2\sin^2\theta=4m^2-(p-m^2)^2<m^2 .
$$
Here the cosine is positive and $p>m^2+\sqrt3m$ by the
strict minimum. Thus $\theta<\arcsin(m/(2D))$; the rays
to distinct active mates of $C$ differ by at least
$2\arcsin(m/(2D))$, so these offsets cannot reverse their
order. Their ray order about the original exposed vertex
$C$ agrees with the active polygon order, and the rays
to the partners are the outward normals on the same
tight arc. These comparisons are in the short directed
angular interval, with no supplementary branch.

Consequently the ordered supported partners of successive
matched sites in the wide row are separated by at least
$v-2m>m$. The only supported sites that could intervene
between these partners in their sector are unmatched
singles, since the four doubles are the sector boundaries
and a matched single there must match the wide parity.
Thus with $s$ matched actives in that row, the sector
contains at least $s-1$ missing supported minimum sides,
minus at most the number of its intervening unmatched
singles. A single such intervening site can interrupt at
most one consecutive-partner gap.

**Bare-arc debit.** Put $\delta_m=2\arcsin(m/2)$, the
unsigned angle of a chord $m$ on a unit circle.
Suppose a bare sector has exactly one single, matched to
the other bare endpoint, and both adjacent supported
polygon sides in that sector have length $m$. Then:

* the opposite bare sector cannot have all its sides at
  $m$ if it contains zero, one, or two singles;
* if the opposite bare sector has exactly one single,
  matched to its own opposite bare endpoint, then
  **both** its sides exceed $m$.

Here is a proof with the full-jump geometry. Place $A=(0,0)$
and $B_0=(D,0)$. At each of the two ordinary full jumps
let $C$ be the long-path site on the ordinary side at
$A$, and $T$ the long-path site on the ordinary side at
$B_0$. Write $s=AC,\ t=B_0T$. The crossing diameters are
$AB_0,CT$, and the marked legs give $CB_0=AT=1$.
Both $s,t\le1$, as they join distinct components.
Measuring from the midpoint of $AC$ along its line, the
swapped $D,1$ equations give abscissas for $B_0,T$ equal
to $p/(2s),-p/(2s)$ and equal positive heights up to
reflection. They are on the same side since $AC$ is an
ordinary polygon side. Thus $st=p$.

With $C$ above $AB_0$ its ray at $A$ makes angle
$\varphi=\arccos((s^2+p)/(2Ds))$ with the positive axis,
with $0<\varphi<\pi/2$ by strict convexity and the
positive abscissa. The double at $A,C$ has one of the two
directions $\varphi\pm\arccos(s/2)$. The plus choice,
of angle at least $\pi/3$ and less than $\pi$, is not
in the unit disk about $B_0$ since $D>1$. The other
direction lies below the axis and has unsigned offset
$$
             \eta(s)=\arccos(s/2)
                         -\arccos((s^2+p)/(2Ds))>0.
$$
The sign follows from $p>(D-1)s^2$. If $C$ is below
the baseline, reflect. The two adjacent long-path corner
sites of $A$ lie on opposite sides of $AB_0$ by the
cyclic order. Hence the two offsets bound the short
bare support arc around the positive ray. The same
argument at $B_0$ with the direction toward $A$ gives
offsets $\eta(t)$ at its two jumps. Both bare arcs
are short: a point on the $A$ circle within one of
$B_0$ has absolute angular offset at most
$\arccos(D/2)<\pi/3$, and conversely with the centers
interchanged.

For fixed $D$ the function $\eta$ decreases strictly on
$(D-1,1]$, which contains the ordinary lengths (the
triangles are noncollinear). Its derivative is
$$
 -\frac1{\sqrt{4-s^2}}
 +\frac{1-p/s^2}{2D\sqrt{1-((s+p/s)/(2D))^2}}.
$$
When $s^2\le p$ the second term is nonpositive. When
$s^2>p$, square the positive terms to compare them:
the difference of the right and left sides of
$$
   (1-p/s^2)^2(4-s^2) <
                   4D^2-(s+p/s)^2
$$
is $(4p/s^2)(2-p/s^2)>0$. This proves strictness.
At the balanced side,
$$
   \eta(\sqrt p)=\arccos(\sqrt p/2)-\arccos(\sqrt p/D)
       \ \ge\ \sqrt p(1/D-1/2)>\tfrac32\delta_m .
$$
The first inequality uses that the magnitude of the
arccosine derivative is at least one. For the last,
$\delta_m<(21/20)m<(21/20)p/\sqrt3$, by $m<W<1/10$
and the derivative bound on arcsine. Meanwhile
$1/D-1/2>9/22$ and
$(9/22)^2>(63/40)^2(163/1000)/3$.
These are exact rational comparisons.

A matched bare single makes angle of absolute value
$\theta<\delta_m/2$ from its sector's bare edge direction,
by the same offset formula as above. If both its adjacent
gaps on this short arc have chord $m$, each angular gap
is $\delta_m$, so its two bounding offsets are
$\delta_m\pm\theta$ in some order, both below
$3\delta_m/2$. The two corresponding ordinary side
lengths exceed $\sqrt p$ by monotonicity of $\eta$.
The opposite side lengths equal $p/s$ at their respective
jumps and are both below $\sqrt p$. Both offsets of the
opposite bare sector consequently exceed $3\delta_m/2$.
Their angular sum exceeds $3\delta_m$, so at most two
internal singles cannot fill that sector with all minimum
gaps. If its only single is matched, its own offset has
absolute value below $\delta_m/2$, so each side makes an
angular gap strictly greater than $\delta_m$ inside a
short arc. Both those Euclidean gaps therefore exceed
$m$. The argument is symmetric in the two bare sectors.

## 6. Exhaust the strict saturated residual

The whole supported polygon has exactly $x+1$ missing
minimum sides, and its number of matched singles is
$B-4-y$. With $n=25$, (6) and $x\ge1$ give $x=1$,
$y=z=0$, all nine singles matched and one unmatched
active. If the wide row had all four actives matched,
it would supply three missing sides with no intervening
unmatched single, a contradiction. Thus the unmatched
active is in the wide row, whose remaining three
partners supply two missing sides. These exhaust the
total. Both bare endpoints are matched and both bare
sectors have exactly their single and two minimum sides,
violating the bare-arc debit.

At $n=26$, if $x=2$ then $y=z=0$ and all ten singles
and all ten actives are matched. The wide row gives
three missing sides, again exhausting the total. Both
bare sectors are full minimum sectors as above, a
contradiction. Hence $x=1$. The case $y=0$ again gives
three missing sides in the wide row but now allows only
two; so $y=1$ and $z=0$. There is just one unmatched
active and just one unmatched single.

If the wide row has four matched actives, at most one
of its three consecutive partner gaps is interrupted by
the unmatched single. To avoid three missing sides the
unmatched single must intervene in this parity sector.
There are then at least two missing sides in that sector,
so all bare sides are minima and neither bare sector
contains that unmatched single. At least one bare endpoint
is matched. Its opposite bare sector has one matched
single and both minimum sides; the other has zero or one
single and all its sides are minima. This contradicts
the bare-arc debit.

Otherwise the wide row has three matched actives and
the sole unmatched active is in that row, so both bare
endpoints are matched. If the unmatched single is in a
bare sector, the wide partners have two consecutive gaps
which are both missing minimum sides, so both bare
sectors have only minimum sides. They contain one and
two singles respectively, again impossible by the debit.
If the unmatched single is not in a bare sector, each
bare sector contains just its own matched single. At
least one of the two missing sides is already between
wide-row partners, leaving at most one missing among
the bare sides. One bare sector thus has both sides
minimum, and the debit forces both sides of the opposite
bare sector to miss, a contradiction. This exhausts the
strict no-selector branch. $\square$

## 7. Actual selectors

To remove the no-selector premise at orders 25 and 26,
suppose failure and use its original diameter forest.
Any actual selector sees two original **extreme mates**
of its pivot: its unit disk cuts out a short arc of the
pivot's radius-$D$ circle containing every mate, whose
two boundary points are the tight mates. They survive
retention along with their pivot. If that pivot belongs
to the long component, use [3194][same] on eight
consecutive retained vertices including the pivot and
both mates. If it belongs to the other component, use
[3197][outside] with the actual selector and the
designated exterior path. Both give a contradiction.
Together with the strict no-selector proof this proves
the theorem.

**Reproduction.** Run `sha256sum -c 3199.sha256`
and `python3 -IB verify.py | diff -u replay.txt -`.
The companion arithmetic checks reproduce the scalar
bounds and seating and gap-count implications; the
geometric arguments are given above.

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[word]: https://github.com/blakestone-x/math/blob/e86a39f041b79a90441d3a1eef41d95135b16c0c/Erdos-132-convex-lattice/diameter-matching-support-budget-1964/theorem.md
[arcs]: https://github.com/blakestone-x/math/blob/1d1a0f6e0d2fe92a229e74fe0b529409df8df5df/Erdos-132-convex-lattice/fixed-diameter-polygon-second-rank-optimum-2255/theorem.md
[cuts]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md
[mixed]: https://github.com/blakestone-x/math/blob/a6b98f82d968af1bb45f8e19a8707598cb4f5b6d/Erdos-132-convex-lattice/strict-gap-matched-seam-geometry-2221/mixed.md
[siblings]: https://github.com/blakestone-x/math/blob/2952889e87aef4c835b8914ae5425f59e0cc34af/Erdos-132-convex-lattice/universal-short-active-siblings-2787/theorem.md
[count]: https://github.com/blakestone-x/math/blob/68fb7724cfce257525fe46db5bc952e389faee70/Erdos-132-convex-lattice/strict-seam-free-many-components-3072/theorem.md
[same]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/theorem.md
[outside]: https://github.com/blakestone-x/math/blob/60cbe9c9c84c9577655d595a99b6be5b372b168f/Erdos-132-convex-lattice/exterior-selected-fan-eight-path-3197/theorem.md
[angle]: https://github.com/blakestone-x/math/blob/7e180dc7081df9d7015630e2a62d7f4369d04b6b/Erdos-132-convex-lattice/two-component-retained-order-ceiling-2870/theorem.md
[seats]: https://github.com/blakestone-x/math/blob/c067e0e3bc50aeba1867dba4f721aaac85c3c324/Erdos-132-convex-lattice/n22-strict-no-seam-higher-components-2954/theorem.md
[barecuts]: https://github.com/blakestone-x/math/blob/36e0ea4b2a04b52efd55cf55ed7f8638dc186e27/Erdos-132-convex-lattice/bare-path-edge-one-occupied-all-orders-2579/theorem.md
[pathorder]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[scan]: https://github.com/blakestone-x/math/blob/87201905cd3ce7ac871600e552a182ba2cb32018/Erdos-132-convex-lattice/exposed-targets-pinned-distance-degree-1899/theorem.md
