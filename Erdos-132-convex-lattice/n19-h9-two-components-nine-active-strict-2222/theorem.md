# Two diameter components on a fully active strict nonagon

**Theorem.** Suppose nineteen distinct planar points determine
exactly nine distinct distances and have exactly nine strict
convex-hull vertices. Suppose all nine are diameter endpoints and
the diameter graph is a forest with two nontrivial components.
Normalize the two largest lengths to $D>1$ and $1$. If the minimum
length satisfies
$$
                   m<\sqrt{D^2-1/4}-\sqrt3/2 ,
$$
then at least two realized lengths occur on at most nineteen
unordered pairs each.

The proof below is computer-assisted, with a purely combinatorial
search and an analytic treatment of its last record. It does not
cover eight diameter endpoints, one component, or other hull sizes.
No realizability is inferred from the symbolic search.

## 1. Counts at the two ends

Suppose not. There are seven diameter pairs and every other length
occurs on at least twenty pairs. Use [2221](../strict-gap-matched-seam-geometry-2221/theorem.md)
and its [mixed theorem](../strict-gap-matched-seam-geometry-2221/mixed.md).
In their notation $A$ consists of the nine strict vertices.
The ten nonvertices split into $B$ with a unit support, and $I$
with none. Every unit pair touches $A$. A mark is a unit
pair in $A$; let $e$ be their number. Exactly seven active
vertices are centers, meaning that they have a unit contact in $B$.
A $B$ site has one or two supports. Write $b=|B|,\ i=|I|$,
and let $j$ count sites with two supports, called doubles.
Thus $i\le3,\ b=10-i$, and
$$
                       20\le e+b+j,\qquad e\le7.                 \tag{1}
$$

Use $e_m$ for minimum pair counts. The minimum graph on $B$
is a union of paths (isolated vertices allowed); let $k\ge1$ be
its number of components. Set $\varepsilon=e_m(A)$ and
$q=e_m(A,B)$. On $I$, write $\ell$ for the minimum edge count
and $\tau$ for the minimum vertex-cover size. Then
$\ell-\tau\le[i=3]$ by inspecting graphs on at most three vertices.
By the mixed theorem,
$$
 20\le\mu(m)\le \varepsilon+q+b-k+3i-\tau+\ell,\qquad
           \varepsilon+q\ \ge\ 10-2i+k-[i=3].                   \tag{2}
$$
Here $\varepsilon\le f\le3$, counting only consecutive leaf
siblings as in 2221 §1. Thus $q\ge1$, implying
$m\ge\sigma=D-1$ by comparison to a diameter mate. All the
matched-shift and noncontact tests of 2221 apply. In particular
the scale is $D\le1.16$ and part 4 of the mixed theorem applies.

## 2. How to encode the support order

Use the original cyclic labels $0,\ldots,8$ on $A$.
At each pivot order its diameter mates cyclically starting after
the pivot. Delete intermediate fan mates to get $W$, the reduced
active list. By 2221 §1 every center survives. The unit disks
at the deleted vertices strictly contain the intersection $K$
of those at $W$. We review the positive-arc argument (cf.
[1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md))
to specify the exact order used in the search. It does not use
a weak-gap exclusion of seam contacts.

The ten nonvertices lie in $K$ and the midpoint of any two is
strict in every disk. Every circle in the reduced list contributes
a positive boundary arc. Indeed take a retained vertex $Z$ and
retained diameter partner $P$. If $P$ has only $Z$ as retained
partner, $P$ violates just the disk at $Z$. If $P$ has another
retained partner $R$, put $l=1-1/D$ and $F=(1-l)P+lR$.
Then
$$
 FR=1,\quad FZ^2=1+l\,RZ^2>1,\quad FP=D-1<1 .
$$
At any other retained vertex $T$ we have
$FT^2\le1-l+l^2D^2<1$ since $PT\le1$ and $D(D-1)<1$.
In either case move the witness toward the strict midpoint;
upon entering the disk at $Z$ it is strict in every other disk.

Each such arc is connected, as each other disk cuts a short
arc on that circle. The arcs occur in center order: at an
interior point $X$ of an arc with center $U$, the negative
of its outward normal $X-U$ strictly exposes $U$ on the
reduced polygon. Thus the cyclic order of outward normals on
the boundary agrees with that of the centers. A single lies
on just its own arc, a double at a transverse transition of
consecutive arcs. A pair of arcs cannot meet in two separate
transitions in this list of at least seven positive arcs.
Consequently each occupied gap of $W$ between consecutive supports
represents just one double and the number of doubles is at most
seven (both ends of every used gap are centers). In particular
$e\ge3$ by (1).

One further eligibility test affects only the list of possible
centers. At an active $U$, no marked neighbor strictly
intermediate among the rays to all marked and diameter neighbors
is a center. Otherwise its supporting nonvertex would be
within one of all three original hull sites on the intermediate
and two bracketing rays, and of $U$. Project the two bracketing
sites to distance one along their rays. Both projections lie
in the unit disk about the nonvertex by convexity, and the
intermediate unit point is strictly inside by the short-arc
test, a contradiction. The rays all lie in an open semicircle
since $U$ is strict. This does not delete any more disks of $K$.

## 3. Complete enumeration of necessary records

[verify.py](verify.py) uses the following finite loops. There is
no floating-point decision, numerical root test or randomization.

1. **Diameters and marks.** Build every increasing list of seven
   chords on nine cyclic vertices with disjoint chords crossing.
   Require all vertices incident and exactly two components, so
   these are forests. Take the least diameter list under the
   eighteen cyclic and reversing permutations. Disjoint diameters
   must cross by strict diagonal sum. Retain $|W|\ge7$.
   Enumerate every subset of three through seven other chords
   for marks, requiring that for disjoint noncrossing chords the
   two crossing diagonals both be diameters for a diameter and a
   mark, and at least one be a diameter for two marks. Both follow
   from strict diagonal sum since only $D$ exceeds one. There is
   no further quotient of the decorations.
2. **Centers and supports.** Choose all seven-element eligible
   subsets $C$ of $W$ as in §2. Choose each set $J$ of occupied
   gaps of $W$ with both ends in $C$ and $j=|J|\ge10-e$.
   Choose $i=0,\ldots,3$ satisfying (1) and $j\le b$.
   An occupied gap whose ends have a common diameter mate is an
   occupied seam, since only the two extreme mates at that pivot
   survived. It forces its $B$ site to be matched at $m$ to the
   pivot by 2221 §3. Conversely any double with a match into $A$
   has such a common mate, by part 1 of the mixed theorem. Call
   the number of these forced matches $r$. Since at most $b-j$
   singles are matched, (2) requires
   $k\le f+r+b-j-10+2i+[i=3]$.
3. **Cyclic word.** Distribute $b-j$ singles among the seven
   circles of $C$, at least one at each center not already covered
   by $J$. All weak compositions after those required singles are
   used. Read these runs in order, appending the departing double
   after each run when its gap is occupied. These are the support
   lists of the $B$ sites in their cyclic order, by §2. Individual
   sites on a run are distinguished by index. Try each choice of
   $k$ breaks in this cyclic word for every positive allowed $k$.
   The minimum edges on $B$ must be precisely the unbroken steps:
   this is part 3 of the mixed theorem and there are $b-k$ edges.
   Write $d(x,y)$ for the step count along an unbroken path, or
   infinity between components (encoded by 99).
4. **Assignments.** If some support of $x$ and some support of
   $y$ form a diameter, require $d(x,y)>2$ by part 4 of the
   mixed theorem. Assign each forced double its required pivot.
   Allow each single either no match, or one diameter mate of its
   support, in every case forbidding active repetitions. These
   are necessary by part 1 of the mixed theorem. A match at
   $x$ to an active letter $P$ and a support $P$ at $y$ require
   $d(x,y)+1\ge L$ by the triangle inequality and (3) of 2221,
   where $L=8$ if a four-edge matching exists and $L=6$ otherwise.
   For matches at $x,y$ to letters forming a mark, require
   $d(x,y)+2\ge L$; for diameter mates require $d(x,y)+2\ge L+1$
   by $Lm<D$. Try every subset of the original sibling pairs as
   active minima, requiring (2). The early cardinality tests
   discard an assignment only if even counting every available
   remaining match and sibling pair would not suffice.
5. **Sibling and hinge tests.** Among selected sibling minima
   with both leaves matched into $B$, no two can share a leaf by
   2221 §3. If there is an occupied seam not itself a consecutive
   leaf-sibling pair, the common span exceeds $m$. In that case
   no occupied seam may be a selected sibling minimum, and two
   leaves forming a selected minimum cannot be matched at adjoining
   unbroken positions. Finally form the marked hinges of 2221 §4,
   using only edges whose two ends have original degree two.
   If some such hinge has both seams occupied, put into a test
   list all occupied seams and both seams of every such hinge
   with at least one occupied. None of the pairs in this list
   can have its two endpoints matched to adjoining unbroken
   positions with a common support, by that section.

Every realization supplies one of these records after a dihedral
choice of labels. No converse is needed. For example the test for
long chords uses only known lengths, not a guess for an unmarked
pair. Extra zero-contact sites and unmodeled minimum pairs involving
$I$ are covered in (1)–(2), not assumed absent.

## 4. Replay and the last record

Run `python3 -IB verify.py | cmp - replay.txt` in this
directory (standard library only). The [replay](replay.txt)
finds 30 diameter orbits before the seven-survivor filter, 25
afterward. With no stabilizer quotient the mark counts for
$e=3,4,5,6,7$ are $546,470,250,80,14$. There are 26,000 choices
through the center stage and 71,590 through the choice of $i$.
After the break and assignment comparisons there are 1,267
decorations, then 743 after the sibling tests and ten after the
marked hinges. The ten are listed explicitly in the replay, with
positions indexed from zero; each break is indexed by the site
immediately preceding it, and matches are (active letter, position).
These are not counts of geometric configurations.

All ten have the following common data, with $ab$ denoting the
pair of labels $a,b$:
```
diameters   03 04 05 16 27 28 38
marks       02 06 15 17 26 37 48
centers     0 1 3 5 6 7 8
doubles     01 35 56 67 78 08
i           3
AA minima   45
```

In each, the sites $X,Y$ at doubles $78,08$ respectively are
matched to $2,3$ and satisfy $XY=m$. This is also checked by the
Boolean at the end of the common record. Indeed both matched
pivots are forced; the fact that the step between them is unbroken
uses the enumeration.

Denote lengths by $d_{ab}$. Four disjoint diameters $04,16,27,38$
give $D<1.12,\ m<.14$ as in 2221 §1. At their common support
letter $8$, the rays to the matched letters $2,3$ have separation
at most $2\arcsin(m/2)+2t$, by the tilt $t$ of 2221 §3.
This last angle is below $\pi$ and $2D\sin t<m$, so
$$
 d_{23}\le2D\sin(\arcsin(m/2)+t)< (D+1)m<2.12m .
$$
The marked paths $4,0,3,8$ and $0,3,8,2$ have the same seam
length $d_{08}$ in their respective hinge identities. The
identity and strict monotonicity in 2221 §4 apply to the displayed
four vertices in each case: even though $0$ has another mate,
the identity only uses the three diameter edges, the unit link
and the same-side placement of the two free ends by crossing.
It follows that $d_{34}=d_{23}$. Since $d_{45}=m$, we get
$d_{35}<3.12m$. Now $35$ and $08$ are both occupied seams, so
$d_{08}=d_{35}$ by 2221 §3. The same hinge formula gives
$$
     p\le2d_{23}d_{08}<2(2.12)(3.12)m^2<m^2+\sqrt3m ,
$$
because $(2(2.12)(3.12)-1)(.14)=1.712032<\sqrt3$.
This contradicts the strict gap and finishes the proof. $\square$
