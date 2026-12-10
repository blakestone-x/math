# Nine-point cores for Erdős–Pach #132 at n = 17

**Theorem.** Every nine-point subset of a hypothetical 17-point
counterexample determines at least seven distances. Equivalently, the
union of any two of its eight distance graphs has vertex-cover number at
least nine. Both rigid and flexible patterns are excluded.
This narrows the 17-point case but does not settle it or the unrestricted
first question.

We consider the [first question of Erdős–Pach #132](https://www.erdosproblems.com/132).
A counterexample on 17 points is known to have eight distances, exactly one of
multiplicity at most 17. We use the [ten-point obstruction](../n17-ten-point-core/)
to require every ten-point subset to have at least seven distances. Neither input
assumes that the full first question has been resolved.

## Completeness of the extension search

Let K be a nine-point core with k ≤ 6 old squared distances. The plane cannot
contain nine points with at most three distances, so 4 ≤ k ≤ 6. Every added
point introduces at least 7−k and at most 8−k new squared radii to K; the lower
bound comes from the ten-point obstruction. Write b = 8−k.

1. If a radius occurs three times, the added point is the circumcenter of
   three noncollinear core points. Otherwise, at least 9−2b radii are old.
   Three noncollinear anchors at specified old radii fix the point through
   two subtracted squared-radius equations.
2. For k ≥ 5, the lower bound 9−2b is at least three, and the pinned upstream
   fourteen-point search's collinear fallback applies verbatim. It enumerates
   intersections of repeated-radius bisectors and old-radius difference lines,
   including line/circle intersections and the two-old-circle case.
3. For k = 4, after excluding any circumcenter case there is at least one
   old radius. If a new radius is repeated, intersect its pair's perpendicular
   bisector with one old circle at a third anchor. If no new radius is
   repeated, at most four anchors use new radii, so intersect any two old
   circles. The checker uses exact arithmetic for both branches. For a
   genuine square root outside the field, squared radii are written as
   A + B√c. The pair (A,B) compares them exactly; a root can be discarded
   only when no admissible real embedding has c > 0 or its number of new
   radii is outside the necessary interval. Surviving radicals are certified using the multiquadratic search below,
   not silently dropped.
4. Use the eight-distance budget for all pairs, including between the added
   points. Recount all 136 pairs for every final placement. Each recorded
   completion represents one algebraic list, not a similarity class; distinct
   real embeddings preserve its exact length equalities.

The nine-core classification is a pinned input from [Amit–Claude v3,
Proposition 18](https://hexagonmath.org/pdf/2610.00534v3), not re-proved here.

## Mixed-field candidates

For a fixed real embedding, a literal square root is taken positive. Write a
radical coordinate as a base-field term plus a multiple of the square root.
For a set of candidate points with two different square classes, the distance
between one pair of points lies in a biquadratic extension: it is a constant
plus at most three nontrivial terms. If the two square classes are equal,
first merge their terms using an exact square root of their ratio in the
base field. If they are different, the terms from the two square roots and
their product have three different square classes.

Represent each remaining nonzero term c√h by its signed square
(c²h, sign(c)). These terms, one per square class, together with the
base-field constant, form a canonical comparison key: in the compositum
of the relevant quadratic extensions, distinct square classes yield
linearly independent characters over the base field. This also justifies
the cheaper preliminary branch check that uses only distances from new
points to the old core. It may retain false positives, which the full
mixed-field check then rules out.

## Replay

Save these files outside the [pinned upstream checkout](https://github.com/alonamit1729/planar-distance-sets/tree/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642).
From its `seven-distances` directory, run with Python 3 and SymPy:

```bash
PYTHONPATH=.:fifteen:fourteen python /path/to/check9.py 8
```

Pinned upstream Git blob IDs:

| Input | Blob |
|---|---|
| `fewdist.py` | `0beea0805d687670e8ecae5c9e04b10ac6771131` |
| `certificates/L9.json` | `1af9e30a2612fa9bbd7264b56d7a6e232ee03d31` |
| `fifteen/solutions9.json` | `5ce4dbc4d289fea9be3faa707068c88035da2a5d` |
| `fifteen/fifteen.py` | `d5840ecc2cbc5b70f75f7090e444fa1040ecb5c1` |
| `fourteen/fourteen.py` | `9211ecfb0bf94e620023af3b98a0a16c9f7fa519` |

The finite patterns yield 627 algebraic solutions and 811 admissible real
embeddings. The base-field search completed 1,186 placements, all with
eight distances and four rare distances. Only pattern 97 had surviving
quadratic candidate formulas (117 before deduplication across
embeddings); the mixed-field search found no additional placements.


## Flexible patterns

[The flexible-family proof and checker](flexible.md) exclude both
remaining patterns by a generic rational-function search and finite
specialization. This covers 1,318 admissible exceptional embeddings,
counted with their defining parameter factors, in addition to the 811
rigid embeddings above. No unreviewed novelty or complete resolution of
Erdős–Pach #132 is claimed.
