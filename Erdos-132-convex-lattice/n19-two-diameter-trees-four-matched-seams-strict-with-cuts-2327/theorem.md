# Four matched seams force eight lower distances: applications to two diameter trees with cuts

**Theorem.** Let nineteen distinct planar sites have exactly two
nontrivial diameter components, both trees, and at least nine
original diameter endpoints. Let $R_1\ge R_2$ count the **vertices**
on longest paths in the two trees. Normalize the second-largest
distance to one, and suppose a unit pair of diameter isolates
(a cut) exists. Write $D$ for the diameter, $m$ for the minimum,
and suppose
$$
                m<w=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two distinct distances each occur on at most nineteen unordered
pairs in each of these cases:

* $(R_1,R_2)=(7,2)$ with both trees bare paths;
* $(R_1,R_2)=(6,2)$ or $(5,2)$, with extra leaves allowed;
* $(R_1,R_2)=(5,3)$ with exactly eleven strict hull vertices.

The first two bullets have no hull-size condition. The third is
the boundary case below the twelve-vertex hypothesis of
[2307](../n19-diameter-four-tree-and-multi-leaf-star-high-hull-with-cuts-2307/theorem.md).
We give a direct count for it, not an invocation outside that
hypothesis. This is not a classification of all pairs of trees,
the weak gap or the unrestricted problem.

The proof is analytic. For the longer paths we will not require
that the second or third distance be rare. In fact if the unit
and minimum both occur at least twenty times, the argument gives
a length strictly between those two occurring at most seventeen
times.

## 1. A four-matched-seam lemma, independent of the number of sites

Let a finite set of distinct planar sites have largest two distinct
lengths $D>1$ and $1$, minimum $m<w$ as above, and $D<28/25$.
Suppose $P_0,\ldots,P_{n-1}$ are distinct sites, $n=6$ or $7$,
with $P_iP_{i+1}=D$ and all two-step spans
$P_{i-1}P_{i+1}=z<1$ equal. Require at least one three-step
distance $P_iP_{i+3}$ to be one. At four or more distinct interior
indices $i$ require actual sites $X_i$ satisfying
$$
            P_iX_i=m,\qquad P_{i-1}X_i=P_{i+1}X_i=1.
$$
Call these matched indices.

**Lemma.** There are at least eight distinct distances below one.

**Proof.** All diameter endpoints are strictly extreme by the
diameter disks at their mates. Two disjoint diameters cross by
strict diagonal sum. In a run of four consecutive vertices the
first and third edges therefore cross; the first and last
vertices are on the same side of the middle line, since this
middle segment is a side of the four-vertex polygon. Hence
successive triples have the same orientation along the path.

The fan angle $\theta=2\arcsin(z/(2D))$ lies in $(0,\pi/3)$.
Reflect if needed; the direction turns by $\pi-\theta$ at
each step. The path is thus inscribed on a circle of radius
$\rho=D/(2\cos(\theta/2))$: choose the center for the first
chord with positive central step $\pi-\theta$, then rotating
each successive chord by that step gives the entire path.
Write $s_h$ for its $h$-step chord length. Summing three
successive vectors gives
$$
 s_3=D(2\cos\theta-1)=D-z^2/D=1,\qquad z^2=D(D-1).
$$
Also $s_1=D$, $s_2=z$ and $s_4=2z\cos\theta$ by the double-angle
identity.

Take the center for origin and put $\sigma=D-1$. The midpoint
of $P_{i-1}P_{i+1}$ is $-\cos\theta\,P_i$. The two unit circle
intersections lie on the radial line. The one across the chord
from $P_i$ would be at distance
$\sqrt{D^2-z^2/4}+\sqrt{1-z^2/4}>\sqrt3>D$ from it.
Thus $X_i$ moves inward by $m$ and
$$
 X_i=\gamma P_i,\qquad \gamma=1-\frac{2m\cos(\theta/2)}D .
$$
Rationalizing $w$ gives $m<w<2\sigma/\sqrt3$ because
$\sqrt{D^2-1/4}>\sqrt3D/2$. Since $\sigma/D<3/28$,
$$
  1>\gamma>1-3/(7\sqrt3)>3/4,\qquad
  \cos\theta=1-\sigma/(2D)>53/56,\qquad
  s_4<2z<3/4 .
$$
For the last inequality use $4z^2<4(28/25)(3/25)<9/16$.

For a matched index and an active site $h$ steps away, their
mixed length (from $X_i$ to that site) is
$$
 M_h=\sqrt{m^2+\gamma s_h^2}.
$$
This follows by expanding $|\gamma P_i-P_{i\pm h}|^2$ with
$|P_i|=|P_{i\pm h}|=\rho$. We have $M_1=1$, so
$\gamma D^2=1-m^2$. At least one of $1,n-2$ is matched,
ensuring the existence of $M_2,M_3,M_4$. There is both an
adjacent matched pair and a matched pair three steps apart:
for six vertices all four interior indices occur, and for
seven at most one of $1,\ldots,5$ is omitted, leaving an
adjacent pair and at least one of $(1,4),(2,5)$. Their two
image distances are $\gamma D$ and $\gamma$.

We claim the following strict chain:
$$
    m<M_2<z<M_4<s_4<\gamma<\gamma D<M_3<1.                   \tag{1}
$$
Indeed $M_2>m$, while
$$
       (1-\gamma)z^2=2m\sigma\cos(\theta/2)>m^2
$$
since $\cos(\theta/2)>\sqrt3/2$ and $m<2\sigma/\sqrt3$.
This gives $M_2<z$, and also $M_4<s_4$ since $s_4>z$.
Moreover $M_4^2>\gamma s_4^2=4\gamma z^2\cos^2\theta>z^2$
by the displayed lower bounds. The middle comparisons
$s_4<\gamma<\gamma D$ follow from the bounds and $D>1$.
Finally
$$
 M_3^2-(\gamma D)^2=m^2+\gamma-\gamma(1-m^2)
                  =(1+\gamma)m^2>0,\qquad
 1-M_3^2=M_1^2-M_3^2=\gamma(D^2-1)>0 .
$$
This proves (1) and the lemma. $\square$

## 2. Original counts and the two scales

Return to the hypotheses of the theorem. We use the elementary
counts of [2308](../n19-two-diameter-trees-high-retention-with-cuts-2308/theorem.md)
on the original set, not its high-retention conclusion. Let
$A$ consist of all active sites (diameter endpoints), $a=|A|$,
$R=R_1+R_2$ and $u=a-R$. Put
$$
 d=\#\{j:R_j\ge3\},\qquad e=\#\{j:R_j=3\}.
$$
Thus $d$ counts components with at least two edges (not a
distance). In the stated ranges $e\le1$, and if $d=1$ then
$e=0$. There are $a-2$ diameter pairs and $a\le17$, so $D$
is rare. Suppose throughout that $\mu(1),\mu(m)\ge20$, with
$\mu$ denoting multiplicity on unordered pairs. Square brackets
around a condition denote its indicator.

Use [1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md)
on the **original** set. We recall how the count of repetitions
there is identified with $u$. Each active is strictly exposed
by a diameter disk at a mate. Cut endpoints are strictly exposed
by a unit disk at a cut partner. A cut crosses all diameters and
all disjoint unit pairs. Take the two chains of active sites
between the ends of a fixed cut, both ordered forwards around the
hull. Diameters give cells in these two lists, ordered
coordinatewise since disjoint diameters cross by strict diagonal
sum. Every index occurs. Each step advances one or both indices
by one. In a half-period there are two simultaneous steps: one
between components and one at the wrap interchanging the lists.
Indeed a simultaneous step starts a disjoint component while
a single step adds an edge with one shared endpoint. These are
the two **jumps**, each pairing two gaps between active sites.

A pivot is an active site of diameter degree at least two. Each
maximal run of like single steps lists the mates of a pivot. An
intermediate mate occurs only once, so it is a leaf. Setting
aside the intermediate mates leaves each pivot with two mates,
and hence each component becomes an induced path on its original
pivots plus two end leaves. For a component consisting of an
edge there is simply nothing to set aside. In each component a
longest path has exactly the pivots as internal vertices: the
retained path achieves this and no longer one is possible.
Thus the retained sizes are $R_j$, with **$R-4$ pivots** in
all. A pivot of degree $h$ gave $h-1$ consecutive single steps
in the original list, with $h-2$ repetitions. These count just
the intermediate leaves, so the straight-step defect of 1960
is exactly $u$. No site is removed from any multiplicity.

Every $R_1$ here is at least five. Select both terminal
edges of the longer retained path and one edge in the other
tree. On these six endpoints the three diameters induce no
other diameter. Some two directions modulo $\pi$ differ by at
most $\pi/3$. Orient at that angle, then exchange heads. The
sum vector has norm at least $\sqrt3D$ and both exchanged
lengths are at most one. Hence
$$
                  D\le2/\sqrt3<1.16 .                         \tag{2}
$$
For $R_1\ge6$ take instead three disjoint diameter edges on
the longer path and one in the other tree. On a direction
circle modulo $\pi$ a successive angular gap $x$ gives vectors
with sum of norm $2D\cos(x/2)$. Exchanging heads gives two
lengths at most one between components, and at most $D$ and
one within a component by acyclicity. In particular directions
are distinct. At least two gaps cross between trees. Thus
$4\alpha+4\beta\le\pi$ with $\alpha=\arccos(1/D)$,
$\beta=\arccos((1+1/D)/2)$. At $D=28/25$ the cosine of
$\alpha+\beta$ is $(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$.
Both angles increase, giving
$$
        D<28/25,\qquad 7m<14(D-1)/\sqrt3<1
                          \qquad (R_1\ge6).                    \tag{3}
$$

## 3. Unit and minimum constraints

Among isolates write $B$ for the sites with a unit partner,
$C\subseteq B$ for the cut endpoints, $E=B\setminus C$, and
$I$ for the unsupported sites. Put
$$
 i=|I|,\qquad b=|B|=19-R-u-i,\qquad c=|C|.
$$
These count all such sites, including hull vertices. A support
is a unit partner. Each site of $E$ has one or two supports, all
active, by the local degree bound of
[1030](../second-distance-local-degree2-1030/README.md)
(the cut supplies at least two isolates). Let $j$ count those
with two supports. Let $r\in\{1,2\}$ count jumps containing
cuts. Each cut joins the two gaps of just one jump by 1960,
and $c\ge2r$.

The original-set counts of 1960 give at most
$a-d-u-2r=R-d-2r$ active units, at most $4r$ active-to-cut-site
units (the first and last contacts on each shore), and at most
$c-r$ cuts. Every active unit is included, even if incident to
an intermediate leaf. Thus
$$
 20\le\mu(1)\le(R-d-2r)+4r+(c-r)+(b-c+j),
 \qquad 1+u+i+d-r\le j\le b-c .
$$
In particular
$$
 2(u+i)\le18-R-d-c+r\le17-R-d.                               \tag{4}
$$
Throughout the indicated ranges $i\le3$ and $2\le b\le10$.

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
                         \varepsilon\le u+e .
$$

Apply case (a) of the
[mixed theorem of 2221](../strict-gap-matched-seam-geometry-2221/mixed.md)
to the full set: there are two nontrivial components, (2) holds
and $m<w$ by assumption.

* The $q$ minimum pairs between $A$ and $B$ form a matching.
  Every support of a matched site in $B$ must be a diameter
  mate of its matching active. A cut site has an inactive
  support, so $q\le b-c$. Write $v=b-c-q$ for the number of
  unmatched sites of $E$. At least $j-v$ doubles are matched;
  their matching actives are distinct pivots. Therefore
  $$
                             j-v\le R-4 .                      \tag{5}
  $$
* The minimum graph on $B$ has maximum degree two and no cycle
  of order at most eleven. Since $b\le10$ it consists of $k\ge1$
  paths (isolated sites included), with $b-k$ edges. In the
  cases $R_1\ge6$ and $b\le8$ we have $k\ge2$: otherwise
  the endpoints of a cut would be linked by at most seven
  minimum steps, contrary to (3).
* Minimum pairs from $I$ to its complement number at most
  $3i-\tau$, where $\tau$ is the minimum vertex-cover size of
  the internal minimum graph on $I$. Its edge count minus $\tau$
  is at most $[i=3]$, since only a triangle gives positive
  difference for $i\le3$.

Adding yields
$$
 \begin{aligned}
 20&\le\mu(m)\le\varepsilon+q+b-k+3i+[i=3],\\
 2R+u+c+v+k-1&\le17+i+e+[i=3].
 \end{aligned}                                                \tag{6}
$$
Since $v\ge j-R+4\ge5+u+i+d-r-R$ by (5) and the unit count,
substitution on the left gives
$$
               R+2u+d-e+c-r+k-1\le12+[i=3].                  \tag{7}
$$
Equality here requires $\varepsilon=u+e$,
$j=1+u+i+d-r$ and $j-v=R-4$. In particular every pivot
must then be matched to an actual double of $E$.

A double matched to a pivot uses both its retained mates as
supports. Indeed an isolate cannot be unit from a strictly
intermediate mate: its unit disk cuts a short arc on the
radius-$D$ circle about the pivot containing both extreme
mates, hence contains the intervening mates strictly. The
two retained mates are separated by $z<1$, since a cut
crosses both spokes, puts the two mates on one side, and
crosses every disjoint unit pair; a diameter between them
would give a triangle. Therefore
$$
          m=F(z):=\sqrt{D^2-z^2/4}-\sqrt{1-z^2/4}.            \tag{8}
$$
The other bisector choice is more than $\sqrt3>D$ away.
Strict increase of $F$ by rationalization shows that **all
matched doubles have the same support span**.

## 4. The five-vertex retained paths

For $(5,2)$ we have $R=7$, $u\ge2$, $d=1$, $e=0$ and by (4)
$i\le2$. The left side of (7) is at least $7+4+1+1=13$
as $c-r\ge r\ge1$. This is impossible.

For $(5,3)$ consider the stated eleven-hull case. Here
$a+c\le11$ by strict exposure, so $a=9$, $u=1$, $c=2$
and $r=1$. This is not an application of the theorem of 2307,
which requires at least twelve strict hull vertices. We give
the count and geometry directly, following its four-pivot idea.

We have $R=8$, $d=2$, $e=1$, $i\le2$ by (4).
The left side of (7) is $12+(k-1)$, so equality holds.
Thus $\varepsilon=2$ and all four pivots have matched
doubles, giving four equal spans by (8). Name the longer
retained path $P_0,P_1,P_2,P_3,P_4$.

If the extra leaf belongs to this longer tree, at most one
active minimum pair can be in that tree. The two leaf siblings
in the shorter path must therefore have span $m$. But the
common span $P_1P_3$ exceeds $w$ by the active-pair test since
both are nonleaves. This is impossible regardless of where the
extra leaf is attached.

Otherwise the star has three leaves and both consecutive
sibling gaps are minimum, so its extreme span $z$ is at most
$2m$. This is also each of $P_0P_2$ and $P_1P_3$. Put
$p=D^2-1=w^2+\sqrt3w$ and $d_{ij}=P_iP_j$. The retained
path is induced, so $d_{03}\le1$. Using position vectors gives
$$
 \begin{aligned}
 p&\le D^2-d_{03}^2=d_{01}^2+d_{23}^2-d_{12}^2-d_{03}^2\\
  &=2(P_0-P_2)\cdot(P_3-P_1)\le2z^2\le8m^2<\sqrt3m<p .
 \end{aligned}
$$
Here $m<w<p/\sqrt3\le1/(3\sqrt3)<\sqrt3/8$ by (2). Thus
neither five-vertex profile allows both unit and minimum to
be rich.

## 5. Forcing regular turns in the six- and seven-vertex paths

We recall exactly which active unit slots we need from 1960 §2.
There are two slots per unoccupied jump and one per switch
of consecutive single steps of unlike kinds. For a switch
the candidate is the fourth corner of the square of index
cells containing the three successive diameter cells. For
a three-edge subpath whose two interior vertices have original
degree two, the two consecutive advances through these pivots
are a switch: the two spokes at each pivot occur consecutively
and the common spoke is the middle cell. The fourth corner is
the three-step chord joining the outer ends. Saturating the
active count $R-d-2r$ marks every such chord. With slack at
most one, at most one switch slot can be lost.

**Seven vertices and an edge.** Here $R=a=9$, $d=1$, $e=0$.
By (6), $c+v+k\le i+[i=3]$. Since $c\ge2$ and $k\ge1$ we
need $i=3$, hence $b=7$ and $k\ge2$ by (3). It follows that
$c=2$, $r=1$, $v=0$, $k=2$, $q=5$, $4\le j\le5$.
All doubles are matched and all five pivots lie on the long path.

Write this path as $P_0,\ldots,P_6$. Its four three-step
chords are the four switch slots. If $j=5$ all five spans
agree by (8); the unit bound in §3 is 21 so at most one of
the four marks is missing. Thus there is a unit three-step
chord as required in §1.

If $j=4$, the unit bound is exactly 20. All four three-step
chords are unit. Every two-step span of the long path is
below one by the cut argument for (8), even if not matched.
For consecutive fan angles $x,y\in(0,\pi/3)$ the squared
three-step chord divided by $D^2$ is
$$
               3-2\cos x-2\cos y+2\cos(x+y).
$$
Indeed the turns have common sign by crossing as in §1.
This expression is symmetric and strictly decreasing in
each variable, since
$\sin(x+y)-\sin x=2\cos(x+y/2)\sin(y/2)>0$ and similarly
on exchange. The four equal three-step chords therefore make
the five fan angles alternate. Four matched indices include
both parities, so (8) makes all five angles and spans equal.
This proves the hypotheses of §1 in either case.

**Six vertices plus additional leaves, and an edge.** Here
$R=8$, $u\ge1$, $d=1$, $e=0$. Equation (6) gives
$$
                     u+c+v+k\le2+i+[i=3] .
$$
The left side is at least four, so $i\ge2$. Now $b\le8$,
giving $k\ge2$ and increasing the lower bound to five.
Consequently $i=3$, whence $u=1$ by (4). In (7) the left
side is $11+(c-r)+(k-1)$, so equality holds. Thus
$c=2$, $r=1$, $k=2$, $\varepsilon=1$, $j=5$, $v=1$,
$q=4$. In particular there are four matched doubles, using
all four pivots. Their spans are equal by (8).

Write the retained path as $P_0,\ldots,P_5$. Since an
active minimum pair requires leaf siblings, the one added
leaf must be at $P_1$ or $P_4$. In particular $P_2,P_3$
have original degree two. The unit bound is exactly twenty,
so their switch gives $P_1P_4=1$. This uses the **original**
switch; we need no switch assumption at a pivot with an
omitted mate. Again all hypotheses of §1 hold.

In both long-path cases there are now seven diameter pairs
and at least eight lengths below one by (1). Removing the
diameter, unit and minimum pairs leaves at most
$171-7-20-20=124$ pairs for at least seven lengths strictly
between $m$ and one. Some such length has multiplicity at
most $\lfloor124/7\rfloor=17$. This proves the theorem.
$\square$

## Reproduction

The optional [diagnostic](verify.py) enumerates the necessary
count rows, checks all seven matched-index choices of §1,
and reconstructs the switch corners directly in the cyclic
orders of the long-path cases. It includes exact rational
bounds and algebraic spot checks of the chord identities.
It is not a proof-assistant formalization.

Run `python3 -IB verify.py | cmp - replay.txt` here with assertions;
the [replay](replay.txt) records the five candidate rows before
the last geometric steps. Inputs and comparisons were read at
[af665a0](https://github.com/blakestone-x/math/tree/af665a01c97e6e1b093da8dd421caeca35f26ec4/Erdos-132-convex-lattice).
