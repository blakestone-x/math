# Independent internal audit: three junctions with six auxiliaries

**PASS, batch 2291.** Independent forest referee (AI, 2026-12-13 UTC).
This concerns the six-site auxiliary relaxation of the local mark
obstruction and the necessary conditions for nineteen-site weak-gap
no-cut forests of the displayed type. It is **not** a rarity theorem
for the residual masks, a proof of realizability, formal verification
or external peer review.

## Inputs and replay

SHA-256 of the examined bytes:

```
d0e867d8868da630cf78de617a7ce43d4e44ee488b238a68a99db11acac78576  delta.diff
cf7690abd3ab1296072e19459dfa05809e124b33607737b94cd87987072c3ea0  ledger.txt
196921b67d8e28e07f0243248603c4b4f06c25757b82428e333d7fc9f8b0f02d  replay.txt
385988a6c72e7408964750e2b19914755e0f5cfc7027f1b028305adda270016e  theorem.md
7aca7beb4784af68decaa6883e57c419fd7d33f2492dba5dc28cee8d32cdc44d  turns.cpp
aabc7cb2731bf03dc8cac20c94ae0f02f7c1fe3a2579a966d21369b1c0aaf7f4  verify.py
```

Sorted raw concatenation:
`3f3863f16b95c06bc04224c39f46010cec354d2ac7a912df6cce98d118bd47ca`.
A cold GCC C++20 build with `-O3` and assertions reproduced
[replay.txt](replay.txt) exactly in all three modes. The open counts
are zero and the extension counts are 22523, 34252 and 43130.
The supplied Python verifier reproduced [ledger.txt](ledger.txt).
I compared the actual [1832 source](../three-diameter-three-junction-mark-obstruction-1832/turns.cpp)
at commit `80a05b8b122e08c8e101bdc3db31378aa12fe319`,
blob `d2be659f910bd69ea084e3cd6afd71bc09fca861`,
SHA-256 `04e4015f9754240e4996859337362f46221c3e2b49ccdaaef69d115018908cf8`,
to the new C++ file. The unified difference equals [delta.diff](delta.diff)
byte for byte. The only edits lower three population gates in
`outside`; there is no inherited auxiliary pair test elsewhere.

## Local obstruction

* For any two of the three disjoint induced diameter vectors the
  sum in acute orientation is the sum of two cross segments each
  of length at most one. Some projective gap is at most π/3,
  so the diameter squared is at most 4/3. The midpoint of two
  distinct measured sites is strict in all six disks. Each mate
  fails just one disk, so every letter is visible. A radius normal
  n at a tight letter A satisfies 2n·(B−A)≥|B−A|² for each other
  letter B. This gives the cyclic order of arcs and the positive
  turn at a double. The W turn on its common arc is positive in
  FULL/HALF and negative after FRONT's simultaneous relabeling
  and reversal. In FRONT the required short base is BK, the old PK.
* The Ptolemy inequality on BPFQ and the isosceles trapezoid
  symmetry in FULL give the exact stated domains. Subtracting
  the distance equations places P,F above BQ; the left circle
  intersections yield the measured X,Y. In particular
  (g−l(a))(g+l(a))=(ub/2)(a/2+i), and similarly after exchanging
  the bases. This verifies the rationalized expressions used
  in the primary filter. Expanding the directed rotation at U
  gives |VW|²=1−2aw(l(a)l(w)−aw/4) in **both** orientations.
  The K formula rotates U−W at W with the same sign, while the
  final O formula allows both signs. The UW and KW radii are
  exactly one, and OW low bounds the signed final chord by one.
  None of these reductions invokes the six auxiliaries.
* The optional slots are only letter-letter lengths. Every
  other slot is a prescribed low, except that the full PF
  mark is replaced by the low BP. Copies of a low are safe,
  and skipping a possible unit only relaxes the filter.
  All graph edges certify strict order. An edge forcing a
  ratio of squares greater than 4^k forces at least k+1 rank
  steps, and seven steps among lows are impossible. The K
  and O extensions use fresh copies of prior graphs with
  unchanged older slots. The maximum slot count is 26 ≤ 33.
  The fixed-point products fit the signed 128-bit type with
  the asserted endpoint bounds. The C++20 signed shifts,
  negative-floor reversal for ceilings, positive reciprocal
  intervals and integer corrections to the root seed enclose
  the exact operations. In particular the zero radicand and
  touching rank intervals are not lost. Every subdivision
  covers closed endpoints; an accepted extension child
  prevents rejection of its parent.
* Fix one realization per box, so disjoint chosen low
  intervals really pick distinct measured values. With
  seven, each ordered pair and sign can represent at most
  one auxiliary, even if the same position is counted twice.
  The third anchor is checked low and the six letters low
  or unit. With six, only one value can be missing. The
  cyclic two-known tests cover all choices with ≥2 known
  anchor distances; in the two noninitial readings the third
  must be missing. The one-known formula projects the third
  anchor onto the perpendicular bisector and uses both signs.
  Requiring an intersection of all forced missing intervals
  is necessary, as is the single circumcenter allowance when
  none of the three anchor values is known. A small anchor
  lower bound or insufficient ranks defers, never rejects.
* Every candidate determined by known values has capacity
  one, and every merged rectangle has squared diagonal
  **strictly** below 1/16384. A new insertion never reduces
  the old cell count. Thus the threshold six, including
  the circumcenter allowance when appropriate, is sound
  without any condition that two auxiliaries be mutually
  low. They need only their guaranteed minimum separation.
  Clipping cannot discard realizations within the unit disk
  of Q. These are all gates involving the extra sites.

## No-cut application

The reduction to nine lengths and the ratio bounds use 1016
and 1319 on the original full set. Removing fan interiors as
in 1964 leaves a path in each component and preserves its
graph diameter: the leaf at either end of the nonleaf path
is replaceable by a retained extreme there. The long run
has t−1 blocks, hence t−2 changes; the simultaneous jumps
supply four other possible marks. This active-only argument
does not need two inactive sites. The terminal edges induce
a matching starting already at t=4. Including a star edge
gives the scale bound and strict interior for the disk
intersection. The visibility and no-triple assertions of
2255 §2 therefore apply on all original actives. A seam
chord faces a disjoint diameter in a different component and
cannot reach one by strict diagonal sums. Its near junction
is strictly within the minimum even at the weak-gap equality;
its far junction exceeds one from the pivot.

No unit cut implies precisely e+19−a−i+j unit pairs, so the
loss budget is j−2−ε−u−i. In each reading, at most two
retained long vertices outside the six can be mates of an
inside vertex, at most ε further retained star vertices, and
at most u removed leaves. Thus there are at least six usable
auxiliaries among the ten others. Activity creates no hidden
unit contact to a measured double, whose supports are both
already accounted for. No cuts covers the other isolates.
For the edge, any three gaps eliminate at least two marks;
four gaps eliminate all four. For a genuine star, selecting
both pivot gaps and any third excludes two marks. All surviving
cases exhaust the loss budget and have exactly twenty unit pairs.

## Fresh checks

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). No author code is imported.
This enumeration labels the original path by graph distance,
places extra leaves directly on the two parity chains and
derives potential marks from the strict diagonal test against
**every** disjoint diameter, rather than the jump filter.
Searching both directions and all rotations of the induced
six-letter orders recovers the required readings. Among
1,354 placements, 360 readings have only six eligible
auxiliaries. The independent loss count gives 2,914 masks
before and 168 after (132 edge, 36 genuine star). The
diagnostic also checks all 343 known/missing anchor triples
and tests chart identities at twelve parameter sets in a
rational algebra of square-root generators. These last
spot checks supplement, not replace, the interval proof.
