# The multicomponent cases of Erdős–Pach #132 at 23 and 24 points (3138)

**Theorem.** Let \(S\) be a set of \(n=23\) or \(n=24\) distinct points in the Euclidean plane. Suppose at least two components of its original diameter graph contain an edge. Then there are two distinct realized positive distances, each occurring on at most \(n\) unordered pairs of \(S\). Isolated vertices are not counted as edge-bearing components.

**Proof.** In a counterexample, [3115] for \(n=23\), or [3126] for \(n=24\), supplies an original diameter forest and an actual selection. Scale the second-largest original distance to one, so the largest is \(D>1\). A selection has distinct original sites \(U,L,R,Y\) with \(UL=UR=D,\ YL=YR=1\), and \(Y\) a diameter-isolate. Its displacement \(q=UY\) is positive.

The original forest's diameter multiplicity is at most \(n-1\), and at least two because there are at least two edge-bearing components. Every nondiameter length therefore occurs on at least \(n+1\) unordered pairs. If twelve or more distances were realized, there would be at least
\[
                  2+11(n+1)>\binom n2
\]
pairs: \(266>253\) at 23, and \(277>276\) at 24. Thus the original set realizes at most eleven distances.

By [3108, Theorem A][3108], every actual selection in this putative failure has \(q>1/10\). If there are exactly two edge-bearing components, [3124] contradicts failure for this very selection. If there are at least three, use the **rarity corollary** of [3134], which includes the case of exactly three stars and applies to this very selection. Both high-displacement antecedents include the boundary \(q=1/10\); Theorem A excludes it as well. The arguments all concern the same original set and actual selection. No order reduction, extra point, or multiplicity of a subset is used. \(\square\)

This result is restricted to these two orders and to at least two edge-bearing diameter components. It is not a theorem for a single diameter tree plus isolates or a solution of the unrestricted problem.

[3115]: https://github.com/blakestone-x/math/blob/2a082ee200de011904d69098308e9e36b9e30ad5/Erdos-132-convex-lattice/order23-selected-fan-necessary-3115/theorem.md
[3126]: https://github.com/blakestone-x/math/blob/29ce0cf20e1935c32635079588756d35370dcae5/Erdos-132-convex-lattice/order24-selected-fan-necessary-3126/theorem.md
[3124]: https://github.com/blakestone-x/math/blob/5511ea88e8eace4d649b4c5e654142ce84b9b022/Erdos-132-convex-lattice/two-component-large-seam-exclusion-3124/theorem.md
[3134]: https://github.com/blakestone-x/math/blob/28fbf0792e9d3dd6e37e97aa1984bfd37e1b5e56/Erdos-132-convex-lattice/three-components-large-angle-3134/theorem.md
[3108]: https://github.com/blakestone-x/math/blob/47d1ddd7d7b8e03d898901fda4bc4b252cb6d938/Erdos-132-convex-lattice/generic-selected-tenth-radial-angular-3108/theorem.md
