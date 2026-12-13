# Six centers and six hull marks force a weak gap and an active octagon

**Theorem.** In the nineteen-point exactly-nine-distance
counterexample setting of Erdős–Pach #132, suppose the strict
hull has nine vertices, exactly six of them have second-length
contacts to nonvertices, and exactly six hull pairs have the
second length. Normalize that length to one; call a unit hull
pair a mark. Write D for the diameter, m for the minimum.
Then
```
                      D²−1 ≤ m²+√3 m .
```
There are **exactly eight diameter endpoints**. Their induced
diameter and mark counts are either (4,4) or (5,5), with
diameter edges 04,15,26,37 in cyclic order and the extra
edge 03 in the latter case, up to symmetry. The sole inactive
hull vertex has two unit contacts to this octagon in the
first case and one in the second.

More precisely there are 427 necessary labeled rows in the
convention below, projecting to 40 decorated octagon types.
Of those rows 424 have full support and only three have one
unsupported nonvertex, the latter all with (4,4). There is
no claim of realizability or an exclusion of these rows.
Seven hull marks are outside the scope here.

## Occupations

Use [1825](../n19-h9-six-centers-at-least-six-hull-marks-1825/theorem.md)
and the predecessors there. Let H be the nine strict hull
vertices, I the ten nonvertices, A the active vertices (diameter
endpoints), Z=H−A, C the six centers with unit contacts to I.
Diameter edges are G and marks L. Write t,j for the numbers
in I with zero and two unit contacts. We have C⊆A, |A|≥8,
D<6/5 and 4+t≤j≤5, with t=0 implying j≤4. Thus j=4+t
and t is zero or one. All distances within I or from I to
Z are low (strictly below one); all from I to H are at most
one. The seven low lengths have successive ratio through
one at most two by [1319](../rich-planar-distance-sharp-gap-1319/theorem.md).

In cyclic order on C the only possible **induced** diameter
lists, up to symmetry, are
```
                   0: 02,13   1: 02,14   2: 03,14 .
```
By 1825 only type 0 can have t=1 or the strict gap
D²−1>m²+√3 m. In the strict gap t=1 is required by
[1725](../n19-h9-six-centers-strict-gap-needs-unsupported-1725/theorem.md).

Apply the disk reductions of
[1766](../n19-h9-five-centers-full-occupation-excluded-1766/theorem.md)
and [1819](../n19-h9-five-centers-weak-gap-four-doubles-excluded-1819/theorem.md),
not their five-center conclusions. Delete the intermediate
diameter neighbors in each fan (order cyclically starting
after its pivot) from A. The deleted disks strictly contain
the intersection of the remaining unit disks, so no center
is deleted. The remaining list has size at least six and
D(D−1)<1, hence by the insertion argument of 1766 every
remaining disk has a positive short arc in this intersection,
in cyclic order, with just two supporting circles at each
transition. A double contact in I is such a transition,
on successive surviving vertices that are also successive
in C. No transition repeats. The possible vertex of Z lies
in the intersection and has at most two mark neighbors,
all surviving. If it has two, adjoin that further actual
transition to the chosen j, giving a set V. In particular
this transition cannot already be one of the j.

## Incidence convention and tests

A raw label fixes C₀ at position zero of H, places C₁,…,C₅
in increasing order, specifies G,L and chooses j slots in
the six cyclic center gaps. All labels are counted without
further symmetry removal.

* Extend the stated induced edges by arbitrary pairs with
  at least one noncenter endpoint. Disjoint diameters must
  cross; require C active and |A|≥8. Choose six marks off G.
  For two disjoint noncrossing edges, a diameter and mark
  require two diameter diagonals, two marks require at least
  one, by strict diagonal sum. At an active vertex a marked
  neighbor intermediate among all its mark and diameter rays
  cannot be a center, by the radial projection argument of
  1766. Apply the preceding fan and occupation tests.
* In the weak gap reject an unmarked occupied I slot whose
  ends have a common diameter partner. The census checks
  that G has no diameter triangle, so their separation x is
  low. The farther circle intersection is over one from the
  common partner, and the nearer gives
  ```
   √(D²−x²/4)−√(1−x²/4) < √(D²−1/4)−√3/2 ≤ m,
  ```
  impossible as in 1825. No such filter is used for the
  strict-gap ledger.

We now test the two regimes separately.

**Strict.** Use the minimum budget in
[1795](../n19-h9-six-centers-separated-isolates-path-excluded-1795/theorem.md),
not its case-specific conclusion. Its hypotheses here are
six centers, the strict gap and exactly one unsupported site.
If F consists of those active vertices without a diameter
partner in C, and h(S) counts H-sides within S with identical
singleton diameter neighbor sets at the two ends, require
```
                |F| ≤ h(F)+h(A−F)+|Z|.
```
This removes 4,286 of 4,643 labels.

**Weak.** Try every induced matching of four diameters,
i.e. their eight endpoints have no other diameter among
them. Keep the marks and members of V having both ends in
that octagon. There are at least ten sites outside these
eight, mutually low and at most one from each endpoint:
use I and any Z. For each kept transition its actual site
has exactly the stated two unit contacts to the eight.
Consequently:

* With six internal marks and at least three kept transitions
  apply [1794](../matched-octagon-three-junction-mark-cap-1794/theorem.md).
* With five internal marks and at least four kept transitions
  apply the **local theorem** of
  [1803](../n19-h9-five-centers-pure-matching-excluded-1803/theorem.md).
  Its lower bound on m follows by solving the weak inequality.
  The kept transitions must be contained in a rotation or
  reflection of the slots 0,7,2,5 or 0,2,4,6, where slot i
  means pair i,i+1 modulo eight. Reversal adds the rotations
  of 0,1,3,6. In particular five transitions are impossible.

**Both.** For every induced matching of three diameters
try all cyclic readings B,P,K,F,Q,O in both directions;
the three diameters are necessarily BF,PQ,KO by crossing.
If BP,FQ,PK are low and belong to V, both BQ and PF
must be low by
[1832](../three-diameter-three-junction-mark-obstruction-1832/theorem.md).
Indeed their three actual contacts can be included in ten
sites chosen from I∪Z, mutually low and at most one from the
six letters. This closes all 357 remaining strict labels.

## Replay

With Python 3 and assertions enabled run
```sh
python3 -B masks.py | diff -u replay.txt -
```
The weak census starts with 17,326 labels. Only 427 remain:
every one has |A|=8 and the stated internal counts.
In replay.txt after the stage totals, each line prints t,
diameters on A, V, marks on A, and raw multiplicity. Each
list is a concatenation of sorted digit pairs; take the least
triple of lists over the sixteen octagon symmetries, retaining
t separately. This forgets C and the distinction between I
and Z in V, so the 40 types are **not** a dihedral quotient
of the full nonagon data. Use `--ledger` for all retained
raw labels (type, t, C, G, L, selected center-gap indices,
then the projected triple). These are necessary tests only;
no interval certificate is rerun here.
