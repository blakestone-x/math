# A 13-endpoint bound for the six-cover branch at seventeen points

**Theorem.** If a 17-point counterexample to the first question of
[Erdős–Pach #132](https://www.erdosproblems.com/132) has diameter vertex-cover number
six, then at most thirteen of its points are incident to a diametral pair.
This is a finite, computer-assisted reduction, not an exclusion of all
17-point counterexamples.

The [preceding result](../six-vertex-upper-bound/) gives 4 ≤ τ ≤ 6,
at most ten diametral edges, and at most fifteen extreme points. Its diameter
graph argument also implies that a graph with cover number exactly six has
a matching of size six: a forest has equal matching and cover numbers, as
does the single odd-cycle case with attached leaves by the argument there;
a bare odd cycle with at most ten edges has cover number at most five.
All diameter endpoints are in strictly convex position, with any two
diameter edges incident or crossing.

## Enumerating the graphs

For m = 14 or 15, choose twelve positions on the cyclic list of the (m)
endpoints. For a disjoint matching of crossing chords their cyclic order
forces each of the first six positions to pair with the position six steps
later in that list. Add zero through four other chords. Insist that all the
chords are pairwise incident or crossing and that every endpoint is used.
A cover of size six selects one vertex from each of the matching edges,
so checking its 64 choices is necessary and sufficient; no smaller cover is
possible. Canonicalize by cyclic shifts and reversal. This gives 179 graphs
at (m=14) and 133 at (m=15).

## Excluding the graphs

Assign rank 8 on the diameters and a rank from 1 through 7 to every other
pair. A valid configuration gives such an assignment even if some ranks
occur only on pairs involving points outside the endpoint set. We use the
exact rank-search implementation of Amit and Claude, pinned at
[`c2b14bc8`](https://github.com/alonamit1729/planar-distance-sets/blob/c2b14bc8c617fbcb1ef8eea993b1185acc4d5642/eight-distances/independent/ranksearch.py).
It checks the signs of pairwise distance comparisons along the two arcs of
a convex polygon, rules out equal pairs of radii at distinct points on
the same side of the line of their centers, and imposes vanishing of the
four-point planar Gram determinant with positive squared-distance gaps.
It exhausts the remaining rank choices. Any fully ranked case retained by
these tests must be recorded either as a circle leaf or as a survivor.
Here neither category occurs.

| Diameter endpoints | Graphs | Rank-search nodes | Retained leaves |
|---:|---:|---:|---:|
| 14 | 179 | 6,453 | 0 |
| 15 | 133 | 133 | 0 |

No branch exceeded the search limit. This excludes fourteen and fifteen
diameter endpoints when the cover number is six. The twelve- and
thirteen-endpoint branches and the smaller cover numbers are not settled here.

## Reproduce

Use Python 3.10+ and `python-flint==0.9.0`. Check out the upstream repository
at the full pin below, then run the checker from this directory:

```sh
git clone https://github.com/alonamit1729/planar-distance-sets.git
git -C planar-distance-sets checkout c2b14bc8c617fbcb1ef8eea993b1185acc4d5642
python -m pip install python-flint==0.9.0
python check.py planar-distance-sets --replay --logs .
```

The checker regenerates the graph lists and compares each replayed record
with the archived JSON-lines data. Omit `--replay` for a record-format and
count audit rather than a computation replay.
