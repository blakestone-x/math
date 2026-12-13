# The three outside diameters at a selected seam

**Theorem.** Let $n\ge23$ distinct planar points realize exactly
eleven distances. Normalize the two largest to $D_0>1$ and one.
Assume the diameter graph is a forest with **four nontrivial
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
  8\arctan\sqrt{p_0}+x_0/D_0\le\pi.                         \tag{1}
$$
Here the last summand is relaxed from the angle between the two
spokes. Thus $p_0\le\tan^2(\pi/8)<.172$ and $D_0<1.1$.
In fact $q<1/11$. Otherwise for $x_0\le1/2$ we have
$p_0\ge2(.96)/11+1/121>.172$, and for $x_0>1/2$ we have
$p_0>2(.86)/11+1/121>.16$ and
$8(.4-.4^3/3)+.5/1.1>22/7$, contradicting (1).

**Hereafter divide all lengths by $q$**, using
$$
 M=1/q\in(11,26),\quad D=D_0/q,\quad X=x_0/q,\quad
 f=\sqrt{M^2-X^2/4},\quad H=1+f,\quad p=2f+1=D^2-M^2.
$$
In these units $U=(0,0)$, $Y=(1,0)$, $L,R=(H,\pm X/2)$,
$10<H<27$, and $.86<D-M<1$: for the lower bound use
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

## 2. A necessary ordered pair of flank chains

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

We therefore need two three-term chains of radial rank pairs
$(i,j)$, with $r=\lambda_i$, $s=\lambda_j$, strictly increasing
in both coordinates. On either list all intersite distances are
ranks at most $M$ and $b>0,\ \ell<g\le M$. Across the lists
the two middle entries give distance $D$, and the first of one
and last of the other give distance $D$. We need not test that
all these conditions are simultaneously satisfiable by the same
chain: individual necessary tests suffice.

## 3. Population test for an interval box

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
we need capacity at least six, for the flank endpoints.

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
  so $r-s\ge(r^2-1/2)/(2Dr)>.39$ for $D>11$.
  For a doubled pair, $2b\le D$ and hence
  $r-s\ge(2a-1)/(2r)\ge\sqrt{39}/8-1/(1.6D)>.72$.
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

## 4. Interval certificate

The [verifier](verify.cpp) enumerates all words by appending
each index from $e_{i-1}$ to $\min(i,9)$ inclusive. For every
retained word take all 81 choices of the indices of $1,X$.
Start with closed boxes
$\lambda_0\in[0,1]$, $\lambda_{1\ldots8}\in[0,26]$,
$M\in[11,26]$, $D\in[11,27]$ and fix $\lambda_{\rm qi}=1$.
Four passes intersect the bounds with rank order, ratio bounds,
$\lambda_i-\lambda_{e_i}\le1$,
$\lambda_i-\lambda_{e_i-1}\ge1$ where defined, the formulas
and scale bounds of §1. Strict constraints may be relaxed.
For (1) use $u=\sqrt p/M<1$,
$$
 8(u-u^3/3+u^5/5-u^7/7)+X/D\le 22/7 .
$$
This uses only the total angular inequality, not any individual
direction windows for the three outside diameters.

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
doubling too. Require some such pair admitting predecessors and
successors on both sides, and some such pair admitting two
predecessors on one side and two successors on the other (either
orientation). They need not be compatible in the relaxation.
This uses precisely the three matched positions of §2.

All arithmetic uses outward closed intervals on the $2^{-16}$
grid. Products and quotients in the interval routines are
nonnegative, with floor and upward roundings; signed differences
are squared after reflecting or spanning zero. Square roots use
a floating seed corrected by integer comparisons in both directions.
In particular the upper ordinate in the flank test uses
one **plus** the integer square-root floor, in grid units.
An earlier exploratory test using the floor alone at this point
is discarded and supplies no evidence here. Signed 64-bit
arithmetic suffices: length endpoints are at most 27 before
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

Of 41,990 words, 37,514 pass the elementary pair-count
condition. There are 8,597,284 bisections and maximum depth 36.
The [replay](replay.txt) rejects every leaf, with no open boxes.
Thus no counterexample satisfies the hypotheses.
