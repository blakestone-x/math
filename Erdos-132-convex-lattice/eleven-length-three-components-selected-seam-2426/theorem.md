# Three components at a selected seam: turns, shoulders and radial ranks

**Theorem.** Let $n\ge23$ distinct planar points realize exactly
eleven distances. Normalize the two largest to $D_0>1$ and one.
Assume the diameter graph is a forest with **three nontrivial
components**, no two isolates are a unit apart, and the minimum
distance is strictly below
$\sqrt{D_0^2-1/4}-\sqrt3/2$.
If two diameter mates $L,R$ of a vertex $U$ have a common unit
neighbor $Y$ that is an isolate, then at least two different
distances occur on at most $n$ unordered pairs each.

There is no assertion here about ordinary selections alone, cuts,
or smaller palettes. The proof uses part 1 of
[2399](../eleven-length-selected-seam-contraction-2399/theorem.md)
(main `2f63b387f67c332a0962ea7b792050830c2d2831`) and its elementary
contraction, not the five-component conclusion.

## 1. Change of scale

Suppose the theorem fails. By acyclicity the diameter is rare, so
all ten smaller distances are rich. Put $p_0=D_0^2-1$,
$x_0=LR,\ q=UY$ in the original scale. By §1 and part 1 of 2399,
$$
  0<x_0<1,\quad 1/26<q,\quad
  p_0=2q\sqrt{1-x_0^2/4}+q^2,\qquad
  6\arctan\sqrt{p_0}+x_0/D_0\le\pi.                         \tag{1}
$$
We will use the original graph, not a pruned representative.
Some component is a nonstar other than a bare four-vertex path.
Otherwise apply [2183](../three-diameter-stars-low-deficit-2183/theorem.md)
for three stars, [2180](../three-components-one-hinge-2180/theorem.md)
for one such path and two stars, or
[2172](../three-components-two-hinges-2172/theorem.md) for two
or three such paths with any remaining component a star.
A single edge counts as a star. Each of the cited statements
covers its case at all gaps.

### A turn estimate in the original diameter order

Through a half-turn the oriented diameters occur in rolling
order as in the opening of [1964 §1](../diameter-matching-support-budget-1964/theorem.md).
For clarity, the two extreme supports of a rotating direction
traverse the two rows of the cyclic active polygon, each endpoint
advancing monotonically. At each oriented diameter direction the
two ends are the unique extremizers: a projection tie would give
a longer pair. Each vertex occurs, so a changed end advances by
one in the original active order. The diameter directions incident
to a given vertex occur consecutively by its support interval:
any intervening diameter must have this vertex as an end.
Successive diameters in a connected component are linked by these
intervals, so each nontrivial component occupies one block, inside
which only one end advances at a time. The three jumps between
blocks advance both ends. This description is cyclic, with the
rows exchanged after a half-turn.

At each jump the sum of the two directed diameters is a sum
of two cross-component vectors of lengths at most one, by
exchanging heads. Its angle is thus at least
$2\arccos(1/D_0)=2\arctan\sqrt{p_0}$.
Take a diameter path $A$–$B$–$C$–$E$ of three edges within
a nonstar. The outer edges cross, and $AE\le1$ since the
graph contains no cycle. Ptolemy gives
$$
                  AC\cdot BE\ge D_0^2-D_0 AE
                          \ge D_0(D_0-1).
$$
The two spoke intervals $AB$ to $CB$ and $BC$ to $EC$
meet just at the central edge (unoriented). Indeed each is
within a consecutive fan; the two fans share just that edge
and cannot proceed in the same direction from it. The turn on
each interval is the angle between the corresponding two
spokes, even if leaves intervene: the supporting directions
remain on one fan arc of span at most $\pi/3$, by the diameter
bound on mate chords. Thus the two disjoint turn intervals
consume at least $(AC+BE)/D_0$ in addition to all jumps.
Consequently
$$
             6\arctan\sqrt{p_0}+2\sqrt{1-1/D_0}\le\pi.
$$
Both terms increase with $p_0$. At $p_0=.2046$ we have
$\sqrt{p_0}>.4523$, $D_0>1.0975$ and
$1-1/1.0975>.298^2$. At $t=.4523$,
$6(t-t^3/3+t^5/5-t^7/7)+.596>22/7$ by rational arithmetic.
This alternating-series lower bound rules out $p_0\ge.2046$.
Hence $q<1/9$ by (1), since $2(.866)/9+1/81>.2046$.

**Hereafter divide all lengths by $q$**, using
$$
 M=1/q\in(9,26),\quad D=D_0/q,\quad X=x_0/q,\quad
 f=\sqrt{M^2-X^2/4},\quad H=1+f,\quad p=2f+1=D^2-M^2.
$$
In these units $U=(0,0)$, $Y=(1,0)$, $L,R=(H,\pm X/2)$,
$8<H<27$, and $.86<D-M<1$: for the lower bound use
$D\ge M+f/M$ by squaring. Let
$\lambda_0<\cdots<\lambda_8<\lambda_9=M<\lambda_{10}=D$
be all the distances. Then $\lambda_8^2>M^2-p$ by
[2199](../only-low-deficit-diameter-forests-2199/theorem.md);
successive ratios are at most two and the first at most $1.932$
by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).
Let $\lambda_{\rm qi}=1,\ \lambda_{\rm xi}=X$; both indices lie
in $0,\ldots,8$ and may coincide.

For every $T\ne U,Y$ put $r=UT,\ s=YT$, and write
$T=(a,\pm b)$, $b\ge0$. The contraction (2399 §1) gives
$0<r-s\le1$. Also
$$
 a=\frac{1+(r-s)(r+s)}2,\qquad
 b^2=\frac{((r+s)^2-1)(1-(r-s)^2)}4,\qquad
 \ell^2,g^2=D^2+r^2-2Ha\mp Xb,                              \tag{2}
$$
where $\ell,g$ are the smaller and larger distances from $T$ to
$L,R$. If $g\le M$ then
$$
 a\ge1+(r^2-1+Xb)/(2H),\qquad r\ge1.                         \tag{3}
$$
Indeed $a\le r$ and $2Hr-r^2<2H-1$ for $r<1$.

## 2. Chord and shoulder restrictions

All costs in this section mean angle times $D$, total $\pi D$.
Call lengths below $M$ low. In a fan, mate chords are low by
the first paragraph of 2399 §1 (disjoint component test).
For a chord $z$ on the radius-$D$ circle the arc cost is
at least
$$
             C(z)=z+\frac{z^3}{24D^2}
$$
by the positive series for $\arcsin$. Apply this also to the
difference of two successive directed diameter vectors,
which have endpoints on the same radius-$D$ circle when
translated to have a common tail.

**Jump floor.** At a jump $(W,R')\to(N,S)$ the active sides
$u=WN,v=R'S$ are low: their ends are consecutive, hence on
the same side of a diameter from the third component. The
diagonal sum bound as for a mate chord shows they are below
$M$. The crossed legs $k=WS,k'=NR'$ are at most $M$.
Ptolemy gives $uv\ge D^2-kk'\ge p$. The squared difference
of directed diameter vectors is
$u^2+v^2+2D^2-k^2-(k')^2\ge4p$.
If $k=k'=M$, then $uv=p$: on a horizontal base $WN$
the other two points have swapped distances to the base ends,
so they have equal heights on the same side of it and abscissas
differing by $p/u$. The cost is then at least $C(u+v)$.
Otherwise a leg is at most $d=\lambda_8$ and the squared
difference is at least
$$
       4D^2-(M+d)^2=4p+(M-d)(3M+d).
$$
Thus take the cheaper of this last chord bound via $C$ and
$C(u+v)$ over all possible low rank pairs with $uv=p$.
Raise that minimum to at least $C(2\sqrt p)$.
Deduct three such floors from the total, or alternatively
deduct $6D\arctan(\sqrt p/M)$, taking the smaller upper bound
on the available internal budget.

**Path test.** For the path of §1 put $u=AC,v=BE$ in the
new scale. Write $\alpha=2\arcsin(u/(2D))$ and
$\beta=2\arcsin(v/(2D))$. The vectors $C-A,E-B$ point in
opposite approximate directions: their angle is precisely
$\pi-(\alpha+\beta)/2$. Indeed in rolling order the directed
diameters $B-A,B-C,E-C$ turn the same way by $\alpha,\beta$
(or reverse the order); the two differences of successive
vectors taken in the direction of traversal have angle
$(\alpha+\beta)/2$, and one difference must be reversed to
obtain the two named vectors. Expanding
$E-A=(C-A)+(E-B)+(B-C)$, with
$|(C-A)+(B-C)|=|(E-B)+(B-C)|=D$, gives
$$
 AE^2=D^2-2uv\cos((\alpha+\beta)/2).
$$
Require $AE$ a rank at most $M$, $uv\ge pD/(D+M)$, and
$C(u)+C(v)$ within budget. The initial coarse guard uses
$2\sqrt{pD/(D+M)}$ instead.

There are two alternatives.

* If $U$ belongs to a star, charge $C(X)$ **also**. This is
  disjoint from the path and all jumps. Test all low pairs
  $u,v$ for a path chosen in a nonstar that is not a bare
  four-vertex path.
* Otherwise one of $L,R$ has another mate $T$. Indeed all
  mates of $U$ are on the short arc from $L$ to $R$ by the
  disk at $Y$. Any strictly intermediate mate $K$ is a leaf:
  in cyclic order $U,L,K,R$ an edge from $K$ crossing both
  $UL$ and $UR$ would need its other end in both open arcs
  $U$ to $L$ and $R$ to $U$. An edge from $K$ to $L$ or $R$
  would create a cycle. Reflect to take $LT=D$. Use the
  actual path $R$–$U$–$L$–$T$, so $u=X,\ v=r=UT<M$.
  Here $TR<D$ and $T=(a,-b)$ with $b>0$ by (2).
  Putting $e=r^2/(2D^2)$,
  $k=(r/D)\sqrt{1-e/2}$, one has
  $$
    a=eH+kX/2,\quad b=kH-eX/2,\qquad
    s^2=r^2+1-2a,\quad TR^2=D^2-2Xb.
  $$
  In fact $L\cdot T=r^2/2$, so $T=eL\pm kJL$ where $J$
  denotes a positive quarter turn; the plus choice has
  positive ordinate and is excluded. The shoulder test
  requires one record consistent with all these formulas,
  with the $TR$ rank at most $M$. It does not identify a
  merely possible record with an actual site in other tests.

**Extra advance.** A block with $t$ original diameter edges
has $t-1$ internal advances. A nonstar other than a bare
four-vertex path has at least three such advances. In the star
alternative choose the path in this block, not in the block of
$U$. In the second alternative either the chosen block itself
has at least three advances or a different nonstar block does.
In either case, unless one of the two charged path intervals
contains an intermediate edge, there is at least one further
advance outside the charged intervals. Charge $C(\lambda_0)$
then. If not charging it, require that one of $u,v$ can be
split into two smaller low labels $z,z'$:
$$
        z\sqrt{1-(z'/(2D))^2}+z'\sqrt{1-(z/(2D))^2}.
$$
This expression must equal the chord being split. Indeed any
skipped edge along the interval has the same fixed end, and its
other endpoint divides the same short radius-$D$ arc into two
positive parts. The chord formula follows by sine addition.
We allow $z=z'$. This tests original cells and does not count
a skipped cell as a separate angular charge.

## 3. A necessary ordered pair of flank chains

Choose one diameter from each component other than that of $U$.
All diameter endpoints are strictly convex. Each chosen edge
crosses both $UL$ and $UR$ in their interiors. Thus each contributes
exactly one end on the open polygonal flank from $U$ to $L$ not
containing $R$, and one on the corresponding flank toward $R$:
its endpoints must be on opposite sides of each spoke in the
cyclic order. Since different chosen diameters also cross, the
pairing reverses the order of these lists when **both** are read
starting at $U$. Moreover the upper endpoint is strictly above the
axis $UY$, the lower one strictly below: the chord contains interior
points of both spokes, one strictly above the axis, one below, and
only the endpoint on the $U$-to-$L$ flank can be beyond the upper
spoke on its outer side. These facts use actual endpoints even
when a component also contains unchosen edges.

On either flank let $V,W$ be successive chosen ends in that order.
Write $V',W'$ for their mates in the chosen edges. Distinct
components ensure all cross-component distances are at most $M$.
In the convex order $U,V,W,W'$ the diagonal sum strictly exceeds
the sum of the sides $UV$ and $WW'$. For $P=L$ or $R$ use also
the order $V,W,P,V'$ (reverse the whole orientation on the other
flank). This gives
$$
 UW-UV>D-M>.86,\qquad PV-PW>D-M>.86.                        \tag{4}
$$
In particular both $\ell$ and $g$ decrease by more than $.86$.
By (2),
$$
 2H(a_W-a_V)
 =r_W^2-r_V^2+\tfrac12\sum_{P=L,R}(PV^2-PW^2)
 >.86\left(r_W+r_V+\tfrac12\sum_{P=L,R}(PV+PW)\right)
 \ge .86(2D).
$$
Thus $a_W-a_V>.86$. The $Y$-radii are also strictly increasing.
Use (3) at $V$, $a_W\le r_W$, and monotonicity of $t^2-2t$ for
$t\ge1$ to obtain
$$
 \begin{aligned}
 s_W^2-s_V^2
 &>(r_V+.86)^2-r_V^2-2(r_V+.86)+2+(r_V^2-1)/H\\
 &\ge1-1/H-.14^2(H-1)>0.
 \end{aligned}
$$
The second line minimizes the quadratic over all real $r_V$;
the final expression is $(H-1)(1/H-.14^2)$.

We therefore need two two-term chains of radial rank pairs
$(i,j)$, with $r=\lambda_i$, $s=\lambda_j$, strictly increasing
in both coordinates. On either list all intersite distances are
ranks at most $M$ and $b>0,\ \ell<g\le M$. Across the lists
the first of one
and last of the other give distance $D$. We need not test that
all these conditions are simultaneously satisfiable by the same
chain: individual necessary tests suffice.

## 4. Population test for an interval box

Use the word $e_i=\min\{j:\lambda_i-\lambda_j\le1\}$.
These indices are nondecreasing, $e_0=0$, $e_i\le i$ and
$e_{10}\le9$. All $n-2\ge21$ sites other than $U,Y$ give records
$(i,j)$ with $e_i\le j<i$, at most two sites per record. Thus
$\sum_i(i-e_i)\ge11$.

For $i=10$ the number of sites is at most
$\min(2(10-e_{10}),{\rm xi}+2)$. Indeed all mates of $U$ are
on the arc between $L,R$ by the disk about $Y$ (2399 §1); their
distances from $L$, except $L$ itself, increase strictly along
this short arc and are at most $X$.

For $i\le9$, evaluate (2) in intervals with $r-s$ restricted to
$[0,1]$, $r+s\ge1$. Require positive contacts and ranks
$\ell\le M$, $g\le D$. Here $\ell=D$ is impossible since a second
site at distance $D$ from both $L,R$ would be at distance $2H>D$
from $U$. For $i=9$, also $g\le M$: otherwise $U,T$ are two mates
of $L$ or $R$ with chord length $M$, impossible by the strict
shared-mate chord bound of 2399 §1 (its first paragraph, which
requires no selection). If $g=D$ is impossible require $r\ge1$
and $a\ge1$ by (3).

Every retained $(i,j)$ contributes at most one unless $2b$ can
be a positive rank, when we allow two. Indeed two sites must be
reflections with $b>0$ and distance exactly $2b$; at tangency
$b=0$ only one site can occur. An interval test allowing a
positive rank can overcount, never undercount. In particular,
among the records where (3) and $g\le M$ are not yet ruled out
we need capacity at least four, for the flank endpoints.

Compute prefix upper bounds $P_i$ for the population with
$r\le\lambda_i$, starting from $P_{-1}=0$. Take the preceding
bound plus the row capacity just described, and the minimum with
the following additional applicable bounds.

* If $\lambda_i<H$, every point in the prefix is on the $U$ side
  of $LR$. Its **ordered** pair of distances to $L,R$ identifies
  it uniquely on this side. Both are at least $D-\lambda_i$;
  let $k$ be an upper count of eligible ranks by this test.
  Begin with $k^2$ and remove $(D,D)$, reserved for $U$.
  If $\lambda_i\ge1$, remove $(M,M)$ too, reserved for $Y$;
  the code does this if the upper endpoint of $\lambda_i$ is at
  least one, in which case the $M$ interval is always counted
  since $D\le M+1$. When $X\lambda_i<p/2$, remove the diameter
  from the rank count before squaring instead of subtracting
  $(D,D)$: a diameter contact would require
  $2Xb=g^2-\ell^2\ge p$.
* On any $k$ ranks at least $.8D$, pairs among those ranks have
  total weight at most $\lfloor k^2/2\rfloor$. To check the
  wider scale here, contraction gives
  $r^2-s^2\ge(r^2-1/2)/H$ (2399 (1) in scaled units),
  so $r-s\ge(r^2-1/2)/(2Dr)>.39$ for $D>9$.
  For a doubled pair, $2b\le D$ and hence
  $r-s\ge(2a-1)/(2r)\ge\sqrt{39}/8-1/(1.6D)>.70$.
  In a triangle of occupied pairs a doubled pair can only be
  the long edge: otherwise two gaps sum to more than one.
  The other two then have weight one. Deleting the ends of
  a doubled pair loses at most $2+2(k-2)$, proving the bound
  by induction, with the simple graph bound if no pair is
  doubled. For each eligible final interval $j,\ldots,i$ of
  the current prefix, add this internal bound to $P_{j-1}$ and
  the capacities of pairs crossing the index cut $j$.
  A crossing record with $i'=10$ is allowed two.

The final prefix bound must reach 21.

## 5. Interval certificate

The [verifier](verify.cpp) enumerates all words by appending
each index from $e_{i-1}$ to $\min(i,9)$ inclusive. For every
retained word take all 81 choices of the indices of $1,X$.
Start with closed boxes
$\lambda_0\in[0,1]$, $\lambda_{1\ldots8}\in[0,26]$,
$M\in[9,26]$, $D\in[9,27]$ and fix $\lambda_{\rm qi}=1$.
Four passes intersect the bounds with rank order, ratio bounds,
$\lambda_i-\lambda_{e_i}\le1$,
$\lambda_i-\lambda_{e_i-1}\ge1$ where defined, the formulas
and scale bounds of §1. Strict constraints may be relaxed.
Use $u=\sqrt p/M<.453$. For the angular budget in §2
replace $\pi$ by $22/7$ and $\arctan u$ by
$u-u^3/3+u^5/5-u^7/7$, a lower bound. This same budget
also allows either the path cost or $X$ separately, and both
together in the star alternative. The cheaper jump floor,
the split mask, all possible path costs and the signed
shoulder use closed interval tests as in §2. The code keeps
the star alternative if at least one path can fit and otherwise
requires a possible shoulder among the population records.
Both the interval and nominal ranks refer throughout to
all original sites, not a projected or pruned set.

After the population tests, keep as possible flank entries those
records that can have $\ell<g\le M$, requiring a smaller rank for
$\ell$ than for $g$. The checker bounds the available ranks by
the first index whose interval meets $\ell$ and last meeting
$g$, and uses these extrema to clip the other contact. It raises
the lower bound on $a$ by (3) and caps $b$ using $b^2=r^2-a^2$.
For each entry find the longest chains before and after it
(counts excluding the entry) by the two linear orders on radial
rank pairs, scanning increasing $i$ then decreasing $i$.
Require the strict increases of $i,j$, the four $.86$ gaps
in $r,a,\ell,g$ in their required directions, and a possible
rank at most $M$ for the distance using the **same** sign in
(2). All this is necessary for either flank.

A record pair across the lists must admit
$(a-a')^2+(b+b')^2=D^2$. For identical records require possible
doubling too. Require some such pair admitting one predecessor
at one end and one successor at the other (either orientation).
This is necessary by §3; the checker does not claim all these
contacts are jointly realizable.

All arithmetic uses outward closed intervals on the $2^{-16}$
grid. Products and quotients in the interval routines are
nonnegative, with floor and upward roundings; signed differences
are squared after reflecting or spanning zero. Square roots use
a floating seed corrected by integer comparisons in both directions.
In particular the upper ordinate in the flank test uses
one **plus** the integer square-root floor, in grid units.
Signed 64-bit arithmetic suffices: length endpoints are at most 27 before
outward operations, $r+s\le52$, $r-s$ is clipped to $[0,1]$,
$a,b<28$ for the local enclosures before clipping, and the
product routine checks operands below $3000$ grid-scaled units
before multiplying ($3000^2\,2^{32}<2^{63}$).
Other scaled products (root, quotient, scalar factors and
endpoint sums) are smaller still; root inputs are checked below
$30000$ before rescaling.

Bisect a widest remaining coordinate among ranks 0 through 9,
covering the common midpoint twice; rank 10 is derived.
If width at most one grid step or depth above 125 is reached
without a rejection, report an open box. Reproduce on 64-bit Linux:

```sh
g++ -std=c++20 -O3 verify.cpp -o verify
./verify > actual.txt && diff -u replay.txt actual.txt
```


Equivalently run `./verify i` for $i=0,\ldots,7$ and concatenate
the outputs in increasing order. Each shard visits all 41,990 words,
retaining those passing the elementary sum filter and having one-based
visit number congruent to $i$ modulo eight. In total 37,514 pass.
There are 81 initial index choices per retained word. Across shards
the replay reports 309,036,219 splits, maximum depth 51, and
312,074,853 rejected leaves (87,814,488 bound, 187,323,081 count,
30,555,239 flank and 6,382,045 prefix), with no open boxes.
Thus no actual configuration under the contradiction survives,
as claimed.
