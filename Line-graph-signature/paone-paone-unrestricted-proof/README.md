# Proof of the sharp Paone–Paone line-graph signature bound

**Theorem.** Let \(G\) be a finite connected simple graph, \(L(G)\) its line graph, and \(c(G)=|E(G)|-|V(G)|+1\). If \(s\) denotes the number of positive adjacency eigenvalues minus the number of negative adjacency eigenvalues, then
\[
2s(L(G))\le c(G)+1.
\]
For every integer \(c\ge1\), the maximum signature at cycle rank \(c\) is therefore \(\lfloor(c+1)/2\rfloor\). There is no graph-order, core-girth or rank cutoff. This is [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/en/research/line-graph-signature-beyond-the-2-core/reader/). This review manuscript is not a claim of formalization or external refereeing.

## The induction and its formerly missing step

For even \(k>0\), write \(U(k)\) for the assertion that every simple connected bridgeless graph with only degree-two and degree-three vertices, with represented rank \(k=2|V|-|E|+1\), has an acyclic matching of at least \(k/2-1\) edges. All selected endpoints must induce a forest; adjacent degree-two units are allowed. Write \(F(k)\) for the scalar signature bound at ordinary cycle rank \(k\) on arbitrary connected simple roots.

The [rank-uniform structural proof and replay index](rank-uniform-structural-reduction.md) proves the following implication. Suppose the smaller positive even \(U(e)\) and \(F(e)\) hold. To prove \(U(k)\), remove long chains, doubled and tripled bundles, and ordinary triangles, squares, pentagons, and bare hexagons. Each transfer feeds a general simple bridgeless unit graph into \(U(k-2)\) and restores one pair, except a sterile triangle, which reduces ordinary order at the same rank and lifts with no loss. The finite local port tables test all relevant endpoint states, independent of the size of the exterior. The six bare diamond profiles have a direct even-rank repair, with an independently valid [odd no-gain argument](../uniform-even-structural-odd-no-gain.md) as another route. The residual is a once-subdivided simple bridgeless cubic core of ordinary girth at least six.

Here the [high-girth mixed-transfer and cactus theorem](../high-girth-marking-transfer/README.md) applies exactly to the structural premise \(H(k)\). Its input is \(U(k-2)\), not \(U(k)\). It removes the previous subdivision-density gap: either a rank-two local transfer applies or the canonical two-cut cactus gives an all-order density bound that places the core in the proven literal matching band. The case with no two-cut is included. No high-girth case is left to a rank-by-rank census.

To prove \(F(k)\), apply the cubic-expansion forest relaxation to the rooted graph. An even/even bridge separation uses the smaller even scalar bounds. If all bridge shores are odd and there is a non-loop-leaf bridge, complete the bridge-free blocks by loop leaves, use the smaller even constructive assertions, and combine the resulting matchings. The completed ranks are at most \(k-2\); their accumulated matching gives \(k/2-1\) pairs. In the loop-only case the constructive assertion \(U(k)\), already established at this rank, lifts to the cubic expansion. The forest obstruction gives \(s(L(G))\le k-1-(k/2-1)=k/2\). The cubic splitting here is an equality-space embedding of the **relaxation**, not a claim that vertex splitting preserves the true line-graph signature.

Thus the audited bases \(U(4),\ldots,U(12)\), the vacuous \(U(2)\), and \(F(2),\ldots,F(12)\) start strong even induction. The only remaining rank cases are odd roots. Attaching a fresh square by a bridge at an arbitrary vertex preserves the signature (a singular congruence with zero diagonal response) and adds one cycle. Apply the next even bound to recover the odd bound, including \(c=1\). For trees the signature bound follows from the known tree case. The [lower examples in the original paper, Theorem 5.3](https://aletheia-technologies.it/en/research/line-graph-signature-beyond-the-2-core/reader/) give the matching equality examples for all \(c\ge1\).

The [verification ledger](verification.md) distinguishes finite certificates, analytic steps, and the scope of the internal review.
