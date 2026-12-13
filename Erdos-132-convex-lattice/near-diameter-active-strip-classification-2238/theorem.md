# The active strip near the diameter: an exchange classification

Suppose a finite planar set of distinct sites has largest distinct lengths D>1 and 1, and at least three active sites (diameter endpoints). Denote their number by a. The diameter graph may have cycles, multiple components and vertices of arbitrary degree. No hypothesis on isolated sites, unit multiplicity or cuts is imposed. With fewer than three active sites there is only one active pair and all subdiameter assertions are vacuous.

We classify the active pairs passing the following test: for **every** disjoint diameter not crossing the pair, at least one exchange diagonal of their four endpoints is a diameter. These pairs form disjoint monotone arrays at turns and simultaneous jumps of the diameter word. In particular, every active pair of length r<1 with D+r≥2 belongs to these arrays, including at equality. If r is the **third largest distinct length**, it can be only at the first cell or one step from the first, and the latter requires the first cell to be unit. The same arrays contain all active unit pairs at first cells.

The setup and first-cell accounting build on the unit mark method of [1867](../second-distance-occupancy-defect-1867/theorem.md). Here the exchange test needs only **one** of the two diagonals to be a diameter. We spell out both the universal classification and a count; this result alone does not bound all third-length pairs by n.

## 1. Arrays

Diameter endpoints are strictly exposed by the disks at their mates. In active cyclic order, lift indices to the integers with period a and list all oriented diameters (i,j), i<j<i+a in lexicographic order, retaining every translate by (a,a). The second coordinate never decreases: a strict decrease would nest disjoint diameters, impossible by the strict diagonal sum of a convex quadrilateral. Both coordinates visit every integer, so the steps are

    X=(1,0),   Y=(0,1),   B=(1,1).

Write m for the number of unordered diameters. The map (i,j)↦(j,i+a) preserves order and its square translates by (a,a), a shift of 2m cells. Thus this map shifts by m, the **half-period**, interchanging X,Y and preserving B.

Every unordered active subdiameter pair has exactly one orientation (i,j), up to (a,a), with

    i<j<i+a,     row i ending before column j starts.          (1)

In fact the row and column are disjoint nonempty intervals in the ordered diameter list. The half-period exchanges their roles for the reverse orientation, proving the claim even for one-cell intervals.

Use one **full** period to take all the following arrays:

* A turn: the consecutive cells (w−1,v),(w,v),(w,v+1), so the steps are X then Y.
* A jump: consecutive cells (w−1,v),(w,v+1), so the step is B.

For either take the pairs

    (i,j) with i<w,  j>v,  (i,v) and (w,j) diameters in the lift,
                    j<i+a.                                    (2)

Rows i start at w−1 and run downwards in integers, columns j start at v+1 and run upwards, with the last inequality truncating the rectangle. In particular i<v<j. The first cell is (w−1,v+1), when nonempty. The depth is (w−1−i)+(j−v−1). Empty arrays are allowed as formal slots; (2) never records a pair from a site to itself.

These arrays are disjoint on unordered pairs. Indeed row i ends at (i,v) since the next row also uses v or there is a jump immediately after (i,v). Similarly column j starts at (w,j). Thus (1) holds, the pair is not a diameter, and its unique orientation recovers v,w from the two blocks. The presence or absence of (w,v) then distinguishes the two array types.

## 2. Exact exchange test

Consider (1) and put (i,v) last in row i, (w,j) first in column j. Thus w>i, v<j. For every intervening diameter (x,y) we have

    i<x<y<j,    x≤w,    y≥v.

These are four distinct active vertices even modulo a. Its exchange diagonals with (i,j) are (i,y) and (x,j). The former is a diameter exactly if y=v; the latter exactly if x=w. Consequently passing the test requires the segment of diameter cells from (i,v) to (w,j) to stay in the L formed by column v and row w, inclusive.

Since both coordinates must advance, the segment either passes through (w,v), necessarily by X then Y there, or skips it by a single B from (w−1,v) to (w,v+1). This includes a segment of just its two bounding cells. Thus (i,j) is in (2). At a turn the pair is connected by the three-edge diameter path i–v–w–j. At a jump the pair joins the two fans adjacent to that step; this description uses indices, not a requirement that the two fans belong to different graph components.

Conversely, (2) gives the L condition on the whole segment. Any disjoint noncrossing diameter must have both ends in the open interval from i to j or both in its open complement. The latter is impossible since it would not cross (i,v), a disjoint diameter. The former appears among the intervening cells, proving that (2) is precisely the exchange class. With fewer than four active sites no such disjoint test can arise; the same argument simply has no intervening cell to test.

For an active pair of length r<1 with D+r≥2, the two diagonals of any tested quadrilateral sum to strictly more than D+r≥2. At least one exceeds one, so is a diameter. For a unit pair their sum exceeds D+1 and both are diameters. No existence of a particular test quadrilateral is presumed.

## 3. Rank and counting

Lengths in every array strictly decrease one step outwards in either coordinate. At fixed j, start the scan about j from its first mate w, then w−1,w−2,… down to i. All these rays stay within an acute angle of the mate ray by the diameter disk. The angular order agrees with hull order and w−1 is already a nonmate. The [1899 diameter scan](../exposed-targets-pinned-distance-degree-1899/theorem.md) gives strict decrease after it; all active targets have a diameter-disk witness. Reflect at i starting from v for the column scan. Every path inwards to the first cell stays in (2). Hence the rank among all distinct lengths in decreasing order is at least 2 plus depth. Unit cells therefore have depth zero, and a third-length cell of depth one requires its preceding cell to be unit.

Here is a useful count when the actual third length d satisfies D+d≥2. Write μ_A for the number of unordered pairs in the original active set, at the length indicated. In a half-period count:

* s steps B;
* b single steps (X or Y) immediately after B;
* u single steps immediately after an identical single step;
* L maximal runs of one identical single symbol of length at least two, counted by their starting steps.

All tests use the **actual** preceding and following symbols on the infinite lift, not repetition of an unchanged half-period. There are always runs of finite size when there are singles, since the half-period swaps X and Y. Thus u is the sum of run length minus one over the L counted runs, including runs straddling a seam. This follows equally by counting over a full period and dividing by two. Let L₂ count the runs of length exactly two with the same convention.

Then

    μ_A(1)+μ_A(d) ≤ (a−b−u)+2b+2L ≤ a+b+L₂.                    (3)

More precisely only an array whose first cell is unit can spend any of the additional depth-one allowance 2b+2L.

Indeed a half-period contains a−2s singles (total coordinate increment a), of which a−2s−b−u immediately follow the other single symbol. Each such switch gives exactly one X-to-Y turn in the full period, since it is reversed in type by the half-period. The number of jump arrays in a full period is 2s. Together these give a−b−u first slots. If s=0, b=0, and the same switch count applies: the switch across a seam is tested with the actual reflected letters. If s>0, b counts the nonempty blocks of singles separated by B in a half-period, counted by their starts.

* At a turn an extra i=w−2 cell requires the step before X to be X also. An extra j=v+2 cell requires a further Y after Y. Thus a run of X of length ≥2 can be used at most at its end, a run of Y of length ≥2 at most at its start. This gives at most 2L over the full period.
* At a jump these extra cells require an X immediately before B or a Y immediately after B respectively. Over a full period there are 2b nonempty blocks of singles between successive B's, paired by swapping X and Y. Each pair supplies at most one ending X and one starting Y, hence at most 2b cells. If there are no B's there is no such term.

This proves the first inequality. For the second, each run of length l≥2 contributes 3−l to 2L−u, at most zero unless l=2. For a diameter forest consisting of paths, u=L=0 and b is the number of paths with at least two edges, so (3) gives a+b. Indeed a repeated single step would give degree at least three; the B's separate path components as in [1960 §1](../unit-cut-diameter-component-ledger-1960/theorem.md), or by starting a half-period after a B and observing that each single adds a vertex and each B starts a new component. A forest has s=a−m>0.

## 4. Boundary and diagnostic checks

The rectangle of sides 1 and 3/4 has D=5/4 and d=3/4: equality D+d=2 is included. In the other direction there is no uniform relaxation of this threshold for the exchange assertion. In a regular odd polygon of order N=2h+1≥11, before normalization the top three lengths are proportional to cos θ, cos 3θ, cos 5θ for θ=π/(2N). After normalization D+d=2 cos(2θ)<2 tends to two. There are no B's since the diameter graph is the single cycle of step h. Its third-length pairs, polygon step h−2, have graph distance five on this cycle since 5h≡h−2 modulo N. They are therefore not in the length-three turn class. This is a sharpness statement for the classification, not the resolution of a rare-distance problem.

Run **python3 -IB verify.py** and compare to [replay.txt](replay.txt). This optional exact diagnostic takes all strings up to eight symbols over X,Y,B as half-words, appending the correctly swapped half. Initial indices are (0,#X+#B), forced by the increment of the first coordinate over that half. It retains lifts with a≥3 and all oriented cells satisfying strict index bounds. Words need not be realizable; no geometric converse is claimed. For each retained lift the program compares each active nonedge of the abstract diameter graph by its direct disjoint-diagonal test and by (2), checks uniqueness and the slot and extension counts. The proof for arbitrary periods and the geometric rank rule are analytic.
