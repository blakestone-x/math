# Four low-retention pairs of diameter trees: strict gap without cuts

**Theorem.** Suppose nineteen distinct planar sites have, off
isolates, two diameter trees. Let $a\ge9$ count the **original**
diameter endpoints. Let $R_1,R_2$ be the numbers of **vertices**
on longest paths in the two trees, in nonincreasing order. Require
$$
          (R_1,R_2)\in\{(4,4),(6,2),(5,3),(5,2)\}.
$$
Normalize the second-largest distance to one, and suppose no
pair of diameter isolates is at distance one. For the minimum
distance $m$ and diameter $D$ suppose
$$
                m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct distances each occur on at most nineteen
unordered pairs.

Extra leaves are allowed and there is no hull-size restriction.
The key is that a one-path order of minimum edges and the
cyclic support order must differ in just one gap. In the last
configurations that gap cannot lie between the two sites flanking
a matched pivot's support arc. This forces an actual short hinge.
The proof is computer-assisted; it does not treat unit cuts,
the weak gap or any other retained orders.

If $R_1=5$ and the first tree is just the five-vertex path,
the second tree is a star with at least one leaf and the result
is already given by
[2264](../two-components-five-vertex-diameter-path-star-no-cuts-2264/theorem.md)
at $n=19$, without a gap condition. Hence in those two shapes
we may require an extra leaf in the first tree. All other
placements, including multiple leaves at a pivot, are allowed.

## 1. Counts on the original set

Let $A$ be the active sites, the diameter endpoints. Write
$R=R_1+R_2$. The diameter is rare, on $a-2$ pairs. Suppose for a contradiction
that every other distance occurs on at least twenty pairs. Put
$$
 u=a-R,\quad d=\#\{j:R_j\ge3\},\quad e=\#\{j:R_j=3\},\quad
 p=D^2-1=w^2+\sqrt3w .
$$
We recall the reduction of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md).
Each active site is strictly exposed by a diameter disk at a mate,
and disjoint diameter pairs cross by strict diagonal sum.
List oriented diameters $(x,y)$ in cyclic active indices lifted to
$x<y<x+a$, lexicographically. The second index cannot retreat by
crossing, and each index occurs in each coordinate. Thus each
step advances one or both indices by one. The increasing map
$(x,y)\mapsto(y,x+a)$ exchanges the rows and shifts the list by
a half-period, since its square translates by $(a,a)$. The $a-2$
half-period steps have total advance $a$, giving two simultaneous
steps. Starting after a simultaneous step makes the two coordinate
intervals disjoint modulo $a$; each simultaneous step starts
a component, each single step extends it.

A pivot is an active site of degree at least two in the diameter
graph. Each maximal run of alike single steps lists the mates of
one pivot. An intermediate mate occurs only once and is a leaf.
Set aside all those intermediate fan mates for the geometry, not
for any multiplicity. The remaining graph in each tree is an
induced path: every pivot retains precisely two mates, its extremes,
and connectivity is unchanged. The path contains all pivots and
two end leaves (or just the endpoints for an edge tree), so is
longest. Thus the retained orders are $R_1,R_2$ and there are
$R-4$ pivots in all. The number of set-aside leaves is $u$,
also the number of alike consecutive single steps in a half-period.

Call active unit pairs marks. By the active-only count of 1964 §2
there are at most $R-d$ marks **in the original set**. Indeed two
slots per simultaneous step and one per change between unlike
consecutive single steps give $4+(a-4-d-u)$, since $d$ counts
the components starting with at least one single step.

For $(4,4),(6,2)$ there is a matching of four diameter
edges meeting both trees. On a direction circle modulo $\pi$,
any successive gap $x$ of these diameter directions gives oriented
vectors whose sum has norm $2D\cos(x/2)$. Exchange heads. Between
trees the two new lengths are at most one; within a tree at most
one can be $D$, by acyclicity. In particular directions are
distinct. At least two gaps cross between trees. So
$4\alpha+4\beta\le\pi$ with $\alpha=\arccos(1/D)$ and
$\beta=\arccos((1+1/D)/2)$. At $D=28/25$ the cosine of
$\alpha+\beta$ is $(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$.
Both angles increase with $D$, so $D<28/25$.

For $(5,3),(5,2)$ take both terminal edges of the longer
retained path and one edge in the other tree. They induce just
these three diameters on their six endpoints. Two directions
modulo $\pi$ differ by at most $\pi/3$, so exchanging heads
gives $\sqrt3D\le2$. Thus in all cases $D<1.16$. Since
$w<2(D-1)/\sqrt3$ by rationalization, we have
$$
 Lm<1,\qquad
 L=\begin{cases}
    7 &(4,4),(6,2),\\
    5 &(5,3),(5,2),
 \end{cases}
 \qquad 2(D+1)^2m<\sqrt3.                                     \tag{1}
$$
The last inequality uses $4(2.16)^2(0.16)<3$.

All isolates lie in $K$, the intersection of closed unit disks
centered at $A$. This has interior since a bounding-box center
is within $D/\sqrt2<1$ of every site. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
there are no triple contacts, and the centers providing positive
arcs are exactly the retained sites. Their arcs occur in cyclic
center order: on an arc interior the negative outward normal
strictly exposes its center among the active sites.

Write $B$ for isolates with a unit partner, $I$ for the rest,
$b=|B|$, $i=|I|$, so $b=19-R-u-i$. By no cuts every support
(unit partner) of a site of $B$ is active, and each such site has
one support or two. Call these singles and doubles. The order
of $B$ on the strictly convex boundary of $K$ agrees with its
cyclic convex order. Each double occupies a distinct transition
between successive arcs, i.e. a gap of the retained cycle. If
$j$ counts doubles and $S$ counts active sites supporting $B$, then
$$
            j\le\min(R,b),\qquad S\ge\min(R,j+1)\quad(b>0).     \tag{2}
$$
Indeed any nonempty proper subset of the gaps is a forest on
its incident vertices; for zero doubles use any support.

## 2. Counts and necessary matches

For multiplicity $\mu$, counting unit pairs gives
$$
  20\le\mu(1)\le R-d+b+j,\quad j\ge1+u+i+d,\quad
                   2(u+i)\le18-R-d.                          \tag{3}
$$
Here $i\le3$: if $R=8$ use $u\ge1$, $d\ge1$; if $R=7$
use $u\ge2$, $d=1$. Also $2\le b\le10$ by (3) and $a\ge9$.

Let $\varepsilon$ be the number of minimum pairs in $A$. The
local pair estimates of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply before any sibling-separation condition, by the forest
hypothesis and $D<5/4$: all active distances exceed $w$ except
possibly between leaves at the same pivot. Only consecutive
leaves there can be at $m$, by chord increase on the short fan arc
(of angular width at most $\pi/3$ by the diameter bound). In a
component of retained order at least four there are two distinct
terminal pivots with leaves, so the count of sibling minima is at
most its original number of leaves minus two, the number set aside.
A tree of retained order three is a star and costs at most one
extra; an edge costs none. Thus $\varepsilon\le u+e$.

Use case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
with (1), the two components and $m<w$.

* The minimum pairs between $A$ and $B$ form a matching, say of
  size $q$, and the supports of every matched site of $B$ are
  diameter mates of its matching active. Put $v=b-q$. At least
  $j-v$ doubles are matched to distinct pivots, so $j-v\le R-4$.
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. It has $k\ge1$ path components (count
  isolated sites), with $b-k$ edges joining consecutive cyclic
  positions when $b\ge3$.
* The count of minimum pairs from $I$ to its complement is at most
  $3i-\tau$, with $\tau$ the minimum vertex-cover size of its
  internal minimum graph. Internal edges minus $\tau$ number at
  most $[i=3]$, since only a triangle gives positive difference.

With brackets for indicators this gives
$$
 \begin{aligned}
 20&\le\mu(m)\le\varepsilon+q+b-k+3i+[i=3],\\
 q&\ge R+1-2i+k-e-[i=3],\\
 2R+u+v+k-1&\le17+i+e+[i=3].
 \end{aligned}                                                \tag{4}
$$

When $k=1$ use the **graph** indices $0,\ldots,b-1$ along
the path. If an active supporting a site of $B$ is matched,
its match has to be at least $L$ indices from **every** site
it supports. Otherwise a unit pair has a route of at most $L$
minimum steps, contrary to (1). At most $2\max(0,b-L)$ path
positions have an index at least $L$ away. There are $q$ distinct
matched actives and $S$ distinct supporting actives. Necessarily
$$
 q+S\le a+2\max(0,b-L),\qquad q<a\ \text{if } b<2L .             \tag{5}
$$
The second test holds because if all actives were matched, a
support of a middle site would have to have a match at least
$L$ indices away. For $b<2L$ there is no such position.

A matched double at a pivot uses its two retained mates, since
only retained sites can support. Their gap is called a seam.
Its span $z$ is below one: a diameter of the other tree crosses
both spokes, putting both mates on one side, and a unit between
them would force two cross-tree diagonals to be diameters by
strict diagonal sum. A diameter between the mates is also
impossible in a tree. The pivot and its matched double are on the
same side of their common chord, since the other bisector choice
has distance greater than $\sqrt3>D$. Thus
$$
             m=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.               \tag{6}
$$
Strict increase by rationalization makes all **matched** seam
spans equal. We make no assertion here about unmatched seams.

## 3. Exhausting the orders and actual double gaps

The [checker](verify.py) enumerates necessary conditions. Here are
the domains and the mathematical meaning of the tests.

**Counts.** For each listed shape try $9-R\le u\le19-R$,
$0\le i\le19-R-u$, $0\le j\le\min(R,b)$ subject to (3),
then $0\le v\le b$, $q=b-v\le a$, $j-v\le R-4$,
$1\le k\le b$ and $0\le\varepsilon\le u+e$ satisfying the
first line of (4). There are 58 rows. Test (5) when $k=1$ with
the lower bound $S\ge\min(R,j+1)$. This leaves 38 rows, all
with $a=9$. In the order $(4,4),(6,2),(5,3),(5,2)$ their counts
are $1,8,22,7$ respectively. No hull-size inference is made.

**All original letters.** Label the two paths
$0,\ldots,R_1-1$ and $R_1,\ldots,R-1$ in graph order. Attach
each of the $u=9-R$ further leaves to an internal vertex of
either path, in all multisets of pivots, subject to the bare-path
exception handled by 2264. This suffices since we are free to
label the omitted leaves by increasing pivot label, breaking
ties arbitrarily. With $0$ anchored, try all $8!$ cyclic orders
for every such graph, keeping the ones with disjoint diameters
crossing and actual intermediate mates precisely the additional
labels. For the latter test read each fan in cyclic order
starting just after its pivot. This includes every realizable
order by choosing the retained paths from the actual extremes,
not arbitrary longest paths.

Reindex in cyclic order for local readings. For any nondiameter
disjoint from and not crossing some diameter, both diagonals
would have to be diameters if the nondiameter were marked, by
strict diagonal sum. Test against every diameter to obtain the
mark superset $M$ on all nine letters. The checker verifies that
all gaps of the retained cycle are outside the diameter list
and $M$, so are low (strictly below one). This includes gaps
skipping an omitted leaf.

**Low-rank test.** There are at most seven low lengths since
$9\cdot20+7>171$. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
each successive ratio up through one is at most two. Thus all
low distances belong to a common list
$0<\lambda_1<\cdots<\lambda_7<\lambda_8=1$ with
$\lambda_{\ell+1}\le2\lambda_\ell$, prepending successive
halvings if necessary.

For every choice of $j$ retained gaps as the actual double
contacts, apply only the local claim of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
In the cyclic order of the nine original letters take every
ordered sextuple $B,P,K,F,Q,O$ in cyclic or reverse cyclic
order with $BF,PQ,KO$ diameters, allowing further diameters.
If $BP,FQ,PK$ are among the selected gaps, neither $BQ$
nor $PF$ may be a mark. Indeed $D<6/5$ and the list and low
gap requirements hold. The ten further sites are **all ten**
isolates, mutually low by no cuts and at most one from every
letter. They include the three distinct measured doubles with
precisely those contacts among the sextuple by absence of
triple contacts. We need neither an isolate to be inside the
active polygon nor any omitted leaf to be an isolate. Delete
from $M$ the union of all forbidden marks. At least $20-b-j$
marks must remain possible by the exact count of unit contacts
to $B$.

**Sibling and pivot tests.** Let $C$ be the set of pairs of
consecutive mates in original fans that are both leaves. Require
$\varepsilon\le|C|$ as established in §2. A retained seam has
span $m$ only if it belongs to $C$, since skipped mates give
shorter chords. At most one retained seam is in $C$: a retained
path of order at least four has a nonleaf in each seam, and
there is at most one three-vertex path. If $\varepsilon=|C|$,
every pair in $C$ has length $m$. If also $j-v\ge2$, no seam
in $C$ can give a matched double, since by (6) it would have
to agree with another matched seam, necessarily outside $C$.
After this exclusion require at least $j-v$ available pivots
whose actual retained seams are selected.

Finally, test (5) again using as a lower bound on $S$ the
number of distinct letters in the selected gaps.

**Results.** There are 108 anchored orders counting the chosen
leaf attachments (32, 16, 24 and 36 by the shape order above).
After $\varepsilon\le|C|$, there are 14,540 combinations of
integer row, attachment, order and double mask. The low-rank
test leaves 2,584; the available-pivot test leaves 160. Of
these, 48 have shape $(6,2)$, $k=1$, $q=8$, $b=9$, and at least
six letters in the selected gaps. But (5) with $L=7$ requires
$S\le9+4-8=5$. Here are the remaining 112, aggregated over orders
and leaf locations; each has $k=1$.

    (R1,R2)  u   i   b   j   v   q   epsilon   count
      (5,2)  2   0  10   4   1   9      2        32
      (5,2)  2   1   9   5   2   7      2        16
      (5,3)  1   0  10   4   1   9      2        32
      (5,3)  1   1   9   5   1   8      1        16
      (5,3)  1   1   9   5   2   7      2        16

In every remaining combination the checker verifies that
the middle pivot of the five-vertex path has no omitted mate,
the number of available pivots equals $j-v$, and they include
**all three** pivots of that path. Therefore all three are
actually matched to doubles, and every single is matched:
at least $j-v$ doubles need matches and no others can have
one, using up exactly $v$ unmatched positions as doubles.

## 4. The broken cyclic gap and a short hinge

Name the long path $P_0,P_1,P_2,P_3,P_4$, with $P_1,P_2,P_3$
matched at $m$ to $X_1,X_2,X_3$ respectively. The supports of
$X_j$ are $P_{j-1},P_{j+1}$. Thus $X_1,X_3$ are the two ends
of the positive arc belonging to $P_2$ on the boundary of $K$.
If there were an intervening single it would need a match to
a diameter mate of $P_2$. Its only mates $P_1,P_3$ are used.
So $X_1,X_3$ are consecutive in the **cyclic** order of $B$.

The minimum graph on $B$ is a spanning path with $b-1$ distinct
edges of the cyclic order, since all its edges are consecutive
there. Exactly one cyclic adjacency is absent, between the
path endpoints. If it were $X_1,X_3$, their graph indices
would be $0,b-1$ in some order. But $P_2$ supports both and
is matched to $X_2$. By the route argument for (5) the graph
index of $X_2$ must be at least five indices from **each** end,
requiring $b-1\ge10$. Since $b\le10$, this is impossible.
Consequently $X_1X_3=m$.

Viewed from $P_2$, the tilt between $P_j$ and $X_j$ for $j=1,3$
has cosine $(D^2+1-m^2)/(2D)$; call the tilt $t$. Set
$\lambda=2\arcsin(m/2)$, $\eta=2\arcsin(m/(2D))$. Then
$$
  \cos(2t)-\cos\eta
       =\frac{(p-m^2)^2-3m^2}{2D^2}>0,\qquad 2t<\eta
$$
since $p>m^2+\sqrt3m$ and $0\le t<\pi/2$. The angle
between $P_1$ and $P_3$ at $P_2$ is at most $\lambda+2t$,
independently of either tilt sign. Since $\lambda+\eta<\pi$,
their span satisfies
$$
 z=P_1P_3<2D\sin((\lambda+\eta)/2)\le(D+1)m .
$$
By (6) this is also the span $P_0P_2$. Writing $d_{ij}=P_iP_j$,
we have $d_{03}\le1$ because the retained path is induced.
The hinge identity now yields
$$
 \begin{aligned}
 p&\le D^2-d_{03}^2\\
 &=d_{01}^2+d_{23}^2-d_{12}^2-d_{03}^2\\
 &=2(P_0-P_2)\cdot(P_3-P_1)\\
 &\le2z^2<2(D+1)^2m^2<\sqrt3m<p,
 \end{aligned}
$$
a contradiction by (1). This contradiction uses the
retained mates as supports, not a claim that the original
end pivots have degree two. It finishes the proof. $\square$

## Reproduction

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
For a full list of distinct nonempty rules per template use
`python3 -IB verify.py --readings`. Each printed sextuple is
in BPKFQO order with the three required gaps and the candidate
marks it forbids, indexed by cyclic positions from zero. The
[replay](replay.txt) checks the count, order and implication
steps and rational scale bounds, but does not repeat the
computer-assisted proofs of 1838 or 2264. This is not formal
proof-assistant verification.

Linked inputs were read at
[dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
Relevant input Git blob IDs:

    1838 theorem.md    cac28acc54fa8f30b96aecacaa7b8b8869353a6e
    1838 turns.cpp     b4a8a3147104adf268bff86dd61e37d65cf8f0d0
    2264 theorem.md    bb0f851f9be65f86138cee5e3d7322e6b8a6ed49
