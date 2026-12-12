# A three-term progression with a fourth point: exact small-rational ratios

**Theorem (computer-assisted).** Let a finite planar set with at least 17 points determine at most eight distinct positive distances. Suppose four of its collinear points contain a three-term arithmetic progression. Normalize the three-term progression to coordinates 0,1,2. Up to reversing the line, the four points are either (0,1,2,2+s) with s>0, or (0,s,1,2) with 0<s<1. Suppose s has reduced positive numerator and denominator at most 12. Then the four points, up to similarity, must be (0,1,2,3) or (0,1,2,4). The other 133 normalized pairs in this range fail already at the level of distances from off-line points to the four anchors, before testing mutual off-line distances.

These are finite rational exclusions, not a statement about all real s. They are independent of the symmetric four-anchor projection except for the previously known realized cases.

## Fixed-ratio proof

If a fifth point is on the same line, the prior [five-collinear classification](https://github.com/blakestone-x/math/blob/d62e84dc1ce5da0a9e2be4696a512b706ee52b88/Erdos-132-grid/five-collinear-classification.md) forces that line's five points to be equally spaced. Its four-subsets containing a three-term progression are exactly the two stated cases up to reversal and similarity. Thus to exclude any other s there must be at least thirteen points off the anchor line.

For external fourth points the five potential positive line distances are 1,2,s,1+s,2+s. They are distinct except when s=1 (equally spaced) or s=2 (0,1,2,4). For internal fourth points they are s,1,2,1−s,2−s, distinct except when s=1/2, again giving 0,1,2,4 after scaling. For the 133 cases with five distinct line distances, square them, place them in an increasing palette of eight squared lengths, and allow three unknown values. As before, padding a smaller actual palette to length eight can only enlarge the search.

For the anchors at A₀=0<A₁<A₂<A₃, a squared-radius tuple r satisfies, for j=2,3,

    A₁(rⱼ−r₀−Aⱼ²)=Aⱼ(r₁−r₀−A₁²).

The off-line coordinates are x=(r₀−r₁+A₁²)/(2A₁), y=±√(r₀−x²). Thus a tuple with nonpositive squared height cannot contribute, and any allowed tuple represents at most two distinct points; no horizontal symmetry is assumed. At least seven simultaneously feasible tuples are required to cover thirteen points.

All radius-order patterns, including ties, come from comparing squared horizontal distances. Sweep the line at the six pair midpoints (merging equal midpoints), between consecutive midpoints, and at one point in each exterior ray. The checker uses four times the horizontal coordinate of each sample, so all comparisons are exact in the input field. For every placement of the known squared lengths and each radius-order pattern, assign increasing palette indices. The two identities define an affine profile flat. Remove profiles that violate strict palette order or have stationary nonpositive squared height. Strict order is checked by exact Fourier–Motzkin elimination. Branch by adding proper intersections with other profiles, as in the symmetric fixed-ratio certificate; rank increases with every child, and fewer than seven compatible tuples can safely be pruned. A palette that realized seven tuples would lie on a searched flat on which all seven are identically active.

| Fourth point | Five-length ratios | Flats visited | Initial feasible profiles | Flats carrying seven active profiles |
|---|---:|---:|---:|---:|
| External | 89 | 119,153 | 115,121 | 0 |
| Internal | 44 | 52,957 | 50,977 | 0 |

Thus even relaxed anchor geometry rules out every tested five-length ratio. The checker also runs the known four-length case in both parameterizations and recovers its unique palette, 20 signed off-axis candidates and the exact anchored counts 16 at size 17 and one at size 18. This positive control does use the mutual squared-distance test; it independently matches the [previous anchored classification](https://github.com/blakestone-x/math/blob/a51be32f81f76705ea09768b00d0631257b7f600/Erdos-132-grid/four-anchors-0124-obstruction.md).

## Replay

Use Node.js 18+ with no dependencies. The following is the complete rational-grid replay, with four interchangeable shards:

    node verify_ap3_four_small_ratios.js 0 12 4 > ap0.jsonl
    # Repeat for shard indices 1, 2 and 3 (they may run in parallel).
    node verify_ap3_four_small_ratios.js --combine ap0.jsonl ap1.jsonl ap2.jsonl ap3.jsonl

The optional control is `node verify_ap3_four_small_ratios.js --control`. The verifier also accepts an explicit algebraic index with `--index`; no additional families are claimed here.