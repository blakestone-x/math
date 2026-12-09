# Cactus compression: an exact matching criterion for keeping dimer savings

This sharpens the [cotree reservation criterion](../cotree-reservation/README.md) in the case that the compression \(H\) is a cactus, including loops and digons as cycles. The setting and scope are the same: a lexicographically optimal cotree partition, odd parts with cheap prescribed ports, and a set \(D\) of odd parts that each admit a certified one-pair local saving when left unassigned. No whole-conjecture claim is made.

Let \(\mathcal C\) be the edge-disjoint simple cycles of \(H\), and let \(A\) be the set of all odd parts. Form the bipartite graph whose sides are \(\mathcal C\) and \(A\), with adjacency when the part is a vertex of the cycle. Let \(\nu_0\) be the size of a maximum matching after removing the candidate slots \(D\) from its part side. Then the maximum number of simultaneously reservable members of \(D\) is exactly
\[
 |D|-|\mathcal C|+\nu_0.
\]

**Proof.** Removing one edge from each cycle is sufficient for a forest (the cycles are edge-disjoint), and a forest must omit an edge of each cycle. An odd part assigned to a cycle can remove any cycle edge incident to it by the cheap-port lemma. A port cannot remove one edge in two different cycles. Thus a matching saturating the cycle side is precisely the condition for a forest-plus-assigned-cuts completion, without unnecessary cuts. Such a matching exists: if \(\mathcal C'\subseteq\mathcal C\), each connected component of the union of its cycles has cycle rank equal to the number of cycles it contains. The merge inequality on its vertex set, allowing all induced edges, ensures at least that many odd vertices there. Summing gives Hall's condition for \(\mathcal C'\).

Any saturation must use at least \(|\mathcal C|-\nu_0\) slots from \(D\). Conversely begin with a maximum matching on the noncandidate odd vertices. In the full bipartite graph, extend it by augmenting paths until the cycle side is saturated. Augmentation preserves each already-matched right vertex, so the extension keeps \(\nu_0\) noncandidate slots matched and cannot match more of them (otherwise restriction to those slots would contradict their maximum). This attains the lower bound on slots from \(D\). All unassigned members of \(D\) keep their local savings.

If \(F\) is the optimal cotree score and \(t\) is the exposure count, this yields the required acyclic matching whenever \(|D|-|\mathcal C|+\nu_0\ge(F-t-1)/2\). This test is one ordinary bipartite matching, not an enumeration of compressions. It allows multiple cycles meeting at cut vertices; a single odd articulation cannot pay for both, which is exactly the competition accounted for by the matching.

For instance, let two triangles share an odd articulation and let each triangle have exactly one more odd vertex, both candidates. The shared articulation can cover just one cycle. The formula keeps exactly one of the two candidate savings, reflecting the obstruction invisible to treating the cycles independently.
