# Ten hull vertices, exactly one diameter-inactive vertex: 18 eight-diameter types excluded

**Theorem.** For a hypothetical 17-point Erdős–Pach #132 counterexample with ten strict hull vertices and exactly one diameter-inactive hull vertex, let T count the adjacent pairs in the active hull cycle that pass the single-site ear-cone test for a shared nonextreme second-distance neighbor and have no common diameter neighbor of degree at least three. Then at least 11−min(7,T) second-distance pairs lie wholly on the hull. This excludes 18 of the 91 eight-diameter types in this sector. It does not exclude an entire multiplicity or resolve the unrestricted problem.

## The contiguous disk lens

Let A be the inactive hull vertex, H the nine active hull vertices in cyclic order, I the seven nonextremes, and J=I∪{A}. Write D>d for the two largest distances. Every pair with a nonextreme endpoint, or with A as an endpoint, has length at most d. Every distance internal to J is strictly below d: a putative endpoint in I would be strictly exposed by a tangent to the radius-d disk around the other endpoint. By the [nine-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md), each 9-set J∪{h} has a D or d pair. No D pair is available, so each h in H touches a radius-d disk centered at some member of J. Thus all nine active sites lie on the boundary of the convex intersection of these eight disks.

For X in I, the part of its bounding circle inside each other disk is a closed arc shorter than a semicircle (or empty), by the equal-radius chord formula. A finite intersection of such arcs, if nonempty, is a single closed arc: unwrap about a common point along angular differences in (−π,π). The common arc is therefore contiguous on the boundary of the convex disk intersection. The boundary cyclic order of the nine strictly convex sites is their hull cyclic order. By the [ten-hull per-site cap](https://github.com/blakestone-x/math/blob/f40ba816a04adce4b0526d9e91b67490c83987f6/Erdos-132-convex-lattice/n17-diameter-cover/h10-spoke-cap-965/theorem.md), X has at most two d-neighbors. If it has two, both are active and they must be adjacent within the active hull cycle (which may bridge A).

## Excluding and counting double footprints

If adjacent S,T share a diameter neighbor O of degree at least three, let Y be another diameter neighbor of O. It is active and strictly on the O-side of chord ST, since ST supports the active polygon. Set S=(−a,0), T=(a,0), O=(0,b) with b>0. A site X at distance d from S and T is X=(0,x), with |x|<b because d<D. Since |OY|=|OS|, subtracting squared distances gives |XY|²−|XS|²=2(b−x)Y_y>0, a contradiction because X is nonextreme. So only the T footprints of the statement remain. By the [four-cycle obstruction at the second distance](https://github.com/blakestone-x/math/blob/fathom/proof-batch-2026-12-10-958utc/notes/Fathom-proof-batch-2026-12-10-958utc.md), none can be used twice. Each of seven nonextremes contributes at most one contact plus one if it uses a double; there are at most 7+min(7,T) such contacts in total. No d pair is internal to I and d appears at least eighteen times. Subtracting gives the stated lower bound.

## Dual exact census

The [single-site ear and wedge tests](https://github.com/blakestone-x/math/blob/6899f1df9807033f7dd5e44689ba2e27257f2b95/Erdos-132-convex-lattice/n17-diameter-cover/h11-all-six-spokes-961/ear-proof.md) are applied to the ten-hull diameter forest and restricted to the eligible adjacent pairs. The hull d-mask enumerator applies the strict quadrilateral and cap comparisons pinned in the [ten-hull marking computation](https://github.com/blakestone-x/math/blob/dba7d5d8367cb4ab6b23a14734a88afe17716b49/notes/Fathom-proof-batch-2026-12-10-960utc.md); replacing its old four-mark cutoff gives the sharpened census.

| Diameter pairs | Forest orbits | Old hull-mask total | New hull-mask total | Orbits that lose every mask |
|---:|---:|---:|---:|---:|
| 5 | 5 | 3,774 | 3,774 | 0 |
| 6 | 32 | 11,651 | 10,895 | 0 |
| 7 | 84 | 16,946 | 13,845 | 0 |
| 8 | 91 | 12,170 | 7,875 | 18 |

Counts are per canonical diameter support, before quotienting its own d masks. The JavaScript and Python enumerators use different orbit representatives; compare-one.py canonicalizes each of the 212 rows dihedrally and checks the entire tuple (T, cutoff, old count, new count), not just the totals.

To replay: run python3 one-masks.py and then `for m in 5 6 7 8; do node one-masks.cjs "$m"; done > js-masks.out`; run python3 compare-one.py. Complete baseline and revised per-forest receipts are included.
