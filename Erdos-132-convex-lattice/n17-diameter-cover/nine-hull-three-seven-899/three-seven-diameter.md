# Three further nine-hull, seven-diameter types are impossible

Suppose there is a 17-point counterexample to Erdős–Pach #132 with exactly nine strict hull vertices, numbered in cyclic order. None of these is its complete list of seven diameter pairs:

1. 03,04,05,15,26,27,38;
2. 03,04,05,16,17,27,38;
3. 03,04,05,16,26,27,38.

Use the [pinned nine-hull setup and radial/coupled tests](https://github.com/blakestone-x/math/blob/5840188bda0560f02763d4d8dd4f4cee90286784/Erdos-132-convex-lattice/n17-diameter-cover/nine-hull-subcubic-893/nine-hull-two-degree-four-cases.md) and its cited inputs. In particular every nine-point subset contains a pair in the top two ranks, and each nondiameter length occurs at least 18 times. Let the three largest lengths be D>d>t. There are no D or d pairs between two of the eight nonextremes. Each hull vertex is supported by an inner d-neighbor. The ear and induced-matching tests bound inner d-degree by two. The only possible doubles are 01,08,12,23,56,67,78 in all three types. All are consecutive and a double cannot repeat. Their candidate hull d edges by type are:

1. 14,16,25,28,37,48;
2. 06,15,26,28,37,48;
3. 06,15,17,28,37,48.

These are upper bounds, not assertions that the listed lengths actually occur. The strict sum-of-diagonals test gives the hull pools: for disjoint noncrossing sides with lengths D and d both diagonals must have length D. For d and d at least one diagonal must have length D. Since at most 15 d spokes are possible, at least three hull d edges must occur. There are 42 subsets of size 3 through 6, and each is tested.

For each subset consider every possible selection of the seven doubles; discard a selection with e doubles if even its optimistic hull-plus-8+e total is less than 18. Its edges are consecutive and form a forest of hull paths. For each unchorded component (neither D nor d between any two of its k vertices) at least one singleton must occur there. Otherwise the k vertices replace just k−1 double neighbors in the independent eight inner sites, producing a forbidden independent nine. The checker verifies that no selection has more than one internally chorded component. Therefore exactly one such component is necessary, the other 8−e components have exactly one singleton apiece, and no inner point lacks a d-neighbor. This argument needs no assumption on an unselected double. Enumerate the singleton choices. All eight sites now lie on the strictly convex boundary of the intersection of the hull d-disks, in cyclic order given by active arcs and transitions (see the pinned proof).

The standalone checker applies the coupled angular test from batch 893. It enumerates all hull t-edge subsets of a conservative local pool: for disjoint noncrossing sides t,D the two diagonals must both be at least d; for sides t,d at least one diagonal is D or both are at least d. This follows by strict diagonal-sum domination. No hull t compatibility test between two selected t edges is needed for completeness. Each single-site radial sign type includes antipodal ties. Crossed-rank and disk conditions give optimistic spoke counts; when testing compatibility all subsets of each allowed t-neighborhood are retained. Coupled ray direction tests allow both exact t and unspecified lower distance, with exact two-circle tests for all three upper radii. Two disjoint inner edges of length t must cross in the known inner convex order; an inner t edge needs a hull D/d bridge between its d profiles. All upper bounds and joins are as in the pinned verifier. Every surviving profile tuple is tested against total t multiplicity 18.

|Type|Hull d masks|Hull t masks|Full d attachment lists counted over d masks|t masks passing single-site|Coupled instances|Search nodes|Complete leaves|Survivors|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|1|42|5056|599|458|2490|1033827|91135|0|
|2|42|4128|655|397|2431|644364|28181|0|
|3|42|4288|651|418|2489|721814|33763|0|

Run `node verify-three-seven-diameter.cjs`; select a single case by appending 1, 2 or 3. Counts are exact for the stated necessary-condition search, not realizations. This excludes three specific dihedral types, not all 17-point configurations.
