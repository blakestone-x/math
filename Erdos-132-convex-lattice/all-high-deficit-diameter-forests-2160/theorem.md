# Two rare distances in every high-deficit diameter forest

Let $S$ consist of $n\ge5$ distinct points in the Euclidean plane. Suppose there are at least three distinct realized distances, with the three largest written $D>1>d$ after scaling. Let $G$ be the graph on $S$ whose edges are the pairs at distance $D$. Write $p=D^2-1$ and $\delta=1-d^2$.

**Theorem.** If $G$ is a forest and $\delta\ge p$, then two distinct realized distances each occur on at most $n$ unordered pairs. Isolated vertices and unit pairs between them are unrestricted.

**Proof.** Let $h$ denote the number of nontrivial components of $G$, $\rho$ its induced matching number, and $\nu$ its ordinary matching number. At least one diameter is realized, so $h\ge1$. Choosing one edge from each nontrivial component produces an induced matching: among the chosen vertices, edges in different components are impossible, and within each component exactly two vertices were chosen. Hence $\nu\ge\rho\ge h$.

* If $h=1$, use [2113](../connected-high-deficit-diameter-tree-rarity-2113/corollary.md).
* If $h=2$, then $\rho=2$, $\rho=3$, or $\rho\ge4$. Apply [2131](../two-component-induced-two-diameter-rarity-2131/theorem.md), [2137](../two-component-induced-three-diameter-rarity-2137/theorem.md), or [2090](../high-deficit-induced-diameter-forests-2090/theorem.md), respectively.
* If $h=3$ and $\nu\ge4$, apply [2134](../three-components-ordinary-matching-four-2134/theorem.md). Otherwise $\nu=3$ and [2155](../high-deficit-three-diameter-stars-2155/theorem.md) applies. Indeed, each nontrivial tree then has matching number one, so is a star, allowing a single edge. To see that it is a star, a nonstar tree has a path of at least three edges, whose first and third edges are disjoint.
* If $h\ge4$, apply [2081](../high-deficit-arbitrary-diameter-forests-2081/theorem.md).

Each cited result applies at the same threshold $\delta\ge p$, including equality, and permits arbitrary isolated sites. This exhausts the forest cases. $\square$

The argument identifies the diameter as a rare distance, but a second witness is not always the literal second- or third-longest distance in the small-component proofs. This is a synthesis of the cited component theorems, not a claim that the conjecture holds for low-deficit forests or for diameter graphs with cycles. No novelty claim is made for the final case split.
