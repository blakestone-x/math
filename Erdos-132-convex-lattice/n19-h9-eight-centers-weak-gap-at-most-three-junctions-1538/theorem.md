# At most three occupied junctions under the weak gap

**Theorem.** Consider the exactly-nine-distance nineteen-point
counterexample setting of Erdős–Pach #132 with nine strict
hull vertices, eight centers and s≤13 spokes. Normalize the
second length to one. If the diameter D and minimum m satisfy
the weak gap

    m ≥ w(1),   w(h)=sqrt(D²−h²/4)−sqrt(1−h²/4),

then at most three junctions are occupied by nonvertices.

Consequently at **s=13**, writing t for the number of
unsupported nonvertices, any surviving configuration must
have one of these forms:

| t | Occupied junctions | Singles | Required gap |
|---:|---:|---:|---|
| 0 | 3 | 7 | weak |
| 1 | 4 | 5 | strict |
| 2 | 5 | 3 | strict |
| 3 | 6 | 1 | strict |

Indeed there are 10−t supported sites, each with one or
two supports, giving j=s−10+t occupied junctions and
10−t−j singles. Since 2j≤s we have j≤6. Full support
requires the weak gap by
[1537](../n19-h9-eight-centers-full-support-weak-gap-1537/theorem.md).
Thus for survivors at thirteen spokes, full support and
the weak gap are equivalent. This is a necessary condition,
not a claim that any of these types exists. A strict gap
means m<w(1); it does not assert that a pivot flank is
occupied.

## Reuse of local tests

As in 1537 take the cyclic hull 0,…,8, with centers
0,…,7, T=8 the vertex without a spoke to a nonvertex.
Marks are unit hull pairs. The unit length must occur
at least twenty times, so we need **at least seven
marks**. Each nonvertex pair is low (below one) whether
supported or not. All seven low lengths are in [1/128,1),
with the factor-two successor condition, including the step
to one. Each pivot has two center partners forming a flank
of length h<1. Its occupied junction would be at distance
w(h)<w(1), so every flank is vacant.

The three scans below use the exact graph, vacancy and
mark generators of their cited sources. They need no count
of singles. Disjoint diameters cross; all centers are active;
at most two center partners occur at a vertex and only T can
be intermediate in its radial diameter fan. Choose the
vacancies among the eight consecutive center pairs including
07, requiring them to include the flanks. Use the full mark
sets of sizes 7 to 10, not seven-edge subsets. The upper
bound, diagonal and radial tests and disk restrictions at
inactive T or a center with T as sole diameter partner are
those of
[1497](../n19-h9-eight-centers-six-marks-high-spoke-tail-1497/theorem.md).
An inactive T with two marks is itself a genuine additional
junction at that vacant pair, at low distance to every
nonvertex and to the other centers. Where used as an extra
site it is not counted among the hull letters in the
measured word. This never changes the number j counted in
the statement.

Here are the transfers; they apply the **local** tests of
earlier certificates, not their conclusions at fourteen
spokes. In particular, no test using the perimeter of a
ten-site supported layer is retained.

* **j=6.** Use the perimeter-free weak classifier of
  [1504](../n19-h9-eight-centers-fourteen-spokes-no-two-unsupported-1504/theorem.md).
  Its 4,193 assignments with at least seven marks all fail.
  The real occupied pairs give the single, side, arm, joint,
  flip, wing and opposed witnesses with the indicated extra
  contacts. The match calls have an induced matching on the
  eight centers and the additional restriction for match-gapQ;
  gapP and unprefixed opposed have the checked degree list
  of a three-vertex path and three isolated edges.
* **j=5.** Use only the first, perimeter-free weak scan of
  [1508](../n19-h9-eight-centers-fourteen-spokes-all-supported-1508/theorem.md).
  All 10,720 assignments fail already in this scan; the
  earlier 41 cases needing a second step had only six marks.
  In particular we do not invoke the two-long-sides or
  insertion argument from that step.
* **j=4.** Use
  [1512](../n19-h9-eight-centers-fourteen-spokes-no-double-base-full-1512/theorem.md)
  with its single/full witness function replaced by the
  single-only function of 1508. This disables the full
  perimeter chart even for a double-marked inactive T.
  Of 17,898 assignments, 16,496 fail the modified first
  test, 111 the second (opposite or short lift), and 1,167
  the third (238 D and 929 unit). The latter two modes
  use two actual junctions and a contact at E unshared
  with the other letters. E is a center, so this contact
  exists regardless of how many other sites are supported.

For j=4,5 the conditions on packing in the first scans
are unchanged; see the incidence certificates of
[1444](../n19-h9-five-second-pairs-eight-center-208-labels-1444/theorem.md).
In particular the path clip p=D²−1<1/6 uses the degree list
and weak gap. The matching clip p<43/250 uses the induced
diameter matching, with the extra angular inequality for
the gap and automatic matching calls at p>1/6. The
sparse and broad clips use the selected disjoint edges.
Arc directions, wraps and occupied versus unoccupied
pairs are tested on the same center and hull orders.
An automatic spoke is used only at a center and every
possible second support lies outside its word. Neither
the directions nor these required contacts need full support.

The 124 remaining j=4 masks take the following tests on
the original four occupied pairs.

* [1513](../n19-h9-eight-centers-fourteen-spokes-at-most-seven-marks-1513/theorem.md)
  excludes 92: 7 halfD, 33 halfU, 34 across, 8 new2 and
  10 new3. The half words check the unshared E contact;
  the chain words check the strict hull sides required by
  their width inequalities and the actual centers supplying
  the indicated contacts.
* [1515](../n19-h9-eight-centers-fourteen-spokes-exactly-six-marks-1515/theorem.md)
  excludes the final 32 seven-mark masks, 16,2,8,6 in
  modes 0,1,2,3 respectively. These use exactly the
  junction masks, strict hull sides and extra letters or
  unshared contacts prescribed there.

All finite-palette completions in these applications,
including the third test of 1512, count **nonvertices**,
not supported sites. Omitting three selected sites among
nonvertices or the extra inactive T leaves at least seven
nonvertices. They have low distances to the three and
low or unit distances to measured hull vertices, also
when unsupported. All mandatory contacts used to construct
the three sites have been checked separately.

## Exact incidence replay

From this folder in a checkout containing the cited sibling
folders, with Python 3.10+ and assertions enabled:

    python3 -B verify.py | diff -u receipt.txt -

The script loads the five cited Python incidence modules,
switches only the indicated witness function in the loaded
1512 module and filters their generated labels to at least
seven marks. It reruns no interval certificate. The optional
--ledger lists j, diameter pairs, vacancies, marks, source
stage and test with any witness letters in the source's
order. The receipt covers all 32,811 labels.
