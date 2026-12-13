# Independent internal audit: two diameter paths of order four

**PASS, batch 2285.** Signed by the independent forest referee
(AI, 2026-12-13 UTC). Scope: nineteen sites, at least ten strict
hull vertices, two disjoint three-edge diameter paths, no unit
pair of diameter isolates. Both minimum-gap ranges are covered.
This is internal review, not formal verification or external
peer review.

## Exact input

SHA-256:

```
2c271afef9b6bd71cb8fe8476166ceba0cdcf948970709d1d81a8702cd484faa  replay.txt
17de7c59215005ac0294f746829c15a035fe241cf63ef0a756c79ac283f0b8e2  theorem.md
0ab11f64d67d3bf5db037243e37e8fc732dc15baa1e84cf38392ebb491c6f659  verify.py
```

Raw files concatenated in this order:
`656a802f8e006788a251c1dc9154245a1da6f5971dec710dc5e25309c935ebdc`. The supplied
verifier reproduced the transcript exactly.

## Checks

* The nine lengths and consecutive-ratio inputs use the
  full-set reductions 1016 and 1319. The high-deficit
  conclusion of 2160 suffices to restrict to δ<p. I
  reconstructed the unique diameter type from disjoint
  crossings and recovered the six possible active marks.
  All eight sides are low. In particular their selected
  junctions have the exact two contacts required by the
  local form of 1838. Use any ten isolates containing the
  three selected junctions; the extra diameters within a
  reading do not invalidate this form. The positive arcs
  at scale one have no suppressed centers here (2255 §2).
* For the four matched diameter directions, orient each
  consecutive pair independently to realize its full
  projective gap, even when that gap is the largest.
  Exchanging heads bounds the sum by D+1, or two for
  a component switch. In a cyclic list with both colors
  present there are at least two switches; removing one
  gap leaves at least one. This gives both the scale
  and the maximum-gap bound in (1).
* In the strict branch, 2106 §1 applies since the tree
  components have no sibling leaves. The actual hypotheses
  of 2221 mixed (a) hold: two nontrivial components,
  D<1.12 and m<w. Its three-contact bound at a site in I
  counts **all** neighbors in A and B together. With at
  most one such site there is nothing further to pay.
  For i=0 the upper bound is 18; for i=1 reaching 20
  requires a spanning minimum path on ten B sites and
  an active-to-B minimum matching covering A.
* With that matching, projection in either direction
  costs at most m per support function. Integrating the
  sum on a half-turn adds 2πm. Closing the nine path
  edges adds at most one, and the variation of the
  closed tour in any projected direction is at least
  twice its width, independently of how the images are
  ordered. In the reverse comparison, over a projective
  gap g the two adjacent diameter directions contribute
  at least 2D sin(g/2) upon integration. The inequality
  sin(t)≥t−t³/6 gives the stated lower bound because
  the gaps total π. The independent guard check uses
  the unrounded upper bounds on the gaps in the last
  two scale ranges. All comparisons are strict, including
  at the shared endpoints.
* For the weak branch the seam junction is at distance
  strictly less than w even when m=w. The eleven isolate
  sites can include exterior points. For ordinary sides
  the two opposite witnesses in the local comparison
  of 1963 are on the inner side and at most one apart.
  For seams the displayed disk inequality gives a norm
  below half the chord about its midpoint. Thus a pin
  on or beyond a side sees its two ends strictly below d.
  An exterior pin cannot hide any active vertex, since
  its mate's diameter disk still strictly exposes that
  vertex. The break in the angular order therefore does
  not split the high block or an eligible flank.
* I checked the transferred tests against 2242 §3, not
  its hull-specific final bound. The interpolated witness
  is indeed within one of **all** isolates, permitting
  the 1899 scan. In a unit row the distances to the
  predecessor and successor vary strictly in opposite
  directions. After deleting high entries for a partner,
  only an extreme of the remaining short arc can meet d.
  For a unit ordinary leg the intersection on the outer
  side of its supporting chord misses the opposite disk.
  The other is strictly between the radial step and the
  active unit endpoint: the step is strictly inside and
  the endpoint outside the other supporting disk. The
  controller comparison thus applies even to a virtual
  junction. For i=1 every active vertex has an actual
  isolate unit witness; 1908 bounds active contacts by
  two and all supported isolates lie strictly within d.
* In the two tight readings the opposite junctions are
  actual. Their separation gives δ≤p/√3 by integrating
  the derivative on the two indicated intervals, with
  no restriction on the ratio of the bases. Since V
  differs from W,R,S, the second single Y is within d
  of W and R and strictly within d of the junction.
  Quadratic interpolation subtracts exactly
  (1/D)(1−1/D)D²=σ at the radial step. If NZ=d then
  X=Z by strict angular ordering. If NZ>d, the squared
  difference is bounded by p(1/√3−1/(D+1)); positivity
  gives x>.8. The cosine bound below .6 permits division
  by .8 in the angle estimate. Hence XZ<σ/2, less than
  the available slack. This removes all equality rows
  even if one or both selected junctions are exterior.

## Independent computation

Run `python3 -IB diagnostic.py` and compare with
[diagnostic.txt](diagnostic.txt). No author code is imported.
I fixed the first embedding position, found eight oriented
embeddings before dihedral reduction, and used disjoint
diameter triples for the six-letter tests. The resulting
counts are 346 and 38, then twelve weak triples. For the
weak count the independent code represents all support
rows simultaneously by ternary columns. With at least two
singles in a row keep the two extremes: all singles have
the same sole support and survive erasure together at
any possible partner. An interior single cannot contribute
or change whether any other entry is extreme. Distributing
the excess over the rows with two retained singles restores
the exact weak-composition weights. This reproduces 51,480
allocations, of which exactly thirty attain the bound of
twenty. Every such allocation contains one of the two
required radial conflicts.
