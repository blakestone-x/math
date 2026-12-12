# Two nine-hull diameter trees are impossible

## Scope and inputs

Let S be a hypothetical 17-point counterexample to Erdős–Pach #132, with exactly eight lengths, only its diameter D rare, and every other length occurring at least 18 times. Write d for the second-largest length. Assume S has exactly nine strict convex-hull vertices H_0,...,H_8 in counterclockwise order. The eight other points are called nonextreme; points on hull sides are included in that term.

We use the pinned [nine-point-core theorem](https://github.com/blakestone-x/math/blob/1fb9376dd79394b7e9b0d27d148b9aa0322c22b3/Erdos-132-convex-lattice/n17-nine-point-core/README.md): every nine-point subset determines at least seven lengths. This is an input, not re-proved here. In particular the union of the diameter and second-distance graphs has independence number at most eight.

**Theorem.** Neither of the following can be the complete diameter-edge set, with indices in hull order:
1. 03,04,05,06,16,26,27,38.
2. 03,04,05,15,25,26,27,38.

The proof gives upper bounds 17 and 16, respectively, for the total multiplicity of d. This is a scoped exclusion, not a solution of the nine-hull case or the 17-point problem.

## Why all nine hull centers must be supported

No nonextreme point is a diameter endpoint. If X,Y are both nonextreme, all points of S are in the closed radius-d disk centered at X. Strict convexity of this disk shows that the nonextreme point Y cannot lie on its boundary: write Y as a nontrivial convex combination of hull vertices. Hence no nonextreme pair has distance d.

For each hull point A, the eight nonextreme points together with A must not be independent in the D,d union. They have no diameter pair and no mutual nonextreme d pair. Thus A has a nonextreme d-neighbor. A must consequently be diameter-active: if it were diameter-isolated, its radius-d disk would contain the whole hull, contradicting the same strict-convexity argument at its nonextreme d-neighbor.

More generally, if there are h hull vertices and I is the set of 17-h nonextreme points, every independent hull set J in the D,d union satisfies |N_d(J) intersect I| >= |J|+9-h. In particular h>=9. Only the h=9 consequence is used below.

## The active-disk adjacency lemma

**Lemma.** Suppose all hull vertices A have a nonextreme point X with |A-X|=d, and every nonextreme point has at most two d-neighbors. Then every two-element hull d-neighborhood of a nonextreme point consists of consecutive hull vertices.

Put K = intersection over A in H of the closed disks B(A,d). Every nonextreme point is in K. The strict midpoint of two distinct such points lies in the interior of every disk, so K has nonempty interior.

On the circle centered at A, any other disk centered at B restricts the angular direction v to
v dot (B-A) >= |B-A|^2/(2d).
When nonempty this is an arc of length strictly less than pi. Their intersection is therefore connected: restrict to any one of the short arcs, then the remaining restrictions are intervals there. Thus a disk's contribution to the boundary of K is connected.

At an actual supporting nonextreme point, either just one disk is tight or two are tight. In the first case its boundary contribution contains an open arc. In the second the two circles intersect transversely: their centers are distinct, and center separation is less than 2d because K has interior. All other disk inequalities are strict there. Each circle therefore contributes a positive boundary arc locally. Consequently every hull center has a positive boundary arc.

For completeness, their cyclic order is the hull-center order. At any point q on an active circle centered at A, let n=(q-A)/d be its outward unit normal. All hull centers B lie in B(q,d), so A is the unique maximizer of (-n) dot B among hull centers: it is the unique tangent point of that disk in direction -n. The normals along the boundary of the convex set K rotate monotonically through one turn. Thus the active center labels occur in hull support order, shifted by pi in normal direction. A disk cannot appear only as an intervening point contribution: all disks already have a positive connected contribution. Equivalently, at a corner with three or more tight disks the normals strictly between the two extreme normals contribute locally only that point; connectedness would rule out their positive arcs elsewhere. Hence consecutive positive arcs meet two at a time, and their centers are consecutive hull vertices. An actual two-neighbor point is just such a transition. This proves the lemma.

## Finite geometric checks for the two diameter trees

The standalone Node checker uses the multi-ear and diameter-wedge necessary conditions from the [fourteen-hull multi-ear proof](https://github.com/blakestone-x/math/blob/7cc92f45953dd80c5e9c88a35afce0936ddb2cd6/Erdos-132-convex-lattice/n17-diameter-cover/fourteen-nine-five-861/h14-nine-multiear.md), now on these two explicitly listed nine-hull trees. It does not transfer the earlier census or its numerical output.

Here is the construction being checked. If A is a hull d-neighbor of nonextreme X, let U(A) be its diameter neighbors. All retained hull vertices after deleting U(A) lie in B(A,d). Strict convexity forces X outside their convex hull. It must therefore be in one of the ears associated with a maximal consecutive run of U(A), strictly across that ear's omitted-side chord. Each nonincident diameter PQ also requires the ray AX to be in the closed aperture PAQ, by the strict crossed-diagonal inequality. Intersect these necessary signs on every hull chord, retaining zero signs and nonvertex hull-edge points. For a common diameter center, three d-neighbors are impossible by the two-circle intersection bound. Enumerating all compatible neighborhoods gives cardinality at most two for each listed tree.

Each tree has a graph-induced matching of two diameter edges. The quadrilateral identity for those four endpoints gives 2D^2 <= 4d^2, since the four cross-distances are not D. Thus d>=D/sqrt(2).

If A,B are a d-double and have a common diameter neighbor P, then A,B must be the extreme diameter neighbors of P in angular order. To see this, put M at their midpoint. The distances of P and X from line AB are at least sqrt(3)D/2 and D/2, respectively. Opposite sides would give |PX|>D. On the same side, X lies strictly between P and M because d<D. The condition that all of P's other diameter neighbors lie within distance d of X puts all their rays inside the shorter angular interval bounded by PA and PB. The checker applies precisely this extreme-neighbor test.

After this test and the active-disk adjacency lemma, the only possible nonextreme d-doubles are:
- Tree 1: 08,23,67,78.
- Tree 2: 08,23,78.

A given double can occur at most once. The two radius-d circle intersections for fixed A,B have separation 2 sqrt(d^2-|AB|^2/4) >= D. Two distinct nonextreme points have separation strictly less than D.

Finally, a hull d edge disjoint from and noncrossing a diameter edge has those two edges as opposite sides of a convex quadrilateral. Its two crossing diagonals must both be D: if either were at most d, their sum would be at most D+d, contradicting the strict crossed-diagonal inequality. Applying this to each diameter edge leaves at most five hull d edges:
- Tree 1: 15,17,28,37,48.
- Tree 2: 14,16,28,37,48.

There are eight nonextreme points, each of d-degree at most two. Relative to the baseline of eight incidences, only a double can supply an extra incidence. There are at most four distinct doubles for Tree 1 and three for Tree 2. There are no nonextreme-to-nonextreme d pairs. Therefore the total d multiplicity is at most 5+8+4=17 or 5+8+3=16, contradicting the required 18.

## Replay

Run `node verify-nine-hull-two-trees.cjs`. The assertions check the maximum neighborhood size, an induced two-diameter matching, all surviving adjacent doubles, the five hull candidates, and both final bounds. No coordinate realization is presumed for any retained combinatorial profile.

The broader bounded pilot enumerated 76 all-active crossing forest types on nine hull vertices, reduced to 28 after the established no-three-diameter-cover input. That pilot was exploratory; the theorem above is only about the two explicit trees and does not require the global enumeration or the no-three-cover input.
