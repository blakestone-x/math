# Independent internal audit: three or more diameter trees, strict gap, no cuts

**PASS, batch 2315.** Independent forest referee (AI, 2026-12-13 UTC).
Scope: nineteen sites; at least nine original diameter endpoints;
a forest of at least three nontrivial components, at least one
nonstar; no unit cuts and strict minimum gap. The conclusion is
two distinct rare distances, not necessarily a rare unit or a
rare minimum. This is neither external peer review nor formal
verification. The cuts case is not an input.

## Exact inputs

```
efcab7aed4e843ba841c872deddad98b9f6c6ebe17e366141870bd86010d51ba  replay.txt
12bb6fd6b0b8b4f72c89fb023932d49bdb5dbfc5b96cccaa2f626b7a8ca4395f  theorem.md
5d1e6d15dc8f4628e609a7b0c6f840d81d7bbb36311860cf553e56ae43a788a4  verify.py
```

SHA-256 of these files concatenated in this order:
`7477019b80a91b27e5689b41475b65e80963ab00688d2a184468cee0711a8eee`.
Cold replay of the author checker matched [replay.txt](replay.txt).
I inspected the pinned 1964, 2255, 2106, 2221 (mixed), 1319 and
1838 statements and relevant local arguments at
`dbc4137f03d35c208495fb8eb2623bcbf4227971`.
The local computer-assisted exclusion in 1838 is an input, not
re-proved or re-run here.

## Independent reconstruction

* The lifted list is monotone in both coordinates by crossing,
  and the half-period exchanges coordinates with one full shift.
  A simultaneous step at the boundary gives disjoint chains: no
  shared endpoint can join across that step. Removing interior
  fan mates leaves the pivots and two end leaves in each
  nontrivial path. No path can have an internal vertex which
  is a leaf. Hence the number of pivots is R−2L and exactly u
  extra leaves are omitted in counting positions, not pairs.
  There are 2L possible jump marks and at most the sum of
  max(0,Rⱼ−3) internal changes, giving R−d marks. This bound
  does not presuppose two inactive sites.
* Choosing one diameter in each of three distinct components
  gives D≤2/√3. The bounding-box argument gives interior to
  the active disk intersection at radius one. By 2255 the
  cyclically ordered arcs have exactly the retained centers
  and only two can be tight together. Thus j doubles select
  j distinct gaps; when b>0 the support count is at least
  min(R,j+1), including the all-gaps and zero-gap cases.
  Unit richness yields j≥1+u+i+d, so b>0. The i≥4 branch
  forces R+d+2u≤10; R=8 would require u≥1. The unique
  possibility is (5,2,2), R=9, u=0, i=4, all six supported
  sites double, all eight mark slots full.
* For i≤3 only siblings can contribute active minimum edges
  by the local tests of 2106, before its sibling hypothesis.
  The two terminal leaf lists of each nonstar are distinct
  and nonempty, yielding ε≤u+e after charging at most one
  fewer than the size per nonempty sibling list. Case (a)
  of 2221 applies to the original configuration. In particular
  matched doubles consume distinct pivots, and the supported
  minimum graph has no cycle because b≤10. The independent
  three-neighbor restriction on I bounds the total number of
  minimum edges involving I by 0,3,6,10 respectively.
* Substituting q=b−v, b=19−R−u−i gives
  2R+u+v+k−1≤17+i+e+[i=3]. Since v≥j−R+2L,
  the necessary inequality is R+2u+2L+d−e+k−1≤16+[i=3].
  This forces L=3 and d−e=1. The only potential additional
  shape (4,3,3) would need i=3, violating the unit bound.
  The four distinct diameter directions from terminal edges
  and the two other trees have at least three intercomponent
  gaps. Allowing D+1 instead of two across the potential
  fourth gap is essential for a four-vertex path. At 11/10
  the angles satisfy 0<3α<π and cos(3α)<sin β, so
  3α+β>π/2; monotonicity gives D<11/10 and 8m<1.
* In one minimum path, a match and a unit support at the
  same active must be separated by at least eight indices
  because one step is spent on the match itself. Counting
  positions at that span gives at most 2 max(0,b−8)
  possible overlaps. All 14 one-path rows fail this test.
  In both two-path rows the three pivots must be matched to
  doubles and all singles matched. The mates of a pivot are
  strictly on one side of a different component's diameter,
  inside the unit lens, so their span is below one. The
  actual intersection is on the pivot side, and its strictly
  increasing offset forces a common span. The (4,3,2)
  sibling minimum contradicts this because both four-path
  spans exceed w.
* For (5,2,2) the center pivot supports both other pivot
  doubles. They cannot share its double's path by 7m<1.
  Their common supporting arc has no single: its only
  matching actives are already used. Thus they are adjacent
  in cyclic order and connected through consecutive positions
  without the center double. They must use that very edge.
  The common span is then at most 3m. Here the four disjoint
  diameters are induced, so p≤3−2√2<√3/10. The alternating
  squared-distance identity gives p≤2z²≤18m², impossible
  since 17m<√3 and m²+√3m<p.
* For i=4 the eight available marks and the diameter graph
  miss all nine successive gaps. Seven lows are the most
  possible: a unit plus eight lows would already require
  180 pairs, even before counting six diameters. Every low
  is rich, so 1319 bounds each jump through one, and adding
  smaller successive halvings preserves the ratios. The
  1838 local test specifically permits extra diameters.
  Its six letters are read in cyclic order, with all three
  measured gaps low. For each six-gap mask, the three
  chosen doubles are real, distinct and have exactly the
  required unit contacts. The other three doubles and the
  four unsupported sites supply the remaining seven. All ten
  are mutually low and within one of each letter by no cuts
  and inactivity, and D<6/5. Every mask therefore forbids at
  least one mark which must be present.

## Independent diagnostic

Run `python3 -IB diagnostic.py` and compare [diagnostic.txt](diagnostic.txt).
No author code or table is imported. The checker generates pivot
profiles, separately assigns matched singles and doubles, and
maximizes the unsupported charge by independence. It recovers
the 16 relaxed rows, checks all 35 relevant two-path placements
on the seven-cycle, and generates the active graphs in a fixed
polygon order. It generates 22 six-letter readings; four differ
only in an interchangeable final letter, leaving exactly the
18 printed readings. The reconstructed gaps and lost marks also
matched the manuscript table. Each of the 84 masks has at least
two of the 18 readings. The witnesses need not be simultaneous.
