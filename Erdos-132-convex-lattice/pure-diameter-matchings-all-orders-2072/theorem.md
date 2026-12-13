# Two rare distances for every planar diameter matching

**Theorem.** Let $S$ be $n\ge5$ distinct points in the plane. Suppose
no point belongs to more than one pair realizing the diameter.
Then at least two distinct positive distances each occur on at most
$n$ unordered pairs of $S$.

This is a case synthesis for [Erdős–Pach #132](https://www.erdosproblems.com/132).
It allows any number of isolated vertices in the diameter graph.
It does **not** suffice that the graph contain a large matching:
the whole set of diameter pairs must be pairwise disjoint.

## Proof

Write $f$ for the number of diameter pairs. The diameter is rare
since $1\le f\le n/2$. The second-largest distinct distance exists;
normalize it to one. It suffices to consider the case in which
more than $n$ pairs are at unit distance.

* **$f=1$.** Apply the [unique-diameter theorem, 1930](https://github.com/blakestone-x/math/blob/2297e504fb6d66834513e1042749e4618afc2cfa/Erdos-132-convex-lattice/unique-diameter-two-rare-distances-1930/theorem.md).
* **$f=2$.** Apply the [two-disjoint-edges corollary, 1980](https://github.com/blakestone-x/math/blob/e74b7da56784a9797d9f68046fd983fc1dde9ffc/Erdos-132-convex-lattice/two-diameters-lost-outer-contact-1980/closure.md).
  This includes both possibilities for unit pairs off the four
  diameter endpoints. For $5\le n\le18$ it imports the
  [four-endpoint classification bridge, 1937](https://github.com/blakestone-x/math/blob/ad817bc55a1d67725f98838fe5f8a73e52387911/Erdos-132-convex-lattice/no-unit-cut-third-rank-1937/finite.md).
* **$f\ge4$.** The [matching theorem, 2057](https://github.com/blakestone-x/math/blob/e0373f02967c8bc4fedeecae2aa024596c1bd885/Erdos-132-convex-lattice/pure-diameter-matchings-four-or-more-2057/theorem.md)
  gives the stronger conclusion that the third-largest distinct
  distance occurs at most $n-1$ times under the unit-richness
  assumption.

It remains to consider **$f=3$**. Call the six diameter endpoints
active. If every other site has a unit neighbor, apply the
[supported three-edge theorem, 1922](https://github.com/blakestone-x/math/blob/68b646ba507ee2d5f2d37de1ee5059d396e2426b/Erdos-132-convex-lattice/three-supported-diameter-edges-1922/theorem.md).
Hence suppose some site has neither a diameter nor a unit neighbor.

A **cut** is a unit pair with both ends inactive. When cuts occur,
the [component ledger, 1960](https://github.com/blakestone-x/math/blob/c8303516951ceb2230b7bd448097150b82eee3ff/Erdos-132-convex-lattice/unit-cut-diameter-component-ledger-1960/theorem.md)
places their endpoints and the active sites in strict convex position.
The three diameter pairs join opposite active indices in cyclic
order, since disjoint diameters cross. Each cut crosses all three,
so its two ends lie in opposite gaps of the six active sites:
one end between indices $r,r+1$, the other between $r+3,r+4$
modulo six. Thus the number $q$ of occupied **pairs of gaps**,
not of cut edges or connected components, has only the
following possibilities, with $q=0$ meaning there is no cut.

| $q$ | Applicable result |
|---|---|
| 0 | [No cuts, 2056](https://github.com/blakestone-x/math/blob/25d6987b2eaa2de620a8946475896731def7fca4/Erdos-132-convex-lattice/three-diameter-edges-no-cuts-2056/theorem.md) |
| 1 | [One occupied pair of gaps, 2048](https://github.com/blakestone-x/math/blob/832f5351cac39e2f00109845ec79bfc93ca6d16c/Erdos-132-convex-lattice/three-diameter-edges-one-cut-2048/theorem.md) |
| 2 | [Two occupied pairs, 2031](https://github.com/blakestone-x/math/blob/48b170fcef781c85c8f2d4c61be1fc04c9138860/Erdos-132-convex-lattice/three-edge-matching-two-cut-pairs-2031/theorem.md) |
| 3 | [All three pairs occupied, 2026](https://github.com/blakestone-x/math/blob/87b56e5e114145baf8180e640b369529965aaf81/Erdos-132-convex-lattice/three-edge-matching-three-cut-pairs-2026/theorem.md) |

The positive-$q$ rows give a rare third-largest distance.
The zero-cut row as cited uses the general spectra for orders
$10,11,12$ in 1937 when its third-distance estimate alone
does not suffice. In each case there is a second rare distance.
This exhausts the values of $f$, proving the theorem.

The rare length besides the diameter need not be identified by
the same rank in all these proofs. The finite classification
inputs above are used as cited, not re-proved here. This result
does not settle the unrestricted problem for graphs with shared
diameter endpoints.
