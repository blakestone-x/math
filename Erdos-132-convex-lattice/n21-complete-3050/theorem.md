# Two rare distances among any 21 planar points (3050)

**Theorem.** Every set $S$ of 21 distinct points in the Euclidean plane determines two different positive distances, each realized by at most 21 unordered pairs of points of $S$.

A distance counts only if it occurs at least once. All pair multiplicities concern the original 21 points. This proves just the order-21 case of the two-distance question of Erdős and Pach.

**Proof.** Assume fewer than two distances with the stated multiplicity exist. Normalize the second-largest distinct distance to one; it exists because four mutually equidistant planar points would give three displacement vectors with a positive-definite Gram matrix. An actual cut is a unit pair joining two isolates of the original diameter graph.

The structural theorem [2941] gives an original diameter forest without any actual cut, and leaves exactly the following two possibilities.

1. The diameter graph has exactly one component containing an edge. This is excluded by [3048], which applies to the original 21-point set and does not assume a case by case deletion of sites.
2. The diameter graph has two components containing edges, both nonstars. The no-cut condition from [2941] is on the original graph. Thus [3049] applies on the original 21 points and proves that two different rare distances exist after all.

These cases exhaust the alternatives in [2941], a contradiction. ∎

No count or threshold for order 22 is used. This does not prove the conjecture for all orders or its asymptotic version, and does not claim formalization, peer review, or priority.

Proof replay: `sha256sum -c 3050.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the structure of the frozen public pin table; the original case exhaustion appears above.

[2941]: https://github.com/blakestone-x/math/blob/048077797f63807d26ad8cc37b2bda679d40b186/Erdos-132-convex-lattice/n21-unified-geometric-rank-obstruction-2941/theorem.md
[3048]: https://github.com/blakestone-x/math/blob/d1cd1250d6cb9523bc2a44a3f345300291163292/Erdos-132-convex-lattice/n21-connected-diameter-tree-3048/theorem.md
[3049]: https://github.com/blakestone-x/math/blob/900e79fb68b97a702b7ba5f30022d0875e728bf8/Erdos-132-convex-lattice/n21-two-nonstars-no-cut-3049/theorem.md
