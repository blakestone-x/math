# Two four-vertex diameter paths with cuts: strict gap at order nineteen

**Theorem.** Let nineteen distinct planar points have at least eleven
strict convex-hull vertices. Suppose the diameter graph consists of
two disjoint paths on four vertices each and eleven isolates.
Normalize the second-largest distinct distance to one, and assume
some pair of diameter isolates is a unit apart. Write $D$ for the
diameter and $m$ for the minimum. If
$$
               m<w:=\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then two distinct distances occur at most nineteen times each,
counting unordered pairs.

We use the original eight diameter endpoints and the actual cuts,
without pruning vertices. The argument does not use the extra
strict hull vertices in the stated range. It does not address
$m\ge w$, sets without cuts, or the unrestricted conjecture.

Suppose otherwise. The six diameter pairs already give one rare
length. Therefore **every** other realized distance occurs at
least twenty times. In particular there are at most seven low
lengths (those below one), since $6+9\cdot20>171$. By
[1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
every successive ratio up to one is less than two. The low
lengths thus belong to a list
$$
       0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                         \lambda_{j+1}\le2\lambda_j;
$$
prepend halvings if necessary.

## 1. Scale from four matching edges and one cut

Call a unit pair of isolates a **cut**. Take the four disjoint
diameters of the perfect matching on the two paths, and one cut.
Define
$$
   a=\arccos((1+1/D)/2),\qquad h=\arccos(1/D),\qquad
   t=\arccos((3-D^2)/(2D)).
$$
Here $1<D\le2$ by the triangle inequality through an isolate.
For two of the diameters orient their vectors at their smaller
line angle $\omega$ and exchange heads. Their sum has norm
$2D\cos(\omega/2)$, bounded by the sum of the exchanged lengths.
That sum is at most $D+1$ within a path (no four-cycle), at
most two across paths. Thus the smaller line angle is at least
$2a$ or $2h$, respectively. For the cut and a diameter, both
exchanged lengths are at most one because each involves an
isolate. Hence $D^2+1+2D\cos\omega\le4$, giving $\omega\ge t$.

The five directions modulo $\pi$ are distinct. Two consecutive
gaps in the sense of incidence are at the cut, and at least one
of the three remaining gaps is between different paths. Each
cyclic gap is at least the corresponding smaller line angle.
Since $h\ge a$, we obtain
$$
                    4a+2h+2t\le\pi .
$$
All three angles increase with $D$. At $D=1.09$ they exceed
$.288,.409,.589$ respectively (use
$\cos x\ge1-x^2/2+x^4/24-x^6/720$ at those arguments).
The resulting lower bound $3.148$ exceeds $22/7$. Consequently
$$
              D<1.09,\qquad w<.103,\qquad 9m<1.             \tag{1}
$$
For the second inequality use $w^2+\sqrt3w=D^2-1$.

## 2. Unit ledger and exact contact slots

Write $A$ for the eight active sites (diameter endpoints), $B$
for isolates with a unit partner, and $I$ for the other isolates.
Put $i=|I|,\ b=|B|=11-i$. Write $C\subset B$ for the $c$ cut
endpoints and $E=B\setminus C$. Let $g$ be the number of
components of the cut graph on $C$.

Use the original-site ledger
[1960 §§1–2](../unit-cut-diameter-component-ledger-1960/theorem.md).
Each cut crosses every diameter and every disjoint unit pair.
Label the two chains of actives on its sides, in forward cyclic
order, $0123$ and $4567$. Indeed, each path splits into two and
two; the disjoint diameters of the matching must be in the same
order on both chains. In the two-chain grid all diameter cells
are coordinatewise ordered since disjoint diameters cross.
Thus the matching is $04,15,26,37$, and the extra edge within
each component joins successive matched pairs: a skipped matching
cell would be incomparable. The components therefore comprise
the first two and the last two matching cells. We have exactly
$$
 04,15,\ \text{one of }14,05;\qquad
 26,37,\ \text{one of }36,27
$$
as diameters. A pair name indicates two labels, not an integer.

There are two possible jumps for cuts. The first, across gaps
$34$ and $70$, is occupied by labeling. The second, across gaps
$12$ and $56$, may or may not be occupied. Let $q=1,2$ be the
number occupied. The ledger gives $c-g$ cuts, $g\ge q,\ c\ge 2q$.
At each occupied jump there are four possible **arms**, meaning
unit pairs from a cut endpoint to an active: the first endpoint
in one gap can meet the start of the opposite gap, and the last
can meet its end, in both directions. Thus if each list is a
singleton and all arms present, the cut endpoints have these
active supports:
$$
\begin{array}{c|c|c}
 \text{endpoint}&\text{gap}&\text{supports}\\ \hline
 X&34&7,0\\
 Y&70&3,4\\
 U&12&5,6\\
 V&56&1,2
\end{array}
$$
The last two rows are only for $q=2$. Let $f$ be the total
number of missing arms. Active unit pairs (**marks**) can be
only the unused corner from each of $14,05$ and $36,27$, and,
if $q=1$, the two vacant legs $16,25$. These are exactly the
switch and vacant-jump slots of 1960. Write $u$ for the number
of missing marks out of $6-2q$ slots.

Every site in $E$ has one or two unit partners, all active.
To see the double slots explicitly, intersect the closed unit
disks of $A$. This intersection has interior by taking the
midpoint of any two distinct isolates. Every center is extreme
in a mate's fan (each mate has at most two neighbors). By
[2255 §2](../fixed-diameter-polygon-second-rank-optimum-2255/theorem.md)
all eight circles provide positive arcs, with no triple junction.
The arcs follow active cyclic order: at a tight point $Z$ for
center $P$, the reversed normal $P-Z$ strictly exposes $P$ among
the centers by the other disk inequalities. Hence each double
is at a junction of consecutive centers. At most one double
occupies any pair: the two unit circle intersections for a low
span would be more than one apart. Consecutive spans are low by
the diameter and mark lists. Both support segments must cross each
cut, putting the supports on its same side. The available slots are
therefore
$$
 \underbrace{01,45,\quad23,67}_{\text{seams, two per path}},
       \qquad \underbrace{12,56}_{\text{ordinary, only if }q=1}.
$$
Let $s,o$ be the numbers of occupied seam and ordinary slots,
and $j=s+o$. In particular $s\le4,\ o\le4-2q$.
Counting unit pairs gives
$$
 20\le (6-2q-u)+(4q-f)+(c-g)+(11-i-c)+j,
 \qquad j\ge 3-q+i+u+f+(g-q).                              \tag{2}
$$
Also $c+j\le11-i$. At $q=1$ these inequalities give
$2+(2+i)\le11-i$, at $q=2$ they give $4+(1+i)\le11-i$.
Thus $i\le3$ throughout.

## 3. Minimum paths force two colors

By [2106, Theorem 1](../minimum-distance-rarity-supported-forests-2106/theorem.md)
there is no active-active minimum pair: $D<5/4$, $m<w$,
the graph is a forest and no two leaves have the same mate.
Apply [2221, mixed theorem (a)](../strict-gap-matched-seam-geometry-2221/mixed.md),
using both nontrivial components and (1).

* The $F$ minimum pairs from $A$ to $B$ form a matching. Call
  such an active **attached** and its $B$ partner its image.
  Every unit support of the image must be a diameter mate of the
  attached active. No cut endpoint can be an image, since it has
  an inactive support. No ordinary double can be an image since
  its supports are in different components. Hence
  $F\le\min(8,b-c-o)$.
* The minimum graph on $B$ is a union of $k\ge1$ paths,
  including isolated sites: its maximum degree is two and it
  has no cycle of order at most eleven. There are $b-k$ edges.
  If $i\ge1$, then $b\le10$. In a single path every two of its
  sites would have distance at most $(b-1)m\le9m<1$, impossible
  for a cut. Thus $k\ge2$ whenever $i\ge1$.
* If $\tau$ is the vertex-cover number of the minimum graph on
  $I$, the number of minimum edges from $I$ to $A\cup B$ is
  at most $3i-\tau$. Internal edges of $I$ number at most
  $\tau+[i=3]$ on at most three vertices (check zero through
  three edges).

Consequently
$$
                   20\le F+b-k+3i+[i=3].                    \tag{3}
$$
For $i=0$ the right side is at most $8+11-1=18$; for $i=1$
it is at most $8+10-2+3=19$.

When $i\ge2$ and $k=2$, color the cut endpoints and attached
actives according to which minimum path contains the endpoint
itself or the active's image, respectively. A path contains
at most $b-1\le8$ sites because the other is nonempty. Thus
two labels of the same color are at distance at most
$7m+2m<1$, allowing the two attachment displacements. **Every
diameter and every unit pair on the colored labels must join
opposite colors.**

### Two unsupported sites

Here $b=9$, and (3) gives $F\ge5+k\ge7$. Since
$F\le9-c-o\le7$, necessarily $q=1,\ c=2,\ o=0,\ k=2,\ F=7$.
By (2) and $s\le4$, all four seams, all arms and all marks are
present. Only one active is uncolored.

Each path together with its hinge mark gives a complete
bipartite graph between $01$ and $45$, or between $23$ and
$67$. Deleting one label leaves both graphs connected, each
with both parts nonempty. Since at least one of the two disjoint
legs $16,25$ remains, the surviving labels of $0123$ have one
color and those of $4567$ the other. But the endpoints $X,Y$
require $7,0$ to have the same color when both survive, and
likewise $3,4$. At least one of these two disjoint pairs survives,
a contradiction.

### Three unsupported sites, both jumps

Here $b=8$. By (2), $j=s=4$, every mark and arm is present,
and $c=4$. From (3), $4\ge F\ge2+k\ge4$, so $k=2$.
The four images are exactly the seam doubles. Their four attached
actives must be the common mates of their support pairs, namely
the ends of the two central diameter edges: $14$ or $05$, and
$36$ or $27$.

The cuts give $X,Y$ opposite colors and $U,V$ opposite colors.
If $14$ is central then $1,4$ are opposite, and the arms to
$V,Y$ force $V,Y$ opposite. If $05$ is central the arms to
$X,U$ force $X,U$ opposite. Either way $Y,U$ have the **same**
color. For the other central edge $36$ the arms to $Y,U$ force
$Y,U$ opposite; for $27$ the arms to $V,X$ force $V,X$ opposite,
again making $Y,U$ **opposite**. This is impossible.

## 4. Three unsupported sites, one jump

Now $j\ge5+u$ and $c\le8-j\le3$. The two lists of the occupied
jump are nonempty, hence one is a singleton. Omit that cut
endpoint. The ten remaining isolates are mutually low, are within
one of every active, and include every double in $E$.

Use only the **local claim** of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md),
not its nine-hull application. Its diameter bound $1<D\le6/5$
and low palette follow from (1) and the opening paragraph.
In a cyclic reading $B',P,K,F',Q,R$ (either orientation) the
three indicated diameter pairs are $B'F',PQ,KR$. In the table
these are matching edges, and additional diameters are allowed.
The required occupied low spans $B'P,F'Q,PK$ supply three
distinct sites among the ten with exactly those respective unit
contacts within the six letters, since they are actual doubles in
$E$. The local claim forbids both $B'Q,PF'$ from being unit.

    Reading      Required slots      Forbidden unit pairs
    012456       01 45 12             05 14
    456012       45 01 56             14 05
    321765       23 67 12             36 27
    765321       67 23 56             27 36

At least one ordinary slot is occupied since $j\ge5$. Every
path with both seams occupied therefore loses its hinge mark,
regardless of which of the two forbidden pairs is its central
diameter. At least $s-2$ paths have both seams occupied; hence
$u\ge s-2$. It follows that $j-u\le2+o\le4$, contradicting
$j-u\ge5$. This exhausts (3) and proves the theorem. $\square$

## Reproduction and scope

Run **python3 -IB verify.py** with assertions enabled and compare
to [replay.txt](replay.txt). The diagnostic checks the rational
scale estimates, matching orders, ledger implications, local
readings and coloring obstructions. It does not reprove the
cited local interval computation or certify geometric realizability.
The linked inputs were read at
[commit b1938aa](https://github.com/blakestone-x/math/tree/b1938aa83a8485ebd71c83c6ad68e8078ee57016/Erdos-132-convex-lattice).
No claim of novelty, formalization or external peer review is made.
