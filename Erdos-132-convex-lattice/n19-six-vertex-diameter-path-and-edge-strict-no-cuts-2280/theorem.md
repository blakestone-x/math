# A six-vertex diameter path and a disjoint edge: the strict no-cut case

**Theorem.** Let nineteen distinct planar sites have at least nine
strict convex-hull vertices. Suppose their diameter graph consists
of a six-vertex path, a disjoint edge and eleven isolated vertices.
Scale the second-largest distinct distance to one. Suppose no two
diameter isolates are a unit apart, and let the diameter $D$ and
minimum distance $m$ satisfy
$$
             m<w:=\sqrt{D^2-1/4}-\sqrt3/2 .
$$
Then two different positive distances occur on at most nineteen
unordered pairs each.

The key tradeoff is between unit contacts inside and outside the
diameter graph. An extra double contact can cost one or even two
potential unit edges. In the equality case we use the **minimum**
graph: its supported paths would have to separate a set of odd cycles.
We do not assert rarity of the third-largest length. The proof uses
the computer-assisted **local** obstruction of
[1838](../n19-h9-five-centers-strict-gap-excluded-1838/theorem.md).
The argument below requires only eight explicit applications, not
a new interval search. It does not address unit cuts, the weak gap
or the full nineteen-point conjecture.

## 1. The active polygon and its marks

Suppose otherwise. There are six diameter pairs, so every other
length has multiplicity at least twenty. Since $9\cdot20+6>171$,
there are at most seven **low** lengths (strictly below one).
By [1319](../rich-planar-distance-sharp-gap-1319/theorem.md)
successive lengths up to one have ratio at most two. Thus the low
lengths belong to a list
$$
  0<\lambda_1<\cdots<\lambda_7<\lambda_8=1,\qquad
                  \lambda_{r+1}\le 2\lambda_r .
$$
If necessary prepend successive halvings below the smallest length.

Write $A$ for the eight diameter endpoints, called active. Each is
strictly extreme by the diameter disk at its mate. Two disjoint
diameters must cross: otherwise the crossing diagonals on their
four vertices would have strictly greater sum. Label the path
$0,4,1,5,2,6$ and the edge $37$, with $xy$ denoting an unordered
pair. Up to reflection and naming the two ends of the edge the
cyclic order is
$$
                      0,1,2,3,4,5,6,7 .
$$
Indeed $37$ separates $0,1,2$ from $4,5,6$. The matching
$04,15,26$ forces corresponding orders along those two arcs, both
read in the same cyclic direction. Crossing of $14$ with $26$
prevents $2$ from being the middle of the first triple; crossing
of $25$ with $04$ prevents $0$ from being the middle.

Call active unit pairs marks. Their set $M$ is contained in
$$
                 M_0=\{03,05,16,24,27,36,47\}.
$$
In fact if a mark is disjoint from and does not cross some edge of
the perfect matching $04,15,26,37$, the two crossing diagonals on
these four letters must both be diameters, by strict diagonal sum.
This gives a three-edge diameter path between the marked ends,
allowing only $05,24,16$. Otherwise the mark meets all four
matching edges, so it has cyclic separation at least three: two
of those edges must cross it. Separation four is a diameter;
at separation three remove the diameters $14,25$ to obtain the
other possibilities above.

**Scale.** The four matching directions, modulo $\pi$, have at
least two cyclic gaps between components. For two disjoint
diameters oriented at the smaller line angle $\omega$, exchange
their heads. The sum vector has length $2D\cos(\omega/2)$; the
two exchanged lengths sum to at most two across components and
at most $D+1$ within a component (otherwise a four-cycle).
Consequently
$$
 4c+4d\le\pi,\qquad
 c=\arccos(1/D),\quad d=\arccos((1+1/D)/2).
$$
Here a gap is at least the smaller line angle, and $c\ge d$.
At $D=28/25$,
$\cos(c+d)=(1325-\sqrt{159\cdot327})/1568<7/10<1/\sqrt2$;
both angles increase with $D$. Hence
$$
      D<1.12,\qquad 7m<1,\qquad 8m<D.                         \tag{1}
$$
Indeed $\sqrt{D^2-1/4}>\sqrt3 D/2$, so rationalizing gives
$w=(D^2-1)/(\sqrt{D^2-1/4}+\sqrt3/2)<2(D-1)/\sqrt3$;
use $D-1<3/25$ and $1-1/D<3/28$.

## 2. Cost of a third double

Split the eleven inactive sites into $B$ with a unit partner,
and $I$ without. Set $i=|I|$ and $b=|B|=11-i$. All supports
(unit partners) of a site of $B$ are active by the no-cut
assumption; there are at most two by the abstract local theorem
of [1030](../second-distance-local-degree2-1030/README.md).
Call a site with two supports a double.

The doubles occupy distinct gaps between successive active letters.
Here is the disk argument, as in
[2229 §2](../n19-h9-two-components-eight-active-strict-2229/theorem.md),
with all eight letters retained. The intersection $K$ of their closed
unit disks has a strict interior point, the midpoint of any two
inactive sites. For any active $Z$, take a diameter mate $P$.
If $P$ has no other mate it violates only the disk at $Z$.
Otherwise let $R$ be its other mate and put $F=(1-t)P+tR$,
$t=1-1/D$. Then
$$
 FR=1,\quad FP=D-1,\quad FZ^2=1+tRZ^2>1,\quad
 FV^2\le 1-t+t^2D^2<1 \quad(V\in A\setminus\{P,R,Z\}),
$$
by the squared-distance identity for a convex average, $PV\le1$
and $D(D-1)<1$. Moving the violating point toward the strict
interior point until it enters the disk at $Z$ gives a boundary
point strict in all other disks.

Thus each circle supplies a positive arc, connected since each
other disk cuts a short arc. At an interior point $X$ of the
arc at $Z$, the negative outward normal $Z-X$ strictly exposes
$Z$ among the active letters. The cyclic order of normals therefore
puts the arcs in active order. At a double the two circles intersect
transversely and all other disk inequalities are strict; it is the
transition between those two arcs. With eight positive arcs each
gap occurs at most once.

Divide the gaps into the four **seams** $S$ (ends have a common
diameter mate) and the four **ordinary** gaps $O$:
$$
             S=\{01,45,12,56\},\qquad O=\{07,34,23,67\}.
$$
All are low by §1. Write $s,o$ for the numbers of occupied
seams and ordinary gaps, and $u=7-|M|$ for the missing marks.
The number of unit pairs is $7-u+b+s+o$, so
$$
                         2+i\le s+o-u .                        \tag{2}
$$

We use the **six-letter local claim** of 1838, not its nonagon
consequence. Read $B',P,K',F,Q,R$ in cyclic order, allowing
reflection, with $B'F,PQ,K'R$ diameters. If the three low gaps
$B'P,FQ,PK'$ are occupied, neither $B'Q$ nor $PF$ can be a mark.
Indeed all eleven inactive sites are mutually low and at most
one from these six active letters. Choose the three actual
doubles at the indicated gaps and any seven of the other eight
inactive sites. The three have exactly the indicated supports
among the six; the ten sites meet every local contact and
separation hypothesis. Section 1 supplies the low list and
$D<6/5$. The claim allows additional diameters among the six.
No count of nonvertices or of centers is needed.

Here are the readings, listing only the forbidden pairs from $M_0$;
the three required gaps are displayed without regard to order.

    B' P K' F Q R     occupied gaps       forbidden marks
       012456           01 45 12                05
       456012           01 45 56                05
       210654           12 56 01                16
       654210           12 56 45                16
       432075           07 34 23                03 47
       076432           07 34 67                03 47
       234670           23 67 34                27 36
       670234           23 67 07                27 36

Three occupied seams cost at least one mark and four cost two.
Three occupied ordinary gaps cost at least two other marks and
four cost four. Therefore
$$
 u\ge (s-2)_+ + 2(o-2)_+,\qquad s+o-u\le4,                    \tag{3}
$$
where $x_+=\max(x,0)$. In particular $i\le2$. For $i=2$, equality
in (2)–(3) requires $o=2$, $s\ge2$ and exactly the seam penalties:
$$
 \{03,24,27,36,47\}\subseteq M,\qquad
 05\notin M\Rightarrow 01\text{ occupied},\qquad
 16\notin M\Rightarrow 56\text{ occupied}.                    \tag{4}
$$
Indeed no extra mark can be missing beyond those forced by the
first four rows.

## 3. Packing the minimum matches

There are no active minimum pairs by
[2106, Theorem 1](../minimum-distance-rarity-supported-forests-2106/theorem.md):
$D<5/4$, $m<w$ and no two leaves have the same diameter mate.
Use [2221, mixed theorem](../strict-gap-matched-seam-geometry-2221/mixed.md),
case (a), applicable by (1) and the two components.

* The $q$ minimum pairs between $A$ and $B$ form a matching. If
  $P\in A$ is matched to $X\in B$, each support of $X$ is a
  diameter mate of $P$. Thus **ordinary doubles are unmatched**.
* The minimum graph on $B$ consists of $k\ge1$ paths, counting
  isolated sites, with $b-k$ edges. Indeed its maximum degree
  is two and it has no cycle of order at most eleven.
* The total number of minimum pairs incident to $I$ is at most
  $3i$. The mixed theorem gives at most $3i-\tau$ from $I$ to
  $A\cup B$, where $\tau$ is the minimum vertex-cover size on
  $I$. For $i\le2$ the number of internal minimum edges equals
  $\tau$.

Since the minimum occurs at least twenty times,
$$
           20\le q+b-k+3i,\qquad 9-2i+k\le q\le8 .           \tag{5}
$$
For two matched active sites whose matches lie on the same
path, a diameter requires their positions to differ by at least
seven, a mark by at least six. Otherwise the path and the two
matches give a shortcut by (1). A support of a site on the path
cannot be matched within six steps of that site either, since
$7m<1$. These are ordinary path distances; no assumption about
unrecorded edges between components is needed.

The case $i=0$ contradicts (5). If $i=1$, then $k=1,q=8$.
All four edges of the active perfect matching have both ends
matched. On the path of ten sites, numbered $0$ through $9$,
only six positions can be at least seven steps from another
position: $0,1,2,7,8,9$. Eight distinct positions are needed.

Hence $i=2$ and $b=9$. By §2 there are two unmatched ordinary
doubles, so $q\le7$ and $k\le2$ by (5).

**One path.** At least six active sites are matched. At least
two of the four disjoint diameters thus have both ends matched.
On a nine-site path the four positions of these matches must be
$0,1,7,8$, the only ones permitting separation at least seven.
Both ordinary doubles are in positions $2$ through $6$, within
six steps of every match. Their supports are therefore all
unmatched. The two distinct gaps need at least three distinct
supports, but at most two active sites are unmatched.

**Two paths.** Here $q=7$, so every site of $B$ except the two
ordinary doubles is matched. At least three disjoint diameters
have both ends matched. If the longer path has $r=7$ or $8$
sites, at least $3-(9-r)$ of these diameters have both matches
on that path. At $r=7$ no pair there can be seven steps apart,
and at $r=8$ only one such pair exists. Hence both paths have
at most six sites.

Color the seven matched active letters by the path containing
their match. All marks and diameters among these seven letters
join opposite colors by (1). The omitted letter must therefore
belong to every odd cycle of the active diameter-and-mark graph.
By (4) two such cycles are
$$
                       2472,\qquad 240362 .
$$
Their only common letters are $2,4$.

* If $2$ is omitted, the cycle $163041$ would avoid it if $16$
  were marked. So $56$ is occupied by (4). Its double is matched,
  and the only common diameter mate of $5,6$ is $2$, a contradiction.
* If $4$ is omitted, use the cycle $052630$ when $05$ is marked.
  Otherwise $01$ is occupied, and its matched double forces $4$.

This exhausts the possibilities and proves the theorem. $\square$

## Diagnostic and scope

Run `python3 -IB verify.py | cmp - replay.txt` in this directory.
The standard-library diagnostic checks the possible cyclic orders,
the mark superset, the rational scale guards, the eight readings
and the consequences of their implications for all $2^{15}$ mark
and gap masks. It also tests the two-path coloring obstruction and
the endpoint counts. The 66 score-four masks are combinatorial
possibilities before the minimum argument, not realizations.
This diagnostic supplements the proof; it does not recertify the
interval computation in 1838 or constitute formal verification.

The linked inputs were read at
[commit dbc4137](https://github.com/blakestone-x/math/tree/dbc4137f03d35c208495fb8eb2623bcbf4227971/Erdos-132-convex-lattice).
