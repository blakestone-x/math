# Virtual farthest targets on both arcs of a low reciprocal pair

Let $\mathcal P$ be a finite set of distinct planar sites, with
positive distances $\lambda_1<\cdots<\lambda_K$. Use **actual**
increasing ranks, without padding. A site is active if it is an
endpoint of a diameter. As in [2475][f], put
$$
 F=\{X\in\mathcal P: \text{ for some } Z\in\operatorname{conv}(\mathcal P),
               \quad XZ=\max_{T\in\mathcal P}TZ\}.
$$
In particular all active sites belong to $F$. The source $Z$ may be
virtual, ties count, and there is no assumption that the source is
a target. A **reciprocal pair** $U,V$ consists of two actual sites
each farthest from the other, ties again allowed. Its rank is the
rank of $UV$.

**Theorem.** Assume $K\le9$, some connected component of the diameter
graph is not a star or an isolate, and the minimum distance occurs
on more than $|\mathcal P|$ unordered pairs. For **every** reciprocal
pair of rank $j<K$, each of the two open arcs between its ends in
the cyclic list $F$ has at most
$$
\begin{array}{c|cccc}
j & j\le5 & 6 & 7 & 8\\ \hline
\text{targets on one open arc} & j & 5 & 5 & 6 .
\end{array}
$$

**Corollaries.** If any reciprocal pair has rank strictly below
the second largest, then $|F|\le12$. If a cut exists (a pair at
the second largest distance with neither end active), then
$|F|\le14$: every cut is reciprocal. For nineteen sites, failure
of two distinct rare lengths implies $K\le9$ and a rich minimum
since the diameter has at most nineteen pairs, and at most eight
other lengths can each have at least twenty pairs. Here one can
see the diameter bound directly in the presence of the indicated
reciprocal pair, as in §1. Thus the bounds apply to the indicated
nineteen-site nonstar branches. They are restrictions on the
target set, not bounds on the number of all hull vertices or
an exclusion of all possible configurations.

The argument adapts the rank methods of [2444][a] and [2454][b].
In particular the six-step comparison needs a different residual
test from the seven-step lemma. We use only the consequence
$$
             \lambda_2/\lambda_1\le\sqrt{2+\sqrt3}
                       =2\cos(\pi/12)
$$
of richness of the minimum, by [1319][r]. The arithmetic and the
two-multiple-contact search below are reproducible with the supplied
programs.

## 1. The reciprocal frame, including virtual sources

Fix $U,V$ of rank $j<K$ and put $L=UV$. All sites and the whole
hull are in the two closed radius-$L$ disks at $U,V$. Each member
of $F$ is strictly exposed by a tangent to its witnessing disk.
Use the strict convex order of $F$. Every diameter crosses $UV$:
its endpoints are distinct from $U,V$, and two sites strictly
on the same side have distance below $L$, as proved just below.
An intermediate collinear site is not exposed. Disjoint diameters
cross by the strict diagonal sum comparison. Thus the diameter
graph is bipartite and acyclic: in the two forward orders on
opposite arcs its edges are coordinatewise comparable, so in
that order each new edge adds at least one vertex. In particular
there is a path of three diameter edges by the nonstar assumption.
Each open arc contains at least two actives, and some active $Q$
on the other arc has two diameter mates on the given one.

Here are the details for sources. Place $U=(0,0),V=(1,0)$
temporarily by rescaling $L$. The upper and lower hull boundaries
are graphs between the vertical supports at $0,1$. The upper
one is nonnegative concave; the lower one has that property
after reflection. The argument in [2475 §1][f] needs only the
two disks at $U,V$, not that $L$ is a diameter. For points
$P=(p,y),T=(q,z)$ of the upper boundary with $0<p<q<1$ we have
$y\ge pz/q,\ z^2\le1-q^2$; hence
$$
      PV^2-PT^2\ge (1-q)(1+q-2p)+(2p/q-1)z^2>0.
$$
When the last coefficient is negative, use $1-q^2$ to obtain
$2p(1-q)/q>0$. Reversal gives $TU>TP$ as well.
For any two sites strictly above the line, even if interior,
distance below one follows by taking the higher and bounding
the horizontal difference strictly by its farther horizontal
distance to the two end abscissae, the vertical difference by
its height. All these facts hold also below the line.

Each upper target has a boundary source: move a source $Z$ away
from its target $X$ to $Z'=Z+t(Z-X)$, $t\ge0$, until the boundary.
The squared advantage over any $T$ changes to
$(1+t)(ZX^2-ZT^2)+tXT^2\ge0$. By the preceding strict
comparisons such a boundary source belongs to the opposite
closed arc (possibly $U,V$), not necessarily to $F$ or even to
$\mathcal P$.

Write $P_1,\ldots,P_a$ for one open target arc, from $U$ to $V$.
In the following comparisons a quadrilateral with three targets
and a distinct boundary source in the opposite open arc is
strictly convex: the source is outside their triangle by the
line $UV$, while each target is strictly exposed. When the
source is an endpoint the same conclusions hold by exposure
of that endpoint. In particular:

* Chords within the open arc have ranks below $j$ and increase
  strictly under proper inclusion of nondegenerate index intervals.
  Indeed, for $i<h<k$ and boundary source $Z$ of $P_k$, use
  $P_iP_k+P_h Z>P_iP_h+P_k Z$ and $P_h Z\le P_k Z$.
  Reverse for the other endpoint. Thus $a\le j$.
* The distances $UP_i$ form a strictly increasing prefix below
  $L$, followed by contacts at $L$. For a later target with
  source other than $U$, the same quadrilateral proof gives
  strict increase over every earlier one. This applies to
  every target below $L$ and every active, using its diameter
  mate. Also $UP_k>P_hP_k$ for $h<k$ by comparing diagonals
  in $U,P_h,P_k,V$ with the sides $UV,P_hP_k$.
  The statements reverse for $V$. Consequently with at most
  one contact at $U$ the entire chain $U,P_1,\ldots,P_a$
  has strict rank inclusion.
* Two consecutive diameter mates in this arc can be found for
  the opposite $Q$ above. If a target between two mates has
  boundary source $Z\ne Q$, the two possible opposite orders
  of $Z,Q$ give a contradiction. Indeed one of the two mate
  segments and the segment from the intervening target to $Z$
  would be opposite sides of a convex quadrilateral: each
  of those sides is at least the corresponding diagonal from
  its source, contrary to strict diagonal sum. The same holds
  for $Z=U,V$. Therefore each intervening target is itself
  a diameter mate of $Q$.

Do **not** infer that a terminal contact whose only possible
source is $U$ must see $U$ as a farthest target. Below second
rank a nonactive could a priori have an incident pair longer
than $L$ but shorter than the diameter. No such reciprocity
shortcut or leaf condition will be used.

The sum of the exterior turns at $P_1,\ldots,P_a$ in
$U,P_1,\ldots,P_a,V$ is strictly less than $\pi$: closing
the polygon by $VU$, this sum equals the sum of its interior
angles at $U,V$, both acute by the two disk constraints. This
also bounds the turn sum on any consecutive subchain.

## 2. A completely saturated open arc

For $j\ge6$, the case $a=j$ is impossible. We give the
completion argument of [2444 §2][a] to make clear which ranks
are used. All internal spans $k$ have rank exactly $k$, by
nesting through all spans. Thus equal sides and equal two-step
lengths give equal turns, so the open chain is regular on a
circle of radius $R$ with step $2\alpha>0$. The hull order
traverses less than a full circle. Increasing last spans give
$\alpha<\pi/(2a-3)\le\pi/9$, and
$\lambda_k=2R\sin(k\alpha)$ for $1\le k<a$.

Each endpoint has at least one contact at $L$ by the increasing
prefix and cannot have three: that would put the open chain on
its radius-$L$ circle, contrary to the different distances
to its two actives. If $U$ has one, its distances are the
complete rank list through $j$, so $U$ extends the chain by
one regular step by the first two distances and the orientation.
Now two contacts at $V$ are impossible since $U,P_1,P_2$ would
be on its radius-$L$ circle. Thus both ends extend. Equality
$UP_a=UV$ gives $\alpha=\pi/(2a+1)$ by the single traversal,
contrary to $\lambda_2/\lambda_1=2\cos\alpha\le2\cos(\pi/12)$.

Otherwise both have two contacts. Put $m=\lambda_1$. On the
perpendicular bisector of the last side, with circle center
at zero and the side midpoint positive, the coordinate of $U$
is $R\cos\alpha-\sqrt{L^2-m^2/4}$ by strict convexity. It is
negative: a nonnegative coordinate would put every other
vertex at least as far away as the last one. Thus $R<L$.
The increasing prefix of length $a-2$ from $U$ gives
$x=UP_1\in\{m,\lambda_2\}$ and $UP_2\le\lambda_3$.
Since $U,P_1,P_2$ are on the circle of radius $L$ about $V$,
$$
             UP_2=x\sqrt{1-(m/2L)^2}
                     +m\sqrt{1-(x/2L)^2}.
$$
Indeed the two offsets about $V$ from $U$ are below $\pi/3$;
they lie on the same side in increasing order (otherwise
$m>UP_2$). For $x=\lambda_2$ this is strictly larger than
$\lambda_3$ by comparison with the same formula at radius $R$.
For $x=m$ it exceeds $\lambda_2$ but is below $2m<\lambda_3$,
again impossible since $\lambda_3/m=1+2\cos(2\alpha)>2$.

This settles all ranks below seven. It remains to exclude
$a=j-1$ at $j=7,8$.

## 3. One or both endpoints with at most one contact

Set $a=j-1\in\{6,7\}$, and put $P_0=U,P_{a+1}=V$.
For now rescale $m=1$; write $t=\lambda_2$ and $v=\lambda_3$.

Suppose first that each endpoint has at most one contact on the
arc. Both chains obtained by deleting one endpoint have strict
rank inclusion. Each has $a$ steps and full rank at most $a+1$,
so on the combined chain every **proper** interval of span $s$
has rank $s$ or $s+1$. If it contains a span-two of rank three,
its rank is $s+1$. We will use the seven-step reconstruction
of [2454 §2][b]. It uses only proper subintervals: in particular
the distance from the first site to the last is not tested.
For eight steps the two seven-step windows have seven common
vertices, so their regular circles and steps must agree.

If just one endpoint, say $U$, has at most one contact, the
same rank rules hold for $U,P_1,\ldots,P_a$. When $a=7$ the
seven-step reconstruction gives a circle and the other endpoint
$V$ has $U,P_1,P_2$ on its own radius-$L$ circle, impossible
as before. For $a=6$ we need a new six-step comparison using
these three contacts.

### Exact local reconstruction

For clarity here are the common word rules and the six-step
residue. Record the ordered sides by ranks 1 and 2; two-step
ranks are 2 and 3 and must exceed both included side ranks.
Label the turns by the following types, in the given order:

* B: span-two rank 2; both sides have length one, and the turn
  $\theta=2\arccos(t/2)\ge\pi/6$.
* S: span-two rank 3 and both side lengths one; the turn is
  strictly smaller than $\theta$.
* E: all other span-two rank 3, with at least one side $t$.

Discard six B turns on seven steps by the total turn bound.
When adjacent B turns occur the corresponding three-step chord
has length $1+2\cos\theta=t^2-1$ and rank at least three.
Therefore $v\le t^2-1$. The cosine at an E with sides $p,q$
is $(v^2-p^2-q^2)/(2pq)$, decreasing in either side since
$v>\max(p,q)$, hence at most $t(t^2-3)/2=\cos(3\theta/2)$.
Thus E costs at least $\pi/4$, and we discard $2\#B+3\#E\ge12$.
Still assuming adjacent B turns, when $\#B\ge3$ also discard
any neighboring B and S: then $\theta<\pi/3$ and $v<2$, so
the BB chord exceeds two and has rank four, just as the BS
chord has rank four by inclusion. But the BS chord is longer:
for three steps of length one its square is
$3+2(\cos x+\cos y+\cos(x+y))$, strictly increasing when one
of the two turns $\theta,\theta$ is reduced.

Test for a shift from each site to the next, excluding the last
site as a source vertex. Mark pairs of source indices as known
if the side or two-step ranks before and after shifting agree,
or, for longer spans, both the original and shifted interval
contain a rank-three span-two. Such pairs have equal distance
before and after shifting. Start with any known pair; a unique
direct isometry carries it to its image. Iteratively add every
source with known distances to two already added sources.
It goes to its image under that same isometry: the two distances
determine the site on the specified side by strict convex order.
Try every starting pair. Full closure gives a regular circular
chain, since the common shift cannot be a translation by
noncollinearity.

[verify.py](verify.py) checks every ordered pair of words:
on seven steps $8192=7582+1+102+65+442$ words are respectively
rejected by nesting, six B turns, the conditional turn bound,
the conditional S test, or give full shift closure. In the
last case all span-two ranks agree and cannot all be 2. Thus
all proper spans $s\ge2$ have rank $s+1$.
On six steps $2048=1815+1+17+22+179+14$, with the single
all-B word handled separately and fourteen additional residual
words. We keep both directions, fixing $U$ as the first site.

### The fourteen six-step words

Here $V$ has at least two contacts, so $U,P_1,P_2$ are on
its circle of radius $L$. The eight-site polygon has diameter
$L$ and perimeter at least $L+7$, at most $\pi L$ by integrating
projection widths. Thus $L>3$. All shift closures and the
all-B word give a circle through $U,P_1,\ldots,P_6$ and
are impossible by the two active distances to $V$.
For the remaining words use this exhaustive list
(side ranks, turn types). The tests below explain the labels
in the replay.

~~~text
111112 BBBBE B0
111121 SBBEE S0
111211 BBEES B0
111211 SBEEB S0
112111 BEEBS B0
112111 SEEBB S0
112112 BEEBE B0
121111 EEBBS E-BB
121121 EEBEE E-three
211111 EBBBB E-BB
211112 EBBSE E-BB
211112 EBSBE E-short
211112 ESBBE E-BB
211211 EBEEB E-three
~~~

* B0: the first triangle would have circumradius
  $1/(2\sin(\theta/2))\le1/(2\sin(\pi/12))<2$.
* S0: $v<2$, and there are two B and two E turns. If
  $t\le\sqrt2$ the B turns already cost $\pi$. Otherwise
  the E cosine is below $(3-t^2)/(2t)<1/2$, so two B
  and two E together exceed $\pi$.
* Every remaining first E has sides $1,t$ in some order. Set
  $\alpha=\arcsin(1/(2L)),\ \beta=\arcsin(t/(2L))$.
  The first triangle, on the circle of $V$, gives
  $v=t\cos\alpha+\cos\beta$ and exterior turn $\alpha+\beta$.
  Indeed $UP_2\le L$, and the offsets from $U$ about $V$
  are ordered as in §2, now allowing $\pi/3$.
  For E-BB one has $v>t^2-1$: if $t\le\sqrt2$ this is
  immediate; otherwise compare the same chord sum with
  radius $1/(2\sin(\theta/2))<2<L$, where its value is
  $t\cos(\theta/2)+\cos\theta=t^2-1$ since $\theta<\pi/2$.
  This contradicts the BB test. For E-short the two B turns
  force $t>\sqrt2$, so $v> \sqrt2\sqrt{35/36}+\sqrt{8/9}>2$,
  contradicting S.
* In each E-three row compare the 121 triple with turns EE
  to a 211 triple with turns EB, reversing 112 with BE if
  needed. Both chords have rank four. The first is the chord
  on radius $L$ with consecutive lengths $1,t,1$, both turns
  $\alpha+\beta$. On the same circle the lengths $t,1,1$
  give the same chord, with turns $\alpha+\beta,2\alpha$.
  But the actual EB triple replaces the second turn by
  $\theta>2\alpha$, so the chord is strictly shorter.
  Indeed the square for $t,1,1$ is
  $t^2+2+2(t\cos x+\cos y+t\cos(x+y))$ and the actual
  sum of turns is below $\pi$.

Thus the only case still to consider in this section is
a regular chain $P_0,\ldots,P_{a+1}$, with every proper span
$s\ge2$ of rank $s+1$.

### The opposite diameter forces incompatible rank shifts

The regular step is $2\gamma$, where $\gamma=\pi/(2a+1)$
by $UP_a=UV=L$. Write $\ell_j=2R\sin(j\gamma)$ on the
resulting $(2a+1)$-gon of radius $R$ (here and in this
paragraph $j$ denotes a step). Take consecutive diameter
mates $P_i,P_{i+1}$ of $Q$, with $1\le i<a$. The regular
vertex at index $i+a+1$ modulo $2a+1$ has coordinate $-R$
on the perpendicular bisector in the convention of §2;
it sees both mates at $L$. The actual $Q$, on the inward
side by convexity, has distance greater than $L$ to both,
so has coordinate $-cR$ with $c>1$. Squared distances to
a site at regular step $j$ change by
$$
            \ell_j^2\longmapsto (c-1)^2R^2+c\ell_j^2.
$$
Steps to $P_0,\ldots,P_{i-1}$ and $P_{a+1},P_a,\ldots,P_{i+2}$
are $a-i,\ldots,a-1$ and $i,\ldots,a-1$, respectively.
One list thus contains $a-2,a-1$ and, when $a=6$, also 3.
The new lengths strictly increase in the step and remain
strictly below the diameter (the new value at step $a$).
Their rank shifts from $j+1$ are positive and nondecreasing.

For $a=7$ the last shift is at most 1, so both are one.
But the increase in square is strictly increasing, whereas
$$
      \ell_{j+1}^2-\ell_j^2=4R^2\sin\gamma\sin((2j+1)\gamma)
$$
is decreasing there. For $a=6$ the three shifts at $3,4,5$
are one of $111,112,122,222$. The first, second and fourth
have equal first two shifts, impossible by the same decrease
(the sum of two consecutive increments also decreases).
For $122$, put $A_j=\ell_j^2/R^2$. The first two targets are
$A_4,A_6$ in squared units. Therefore
$$
 c=\frac{A_6-A_4}{A_4-A_3},\qquad (c-1)^2+c A_3=A_4.
$$
For $j=3,4,5,6$, respectively, the $100 A_j$ lie strictly
between $(175,177),(270,272),(349,351),(394,395)$.
The checker uses $3.14<\pi<22/7$ and the sine polynomials
through degrees 11 and 13 at the lower and upper endpoints
of $j\pi/13$, with the alternating remainder on $[0,\pi/2]$.
Hence $c<125/93<1.35$, giving $(c-1)^2+c A_3<2.70<A_4$.
This finishes all single-end cases.

## 4. Two or more contacts at **each** endpoint

This is an independent coordinate test. Again $a=j-1\in\{6,7\}$.
Let $d_U,d_V\ge2$ be the two contact counts on this arc (the
ends $U,V$ do not count). In increasing order from $U$ the
last $d_U$ sites have distance $L$ to $U$; all but the first
of these are nonactive by §1. Likewise $P_1,\ldots,P_{d_V}$
are terminal contacts from $V$, and all but the one of
index $d_V$ are nonactive. Two actives must be available, so
$$
                 2\le d_U,d_V\le a-2,\qquad d_U+d_V\le a .
$$
More explicitly the possible active indices range from $d_V$
to $a-d_U+1$ inclusive.

[chart.cpp](chart.cpp) uses the following exhaustive choices.

1. On $P_1,\ldots,P_a$ all strict interval ranks are between
   the span and the span plus one by strict inclusion and the
   maximum internal rank $j-1=a$. Their differences from span
   are nondecreasing under inclusion. Thus in each row $i<a$
   the rank assigned at $i<k\le a$ is
   $k-i+[k\ge c_i]$, where $i+1\le c_i\le a+1$ and the
   $c_i$ are nondecreasing. Enumerate all such lists.
2. Enumerate every $d_U,d_V$ in the stated range. Fill in the
   increasing prefixes on both sides by all strictly increasing
   choices in $1,\ldots,a$ of lengths $a-d_U,a-d_V$.
   A prefix distance $UP_i$ beyond the first must be longer
   than $P_1P_i$, by §1; use the analogous strict comparison
   with $P_a$ for the prefix from $V$. The suffixes have
   rank $j$. These are all endpoint constraints used to
   generate the words. In the code the variables n and J
   stand for $a$ and $j$, respectively.

The perimeter of the $(a+2)$-gon is at least $L+(a+1)m$
and at most $\pi L$, so $m/L<1/3$. Also
$UP_1\le\lambda_{d_U+1}\le\lambda_{a-1}\le P_1P_a$
by the long prefix and rank inclusion. All the open-chain
sides are at most $\lambda_2$, so
$$
             L=UP_a\le 2P_1P_a\le 2(a-1)\lambda_2<25m.
$$
Normalize now to $L=1$, placing $U=(0,0),V=(1,0)$, with
this arc above the line after reflection if necessary.
Use squared lengths $l_i=(\lambda_i/L)^2$. Start all lower
ranks in $[1/625,1]$, $l_1$ in $[1/625,1/9]$, $l_j=1$.
No lower bound on any adjacent gap is imposed. Repeat three
times in one box:

* Intersect with rank order (relaxed to non-strict), and
  $l_2\le 3.733\,l_1$, since $2+\sqrt3<3.733$.
* At each site use the two incident squared radii
  $A=UP_i^2,B=VP_i^2$ from the word in normalized units.
  The position is determined:
  $$
    x_i=(1+A-B)/2,\qquad
    y_i=\sqrt{(A+B)/2-(1+(A-B)^2)/4}.
  $$
  Take interval enclosures by this formula. A negative
  upper bound on the radicand rejects the box. Otherwise
  take the square root after clipping its lower bound at
  zero. The same choice of upper half-plane applies to
  every site; allowing tangencies only enlarges the search.
* For every internal pair intersect the squared label in
  the word with $(x_i-x_k)^2+(y_i-y_k)^2$. Any empty
  intersection rejects.

The integer scale is $2^{23}$. Interval products of nonnegative
quantities, signed squaring across zero, halves and the two ratio
divisions round outward. A floating square-root seed is corrected
by exact integer comparisons, using floor below and floor plus
one above. Squared ranks stay in $[0,1]$, abscissae in $[0,1]$
and ordinate bounds below two; all products including root
corrections fit signed 64 bits. Bisect the widest lower-rank
interval at the integer midpoint, including the shared boundary
in both children. Report a survivor as open at maximum width
one grid step or depth above 100.

Only the following final outward-rounded runs count, including
all multiple-contact choices at **both** ends:

~~~text
j   words     boxes      rejected leaves  max depth  open
7   167812    1590910    879361           18         0
8   2478040   26487410   14482725         23         0
~~~

This excludes the last case. Each arc bound is proved separately;
adding both arcs and $U,V$ gives the corollaries. $\square$

## Reproduction

Run with assertions enabled on 64-bit Linux:

~~~sh
python3 -B verify.py > check.txt && diff -u replay.txt check.txt
g++ -std=c++20 -O3 chart.cpp -o chart
./chart > actual.txt && diff -u chart-replay.txt actual.txt
~~~

The [word replay](replay.txt) lists the fourteen directed
residues, including reversed choices; the [box replay](chart-replay.txt)
gives the two full-chart outputs. Neither test assumes that the
base pair has a degree-one endpoint.

[f]: https://github.com/blakestone-x/math/blob/ab4b61901b932ddcc9495ecd8c524333e0233ec6/Erdos-132-convex-lattice/farthest-target-regular-polygon-rigidity-2475/theorem.md
[a]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/nonstar-diameter-forests-cut-arc-rank-bound-2444/theorem.md
[b]: https://github.com/blakestone-x/math/blob/69eb0dbf2d9943493f015c15bd0cde166675f3ee/Erdos-132-convex-lattice/rich-minimum-nonstar-cut-arc-rank-bound-2454/theorem.md
[r]: https://github.com/blakestone-x/math/blob/679e446f12ad18f83039a92e270f0a33454f5549/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
