# Every original order-22 configuration with an actual unit cut (3002)

**Theorem.** Let \(S\) be a set of 22 distinct points in the Euclidean plane. Normalize its second-largest distinct realized distance to one, and let \(G\) be the graph on \(S\) whose edges are exactly the pairs at the diameter. If an original unit pair has both endpoints isolated in \(G\), then there are two distinct positive distances each realized by at most 22 unordered pairs of points of \(S\).

**Proof.** There is a second-largest realized distance: a set with just one positive distance in the plane has at most three points, since the displacement vectors from one of four equidistant points to the other three would have a positive-definite \(3\times3\) Gram matrix (diagonal \(a^2\) and off-diagonal \(a^2/2\), where \(a\) is their sole positive distance). The given pair is an actual cut in the terminology of the antecedents.

Let \(k\) be the number of connected components of \(G\) containing at least one edge. There is at least one diameter pair, so \(k\ge1\). If \(k=1\), apply [2985]. If \(k\ge3\), apply [2961]. Finally suppose \(k=2\). Count the components that are not stars, where a single edge is a star. With zero nonstars apply [2215]; with exactly one apply [2976]; with two apply [2990].

The five alternatives are mutually exclusive and exhaustive. The partition is on the original graph and does not rely on any graph simplification or even on establishing acyclicity separately; where needed, the antecedents handle the forest assertion. Each antecedent supplies the two distances with multiplicities counted on the original \(S\), so no distance count or cut is transferred from a subset. ∎

No assumptions on the number of distances, the minimum, pins, fans, or seam selection are used. Equivalently, a counterexample at order 22 must have no unit pair joining two diameter-isolates. This does not treat arbitrary no-cut configurations, settle unrestricted order 22, or prove the full Erdős–Pach conjecture.

[2985]: https://github.com/blakestone-x/math/blob/a21b8e80c022969c25f7556913d8c6c9a1f94fdd/Erdos-132-convex-lattice/n22-connected-any-actual-cut-2985/theorem.md
[2961]: https://github.com/blakestone-x/math/blob/e54ec8601fe862a0a8e7bd932fc9d46d4c41eb06/Erdos-132-convex-lattice/n22-higher-component-closure-2961/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/82860c4e24b94a4966f6552d89d56482cede2574/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2976]: https://github.com/blakestone-x/math/blob/71966bff6075780bb491484b3286a3dedcd33b4e/Erdos-132-convex-lattice/n22-one-nonstar-any-actual-cut-2976/theorem.md
[2990]: https://github.com/blakestone-x/math/blob/27fafd112c7dd3a6416c0c2332891052b9a1ffba/Erdos-132-convex-lattice/n22-two-nonstars-all-pins-all-cuts-2990/theorem.md
