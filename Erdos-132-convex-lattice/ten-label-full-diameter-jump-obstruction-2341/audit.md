# Independent audit: a fully occupied jump with eight low labels

**Result: pass for the files below.** This is an internal nonauthor
AI audit and independent computation, not formal verification or
external peer review.

## Scope and geometry

The [local exclusion](theorem.md) requires the three diameter
pairs, six unit pairs and twelve strictly low pairs on the
seven named sites. In particular $ZN$ and $ZS$ must be **low**,
not merely at most one. All fourteen auxiliaries must be low
to both $X$ and $Y$. Distances to the five convex sites and to
one another may be high. The specified scale and minimum apply
to the whole set. Restriction to fourteen eligible auxiliaries
preserves $D$ and one, keeps the palette admissible, and cannot
decrease the minimum. No inference about a general ten-distance
configuration or an arbitrary jump is made.

With the ordered base $WN$ directed to the right, the other
three convex vertices are above it. Subtracting squared
distances to the ends of the base gives opposite horizontal
coordinates for $R,S$ and equal heights. The two crossed units
then give $h=\sqrt{1-(x-y)^2/4}$ and $D^2=1+xy$. The discarded
circle choices for $X,Y$ are too far from the opposite row.
For $RZ$ the sign is fixed by
$\det(Z-R,W-R)>0$; hence the offset from $W$ has components
$ak_0-hs,hk_0+as$ as stated. The ten low intervals account
for all twelve low pairs, two equalities coming from the
reflection of $W,N$ and of $R,S$. In the expansions from $W$
to $Z$, the linear terms for $NZ,SZ,XZ$ respectively are
$-2xu,-(x-y)u-2hv,-xu-2fv$.

The [independent verifier](audit.cpp) uses the reflected chart
with $W$ on the right and $R$ on the left. It obtains
$s=\sqrt{k_0(2-k_0)}$, treats all twelve low pairs as individual
intervals, and intersects the direct squared distances involving
$Z$ with the known-length expansions. These intersections are
necessary conditions, not assumptions of independence.

## Ratio tests

The eight ratio steps ending at one force every low label to
be at least $1/256$. Squared labels start at $1/65536$ or
higher and have successive ratio at most four. Clipping an
upper bound at one relaxes strict lowness.

For the submitted forward rule, at each new stab the actual
label with that index is no larger than the computed value.
The first upper bound necessarily dominates the first label.
If the current stab is below the next lower bound then every
earlier actual label is too small. Thus the next label must
be at most this upper bound and at most four times the current
stab. This argument applies to a bridge too, even if the next
label does not hit the interval. There are at most eight stabs;
the final reach check correctly reserves the step to one.
Endpoint touching is allowed.

The independent scan instead starts at the forced squared unit
and processes intervals in decreasing order of their left ends.
If $j$ low stabs have been spent, its current value $c$ is
**at most** the actual squared label $p_{9-j}$. A new interval
$[a,b]$ needs an earlier stab when $c>b$ (or no low stab yet).
In that event some earlier low label must meet it, so the next
label in reverse order is at least both $a$ and $c/4$.
Take $c'=\max(a,c/4)$ and repeat if necessary. When $c\le b$
after at least one low stab, the left-end ordering gives
$c\ge a$. Thus no feasible input is lost. Extra precision by
a factor $4^8$ keeps all reverse bridge divisions exact.

A separate [integer deadline check](audit_ratios.py) uses
attainable last labels rather than either greedy recurrence.
A step from $p$ to $x\ge p$ cannot jump strictly over an entire
unhit interval. All intervals with right end below $x$ need
left end at most $p$; those ending by $p$ were hit already,
and the others then contain $p$. Enforce $x\le4p$ and the
final reach to 64. The [result](audit_ratios.txt) agrees
with both directed rules in all 210,672 comparisons for
budgets five through eight. This finite check does not replace
the monotone bounds over real intervals.

## Population and coverage

A disjoint list uses strict separation of consecutive **closed**
intervals. Its size $k$ is not a claimed count of all actual
distinct distances. At $k=8$ the eight intervals necessarily
contain one low label each. Subtracting the two squared
circle equations gives exactly the ordinate in the proof;
each ordered pair of radii and each horizontal sign gives
at most one point in a fixed realization. Tangency may be
counted twice. The author's single-sign check for the four
symmetrically paired anchors is safe because they have the
same allowed palette; the check against $Z$ must and does
distinguish signs. The independent code checks every anchor
on **both** signs and intersects both radial equations for
the horizontal square.

For other boxes the search square contains all auxiliaries
because $|W_x|\le1/2$ and $D\le2/\sqrt3$. The only always-low
auxiliary slots are the two specified ones. A further interval
is forced low if neither high value can occur; using a different
surviving palette for each square only enlarges the feasible
set. The squared minimum lower bound is rounded down, including
at equality. Merging is by an enclosing rectangle, never an
intersection. Every retained enclosure has squared diagonal
strictly below that bound. It can therefore contain at most
one actual auxiliary; overlaps cannot invalidate the upper
bound. The original submitted test uses a side-square
threshold of $l/256$ for a new rectangle, the independent
version $l/512$ and a different visiting and merge order.
A rectangle-count or visit limit is a deferral, not an
exclusion. Closed children cover the entire parent.

In the submitted run no population test discards the nine
$k=4$ nodes. For $k=5,6$ the cover starts at depth eleven,
and for $k=7$ at depth ten. For $k=8$ the direct test applies
at depths eight through eleven, switching to a cover from
depth twelve. The completed covers in the three middle rows
are 601, 3,318 and 111,722; all 274,493 direct tests exclude.
These numbers sum to the 390,015 submitted population leaves.
The cold replay gives 11,767 bounds leaves, 1,222,499 ratio
leaves, and **zero open boxes**. The supplementary submission
check also matches exactly.

## Independent computation

The independent implementation uses 39 fractional bits rather
than 34, signed 128-bit products, explicit outward rounding,
and corrected floor and ceiling square roots checked against
integer squares. Products of endpoint integers of magnitude
below $2^{61}$ fit in the wide representation. The backward
test uses at most $2^{55}$ ticks. The recursion uses a depth
cap of fourteen and an auxiliary visit cap of 80,000; neither
cap contributes an exclusion. At eight separated labels it
tries the direct test first. It reports 1,724,497 primary
nodes, 21,348 guard leaves, 1,124,905 ratio leaves, 250,064
circle leaves, 112,618 rectangle-cover leaves, deepest depth
eleven and **zero open boxes**. The different counts are
expected from the tightened intervals and different tests.
The [independent transcript](audit.txt) includes the full
breakdown.

Run in the directory containing the submitted and audit files,
using C++20, Python 3 and enabled assertions:

```sh
g++ -O3 -std=c++20 verify.cpp -o verify
./verify | diff -u replay.txt -
python3 -IB check.py | diff -u checks.txt -
g++ -O3 -std=c++20 audit.cpp -o audit
./audit | diff -u audit.txt -
python3 -IB audit_ratios.py | diff -u audit_ratios.txt -
```

Submitted-file SHA-256, concatenated in lexicographic filename order:

`b202081be76e72a41af10eae98111c313f24812df599f60465acb9f90090d806`

Individual SHA-256 values:

```
36b278dca071fa1f506ef6d8887511f97ad1815b0df9b4de3cf720c10ca9bfa7  theorem.md
f8be8d4a1bae7e843f19a002e1cb01efd617eb387b2eed191094196654e2d326  verify.cpp
ac1bde8e25d567027fb679f4b9d333c09cea573cc6095ea96a83bf0f21c269de  check.py
c6cc4c92d2dcc572bc79b8cd0d36b8103eeef5e0d259d24b463922e61d21a4f7  checks.txt
54b79efe2087522efd387a6696f0b54fc0dee33ce0fa3d609d3e7d0a8ec7d6b8  replay.txt
14689c5afce0c14af72878bbe78d72a12af6f2a7ee157739f7e167f8c75df7b8  audit.cpp
ac9ca8a412544d80924ef05a9761e2eabc3954a3f0564f576a4f0705162510c5  audit.txt
cdcf88886f97b780bb36e74b0509c548f35499b6063236807a37b64eeaf236d1  audit_ratios.py
baf9a3f75b0e770b7c2fc254ea8cd205de6ba81e4bdaeb35c5ae8b453f74faed  audit_ratios.txt
```
