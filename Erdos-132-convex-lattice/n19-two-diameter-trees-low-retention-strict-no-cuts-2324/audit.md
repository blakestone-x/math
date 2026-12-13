# Independent audit: four retained orders of two diameter trees

**PASS, batch 2324.** Independent forest referee (AI, 2026-12-13 UTC).
Scope: nineteen sites, at least nine **original** diameter
endpoints, exactly two nontrivial diameter trees of retained
orders (4,4), (6,2), (5,3) or (5,2), no unit cuts, and m<w.
The result is two rare lengths, not necessarily the two
following the diameter. Not an external peer review or formal
verification.

## Exact files

```
6271474ec9385136214e87c4c7c53836b5ad24d9d47b691dfe69a519df571148  replay.txt
2d90b981e2d1a72e73876c268ec327ea743dba6086419188600e848d786a9f28  theorem.md
c6d3456ddc11499a8ea4c44db5c75535571592be394851d60bfcded65d7e0eb1  verify.py
```

SHA-256 of these bytes concatenated in this order:
`7415ca97af61b8585d73c98606d3c6e0592901696585f74430f60027e930a5df`.
Cold replay of the author checker agreed with
[replay.txt](replay.txt). I checked the cited local scope at
`dbc4137f03d35c208495fb8eb2623bcbf4227971`,
including the stated blob IDs of 1838 and 2264. Those two
computer-assisted inputs are used, not independently re-proved
here. The bare P5 case with any star and no cut is precisely
covered by 2264, including an edge as the star.

## Counts on original sites

* The two simultaneous advances in the half-period separate
  the two trees. In each, the run interiors are degree-one
  vertices. Removing just these leaves two extreme mates per
  pivot, giving a path through all pivots and achieving the
  longest possible path order. Thus there are R−4 pivots and u
  extra leaves. The four jump slots and internal changes total
  4+Σ max(Rⱼ−3,0)=R−d. Both the active mark bound and the
  sibling debit ε≤u+e concern the full graph. The latter uses
  the pairwise inequalities of 2106 before any assumption on
  distances of siblings: only consecutive sibling leaves can
  contribute, and each nonstar has two distinct terminal lists.
* For (4,4) use both terminal edges of each retained tree;
  for (6,2) use three alternating edges and the isolated
  edge. These are disjoint but need not be induced. At least
  two of the four projective direction gaps are between trees.
  In a within-tree exchange, two new diameters would make
  a cycle. Hence 4α+4β≤π, and the strict cosine guard gives
  D<28/25. For (5,3) and (5,2) the two terminal edges of
  P5 and one edge of the other tree are induced on the six
  chosen vertices, so D≤2/√3. These bounds suffice for Lm<1,
  the final strict hinge bound and 2221(a).
* The bounding-box argument and 2255 give exactly the retained
  centers as positive arcs, with each double a distinct gap
  transition. No isolate needs to be inside the active polygon.
  Unit richness bounds j from below by 1+u+i+d; the two minimum
  possible values of u (one at R=8, two at R=7) force i≤3.
  On the full set 2221(a) gives the active-supported matching,
  at most R−4 matched doubles, and a supported minimum graph
  of paths since b≤10. Its independence test for unsupported
  vertices of external minimum degree three yields maximal
  charges 0,3,6,10. For one path a support and its active
  match must be separated by at least L indices, the match
  edge itself costing one step. A middle position has no such
  partner if b<2L. The numerical tests reduce to a=9, **not**
  to nine vertices on the hull.

## Independent enumeration and local transfer

The [supplement](diagnostic.py) does not import author code.
Rather than permuting all nine labels, it constructs the two
monotone chains of each path, reversing that path and swapping
rows independently, and inserts all permutations of the
additional leaves between the retained extremes. The two
blocks on one row and their mates on the other determine the
cyclic word. This uses the actual fan extremes; all omitted
vertices are checked again. It generates respectively
32, 16, 24 and 36 anchored orders. The unit test scans all
original labels and the actual retained gaps, including gaps
which skip a leaf.

For 1838 I generated **ordered disjoint diameter triples**
and chose ends before testing cyclicity in either orientation.
The resulting distinct implications number 384, 208, 192
and 336, respectively. Every required gap is low by the
original-letter test; the selected doubles are three different
actual isolates. They have precisely those two contacts each,
since there is no third tight active disk. At a=9 all ten
isolates, including the other seven, are mutually low by the
no-cut hypothesis and within one of every letter. Additional
diameters among the six letters are permissible. The diameter
is below 6/5. At most seven lows fit since a unit and eight
rich lows already need 180 pairs before the seven diameters.
The rich-length ratio bound of 1319 and prepended halvings
give the required ladder. This uses the **local** 1838
statement only.

I also enumerated the actual subsets of sibling minima and
the choices of matched doubles and singles. Their spans are
equal only for **matched** seams, by the same-side bisector
formula: the mate pair is in a common open half of another
component's unit lens, the opposite intersection is too far,
and the offset is strictly increasing. Thus selected matching
spans cannot mix a sibling minimum and a nonminimum.
The independent counts are 58 raw, 38 passing initial path
tests, 14,540 masks, 2,584 passing mark exclusions, 160 with
matching choices, and 112 after the support-span test.
Each of the 112 forces all three P5 pivots matched to doubles,
no extra leaf at its middle pivot and every single matched.
The rejected 48 have (6,2), q=8, b=9 and at least six
supporting letters, exceeding the allowed five.

## Final hinge

On the positive arc of P₂ the flanking doubles X₁ and X₃
are consecutive: a single would require a free matching
diameter mate of P₂, and there is none. A spanning path
of cyclically consecutive positions omits just one adjacency.
If it omitted X₁X₃, X₂ would be at least five indices away
from **both** path endpoints. This requires b≥11, impossible.
So X₁X₃=m.

The two radial tilts have the same unsigned angle t, even
when the terminal pivots had additional leaves. Multiplying
cos(2t)−cos η by 2D² gives (p−m²)²−3m²>0. The angles lie
on the decreasing branch, hence 2t<η. The circular triangle
inequality, not an assumption on tilt signs, bounds the angle
at P₂ by λ+2t<λ+η<π. Thus the common matched span is
z<(D+1)m. Since P₀P₃ is not a diameter, the squared-distance
exchange gives p≤2z²<2(D+1)²m²<√3m<p. The guard
4(2.16)²(0.16)<3 is strict.

Run `python3 -IB diagnostic.py` and compare
[diagnostic.txt](diagnostic.txt).
