# At least three diameter trees including a nonstar: the strict gap without cuts

**Theorem.** Let nineteen distinct planar sites have a diameter
forest with $L\ge3$ nontrivial components, at least one of them
not a star. Count a single edge as a star. Suppose there are at
least nine active sites (diameter endpoints). Normalize the
second-largest distance to one, assume that no two diameter
isolates are a unit apart, and write $m,D$ for the minimum
distance and the diameter. If
$$
                       m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then two distinct distances each occur on at most nineteen
unordered pairs.

For at most three unsupported isolates we use just the unit
and minimum counts. Short minimum paths cannot accommodate all
the required unit supports. The one remaining case with four
unsupported isolates uses the computer-assisted **local** result
of [1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md),
with all ten auxiliary sites and the lower-rank list. We do not
claim that the unit or minimum distance must always be rare.

Earlier results including
[2157](../mixed-diameter-hinges-and-stars-2157/theorem.md),
[2172](../three-components-two-hinges-2172/theorem.md) and
[2180](../three-components-one-hinge-2180/theorem.md)
treat particular mixtures of stars and four-vertex paths at
general orders. Here all nonstar tree shapes are allowed under
the stated hypotheses. This is not a result about the weak gap,
unit cuts, all-star forests or the unrestricted conjecture.

## 1. The active and supported sites

Let $A$ be the original active set, $a=|A|\ge9$. The $a-L$
diameter pairs are rare. Assume for a contradiction that every
other length occurs on at least twenty unordered pairs. Write
$\mu$ for multiplicity and use square brackets for indicators.
Note that $w^2+\sqrt3 w=D^2-1$. Define
$
 R_j=1+\text{number of edges in a longest path of tree }j,\quad
 R=\sum_{j=1}^L R_j,\quad u=a-R,\quad
 d=\#\{j:R_j\ge3\},\quad e=\#\{j:R_j=3\}.
$$
Here $R$ counts retained **vertices** as explained below, $d$
counts multi-edge components, $d-e\ge1$ counts nonstars and
$R\ge2L+2\ge8$.

Use the path order and active-unit argument of
[1964 §§1–3](../diameter-matching-support-budget-1964/theorem.md),
which need no unit cut. Each diameter endpoint is strictly
exposed by a disk at a mate. Disjoint diameters cross by strict
diagonal sum. In the lifted cyclic order of actives list oriented
diameters $(x,y)$, $x<y<x+a$, lexicographically. The second
coordinate cannot retreat by crossing, and every index occurs.
Each step advances one or both coordinates by one. The increasing
map $(x,y)\mapsto(y,x+a)$ exchanges the two rows and advances
one half-period, since its square translates by $(a,a)$. The
$a-L$ steps of a half-period have total coordinate advance $a$,
so $L$ steps advance both indices. Start just after such a step.
The two coordinate lists then span disjoint intervals of active
indices; each simultaneous step starts a component, and each
single step extends the current one.

A pivot is an active site of diameter degree at least two. Each
maximal run of like single steps lists the mates of a pivot. An
intermediate mate occurs only once, so it is a leaf. Setting
aside the intermediate mates leaves each pivot with two mates,
and hence each component becomes an induced path on its original
pivots plus two end leaves. For a component consisting of an
edge there is simply nothing to set aside. In each component a
longest path has exactly the pivots as internal vertices: the
retained path achieves this and no longer one is possible.
Thus the retained sizes are $R_j$, with **$R-2L$ pivots** in
all. A pivot of degree $h$ gave $h-1$ consecutive single steps
in the original list, with $h-2$ repetitions. These count just
the intermediate leaves, so the straight-step defect of 1964
is exactly $u$. No site is removed from any multiplicity.

In particular the number of original active unit pairs, called
marks, is at most $a-d-u=R-d$ by the active-only part of
1964 §2, valid even with fewer than two isolates. Indeed there
are two possible slots for each simultaneous step, and one per
change between unlike consecutive singles; the latter changes
number $a-2L-d-u$. This counts possible marks even at omitted
leaves.

Take one diameter in each of three components. Two directions
modulo $\pi$ differ by at most $\pi/3$. Orient their diameter
vectors at that angle. Exchanging heads preserves the sum vector
of norm at least $\sqrt3D$ and gives two lengths at most one
because the components differ. Hence
$$
                         D\le2/\sqrt3<1.16.                    \tag{1}
$$

Let $B$ consist of isolates with a unit partner and $I$ of the
remaining isolates. Put $i=|I|$ and $b=|B|=19-R-u-i$. Include
all isolates regardless of hull status. A unit partner of a site
of $B$ is called a support; it is active by the no-cut assumption.

The intersection $K$ of closed unit disks at $A$ contains every
isolate. It has interior since a bounding box center is within
$D/\sqrt2<1$ of every site. By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md),
there are no triple contacts, and the positive arcs are exactly
those at the retained sites. These arcs occur in cyclic order
of their centers: along an arc interior the negative outward
normal strictly exposes its center among active sites. A site
of $B$ therefore has one support (a single) or two (a double).
A double occupies a distinct transition between successive arcs,
so its supports form a gap of the retained cycle. The cyclic
order of $B$ is that on the boundary of $K$, since $K$ is strictly
convex. If $j$ counts all doubles and $S$ denotes the number of
different active sites supporting $B$, then
$$
      j\le\min(R,b),\qquad S\ge\min(R,j+1) \quad (b>0).         \tag{2}
$$
In fact fewer than $R$ nonempty selected gaps form a forest
in the cycle and use at least one more vertex than edge;
if $j=0$ use any support.

## 2. Counts and the five residual shapes

Counting unit pairs gives
$$
  20\le\mu(1)\le R-d+b+j,\qquad
  1+u+i+d\le j\le b,\qquad 2(u+i)\le18-R-d .                  \tag{3}
$$
If $i\ge4$ then $R+d+2u\le10$. Since $R\ge8$, $d\ge1$ and
$a\ge9$, this forces $R=9$, $u=0$, $d=1$ and $i=4$.
Here $L=3$ (four components including a nonstar need $R\ge10$),
and the paths have sizes $(5,2,2)$. Also $j=b=6$, and all
$R-d=8$ mark slots are used. We defer this case to §5.

For now let $i\le3$; then $2\le b\le10$ by (3) and $a\ge9$.
Let $\varepsilon$ count minimum pairs in $A$, the full active set.
The local pair estimates of
[2106 §1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
apply to a forest with $D<5/4$ before imposing sibling separation:
only leaves at a common pivot can be at distance at most $w$.
They use Ptolemy or projection for sites without a common mate,
and a three-edge path if a pair with a common mate includes
a nonleaf. Thus minimum pairs in $A$ join leaf siblings, and only
consecutive leaves at any one pivot can be minimum, by chord
increase on their short arc. Here all mate rays at a pivot
lie in a sector of width at most $\pi/3$, since the pivot is
strictly extreme and every chord has length at most $D$.

For a component with $R_j\ge4$, its two endpoint pivots are
distinct and both have leaves. Its leaf count is two plus its
number of omitted leaves, so subtracting at least two nonempty
lists bounds the sibling minimum count by its omitted count.
For $R_j=3$ the leaves all have one pivot, costing at most
one more than the omitted count. For $R_j=2$ there is no
sibling pair. Consequently
$$
                         \varepsilon\le u+e .                \tag{4}
$$

Apply case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
to the full set, using (1), $m<w$ and the separate components.

* Minimum pairs between $A$ and $B$ form a matching of size $q$.
  Every support of a matched site must be a diameter mate of its
  matching active. Write $v=b-q$ for the number of unmatched
  sites of $B$. At least $j-v$ doubles are matched to distinct
  active pivots, so $j-v\le R-2L$.
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. It has $k\ge1$ path components,
  counting isolated sites, and $b-k$ edges. Its edges are
  consecutive in cyclic order for $b\ge3$.
* The number of minimum pairs from $I$ to its complement is
  at most $3i-\tau$, where $\tau$ is the minimum vertex-cover
  size in the minimum graph on $I$. The internal edge count
  minus $\tau$ is at most $[i=3]$ (only a triangle gives a
  positive difference).

Thus
$$
 \begin{aligned}
 20&\le\mu(m)\le\varepsilon+q+b-k+3i+[i=3],\\
 q&\ge R+1-2i+k-e-[i=3],\\
 2R+u+v+(k-1)&\le17+i+e+[i=3].
 \end{aligned}                                                \tag{5}
$$
Insert $v\ge j-R+2L\ge1+u+i+d-R+2L$ in the last inequality:
$$
             R+2u+2L+(d-e)+(k-1)\le16+[i=3].                 \tag{6}
$$

Since $R+2u=a+u\ge9$ and $d-e\ge1$, we have $L=3$.
Two nonstars would require $R\ge10$ and a left side at least
18, so $d-e=1$. Hence $R+2u\le10$, $k\le2$, with the following
possibilities, listing retained path **orders**:
$$
 \begin{array}{c|c|c}
 (R_1,R_2,R_3)&u&\text{extra restriction}\\ \hline
 (4,2,2)&1&i=3,\ k=1\\
 (5,2,2),(4,3,2)&0&\\
 (6,2,2),(5,3,2)&0&i=3,\ k=1
 \end{array}                                                   \tag{7}
$$
The omitted $(4,3,3)$ would require $i=3$ by (6), contrary to
(3) with $d=3$. For $(4,2,2)$ the extra leaf can be at either
pivot of the four-vertex path; an edge component cannot contain
an omitted leaf. All other listed components are actual paths.

Every row of (7) admits four disjoint diameters: the terminal
edges of the longest retained path and one in each other tree.
At least three of the four cyclic direction gaps modulo $\pi$
are between components. For a gap $x$ orient the vectors at that
angle. Exchanging heads gives sum of norm $2D\cos(x/2)$. Between
components both new lengths are at most one. Within a component
at most one can equal $D$, by acyclicity. Thus with
$\alpha=\arccos(1/D)$ and $\beta=\arccos((1+1/D)/2)$,
$$
               6\alpha+2\beta\le\pi .
$$
At $D=11/10$ we have $\alpha<\pi/3$ and
$\cos(3\alpha)=370/1331<\sqrt{43}/22=\sin\beta$,
so $3\alpha+\beta>\pi/2$. As the angles increase with $D$,
$$
        D<11/10,\qquad 8m<8w<8(D^2-1)/\sqrt3<1 .             \tag{8}
$$

## 3. One path of minimum edges in $B$

Suppose $k=1$. Index its vertices from $0$ to $b-1$ in path order.
If a matched active also supports a vertex of $B$, the index
of its match must differ from that supported index by at least
eight: a smaller difference would give a route of at most eight
minimum steps across a unit length, contrary to (8). Thus at most
$2\max(0,b-8)$ matching positions can have this property. Since
the matched actives are distinct,
$$
                  S+q\le a+2\max(0,b-8) .
$$
On the other hand (2), (3), (5) and $d-e=1$ give
$$
              S+q\ge a+5-i-[i=3]-[j=R] .
$$
If $i=0$ then (7) forces $R=a=9$, $e\le1$, so (5) already
gives $q\ge10>a$. If $i=1$, then $b\le9$ and the lower bound
$a+3$ exceeds the upper bound $a+2$. If $i=2$ then $b\le8$,
and if $i=3$ then $j\le b\le7<R$. In both cases the lower
bound exceeds $a$ and the upper bound does not.

## 4. Two paths of minimum edges in $B$

If $k=2$ then (6) forces $R=a=9$, $i=3$, $b=7$ and equality in
(6). In particular $j-v=R-2L=3$ and $\varepsilon=e$, since
any loss in (4), (5) or the substitution for $v$ would give
strict inequality. Therefore all three pivots are matched to
doubles and every single is matched: at most three doubles can
be matched, so precisely the $v$ unmatched sites are doubles.

Each pivot has just two mates. Its matching double uses exactly
these as unit supports. The span $z$ of two such mates is below
one: a diameter of another component crosses both spokes, placing
the mates on one side of that diameter in its unit lens. Put the
diameter at $(\pm D/2,0)$ with the mates above it. Both abscissas
have modulus below $D/2$, so the distance between mates is less
than that of the higher mate to its farther diameter endpoint,
at most one. Therefore the displacement to the matching double is
$$
                 F(z)=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}=m .
$$
The opposite bisector choice would have distance greater than
$\sqrt3>D$. The function is strictly increasing by
rationalization, so **all three spans agree**.

For $(4,3,2)$ we have $\varepsilon=1$, requiring the sibling
leaves of the three-vertex path to be at $m$. But either span of
the four-vertex path includes a nonleaf and is greater than $w$
by the active-pair estimate in §2. This is impossible.

For $(5,2,2)$ call the long path $P_0,P_1,P_2,P_3,P_4$ in
path order, and let $X_j$ be the matching double of $P_j$ for
$j=1,2,3$. Since $P_2$ supports $X_1$ and $X_3$, neither can
lie in the same minimum-path component as $X_2$: even a path
through all seven vertices plus the match to $P_2$ would give a
route of length at most $7m<1$ across a unit pair. Thus $X_1,X_3$ are
in the other component.

On the boundary of $K$, $X_1,X_3$ are the transitions at the two
ends of the arc supported by $P_2$, using $P_0,P_4$ respectively
as the other supports. No single can lie on this arc: it would
have to be matched to $P_1$ or $P_3$, both already used. Hence
$X_1,X_3$ are consecutive in cyclic order. Their path along
consecutive positions cannot go the long way through $X_2$,
so they are actually at distance $m$. The common span satisfies
$z=P_1P_3\le3m$ by the route $P_1,X_1,X_3,P_3$.

The four selected diameter edges are now an **induced** matching.
The closest pair of directions gives $D\le1/\cos(\pi/8)$ by
exchanging heads. Thus $p=D^2-1\le3-2\sqrt2<\sqrt3/10$ and
$m<w<p/\sqrt3<1/10$. Since $P_0P_3$ is not a diameter,
using $d_{ij}=|P_i-P_j|$ we get
$$
 \begin{aligned}
 p&\le D^2-d_{03}^2\\
  &=d_{01}^2+d_{23}^2-d_{12}^2-d_{03}^2\\
  &=2(P_0-P_2)\cdot(P_3-P_1)
    \le 2z^2\le18m^2<m^2+\sqrt3m<p .
 \end{aligned}
$$
Here $d_{02}=d_{13}=z$, and the final two strict comparisons
follow from $17m<\sqrt3$ and $m<w$.

## 5. Four unsupported sites: all lower ranks

It remains to exclude $(5,2,2)$ with $u=0$, $i=4$, $b=j=6$
and eight marks from §2. Label the nine actives in cyclic order
$0,1,\dots,8$. Use $xy$ for the unordered pair of letters $x,y$.
The diameter and possible active unit pairs are
$$
 G_D=\{05,15,16,26,37,48\},\qquad
 M=\{06,25,27,36,38,47,04,58\}.
$$
For this discrete step, [verify.py](verify.py) fixes $0$ and
tries all $8!$ active orders, requiring disjoint diameters to
cross. The 16 passing orders are all generated by reversing the
cycle, reversing the five-vertex path, interchanging the two
edge components and naming their ends. For each nondiameter, if
it is unit and does not cross a disjoint diameter then both
diagonals must be diameters by strict diagonal sum. Testing this
gives exactly the displayed candidate set. Thus all of $M$ are
marks and all nine consecutive gaps are low (below one).

There are at most seven low lengths since $9\cdot20+6>171$.
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
consecutive lengths up to one have ratio at most two. Thus all
lows belong to a common list $0<\lambda_1<\cdots<\lambda_7<
\lambda_8=1$ with $\lambda_{j+1}\le2\lambda_j$, prepending
successive halvings if necessary.

Apply only the local claim of 1838. With six letters in cyclic
order $B,P,K,F,Q,O$ (either orientation) it permits extra
diameters besides $BF,PQ,KO$. For three actual doubles with
exact contacts $BP,FQ,PK$ among the six, it excludes marks
$BQ,PF$ under its list and auxiliary hypotheses. All ten
isolates are mutually low by no cuts, and are within one of
all six letters. These ten include the three distinct measured
doubles whenever the indicated gaps are selected. Their unit
contacts are exact because no double has more than two supports.
Equation (1) gives $D<6/5$. There is no full-hull restriction in
this local claim.

    BPKFQO   three gaps    forbidden in M
    087543   08 45 78      04 58
    108654   01 08 56      06
    123567   12 23 56      25
    234678   23 34 67      27 36
    321765   12 23 67      27 36
    345781   34 45 78      38 47
    432876   23 34 78      38 47
    456802   08 45 56      04 58
    543087   08 34 45      04 58
    567013   01 56 67      06
    567123   12 56 67      25
    654108   01 45 56      06
    654218   12 45 56      25
    678234   23 67 78      27 36
    765321   23 56 67      27 36
    780345   08 34 78      38 47
    801456   01 08 45      04 58
    876432   34 67 78      38 47

The checker verifies the orders, diameters, gaps and indicated
member or members of $M$ for each reading. All $\binom96=84$
choices of six of the nine consecutive gaps contain the three
gaps of some row. This excludes every possible set of six
doubles and proves the theorem. $\square$

## Reproduction

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions.
The [replay](replay.txt) checks the discrete order and mask steps,
as well as the constants and count reductions. Its diagnostic
enumerates 1,237 retained-size and original-excess combinations,
allowing every unsupported count, double count and (for $i\le3$)
unmatched, path and sibling count within the displayed bounds.
There are 16 relaxed rows for $i\le3$ before the two path tests,
two of them with $k=2$. No row is asserted realizable.
The computer-assisted local claim of 1838 is an input, not
rerun by this checker. This is not formal verification.
Linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
