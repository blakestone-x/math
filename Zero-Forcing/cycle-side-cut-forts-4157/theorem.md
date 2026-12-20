# An all-ranks degree-five cut criterion with cycles on the white side

**Theorem.** Let \(G\) be an \(n\)-vertex graph with a cut \(V(G)=A\sqcup B\), \(|B|\le n/2\), such that \(G[B]\) is a disjoint union of cycles and isolated vertices and every vertex of \(A\) has at least three neighbors in \(B\). If \(\delta(G)\ge5\), Boyer's ordinary path comparison holds at every rank. With one suppressed actor, the corresponding rooted comparison holds when all eligible actors have degree at least five; no degree condition is needed at the suppressed vertex.

We construct an ordinary fort of size at most \(0.46672n\). A fort is a nonempty set \(W\) such that every vertex outside it has zero or at least two neighbors in \(W\). Consequently a seed disjoint from it fails even without actor suppression. Start with all \(B\) white and remove a random subset \(U\) from \(B\), independently across components:
- On a cycle of length at least five, mark each vertex with probability \(1/5\), and remove exactly those marked vertices both of whose cyclic neighbors are unmarked.
- On a cycle of length three or four, remove a uniformly chosen singleton with probability \(16|C|/125\) and none otherwise.
- At an isolated vertex remove it with probability \(16/125\).

Every vertex has removal probability \(p=16/125=.128\). The joint removal probability for two distinct vertices is at most \(q=64/3125=.02048\): in separate components it is \(p^2\le q\), on short cycles it is zero, and on a longer cycle it is zero for adjacent vertices or at most \((1/5)^2(4/5)^3\) for nonadjacent vertices, which have at least three distinct neighbors between them.

Fix any three distinct neighbors in \(B\) of each vertex of \(A\). Process the vertices of \(A\) in any order, restoring removed members of their fixed triples until two members are white. If \(r\) of the triple were originally removed, this needs at most \(\max(0,r-1)\le\binom r2\) restorations, since previous restorations can only help. Thus the expected number of restorations is at most \(3q|A|\). The final white set \(W\) is a fort: all \(A\)-vertices see at least two of it, remaining removed vertices on cycles see their two cyclic neighbors white (removed cyclic vertices were independent), and isolated vertices outside \(W\) see no white in \(B\). For a nonempty graph, the cut requirement ensures \(A\ne\varnothing\), and its repaired triples ensure \(W\ne\varnothing\). Taking expectations, some fort has size at most
\[
 (1-p)|B|+3q|A|\le \tfrac12(1-p+3q)n=.46672n.
\]
The inequality uses \(1-p>3q\). At every integer \(k\ge.468n\) its avoiders number at least \(\binom{n-k}{k}\), which is the endpoint-rooted path failure count and is at least the ordinary path failure count. The unrestricted [46.8 percent low band](../uniform-degree-five-468-band-4155/theorem.md) covers all lower ranks.

This complements the [cut with an induced matching and four cross-neighbors](../uniform-degree-five-468-band-4155/cut-fort.md): here there may be long cycles and three cross-neighbors, and the proof does not assume triangles are absent. It is a sufficient cut condition, not a structural theorem asserting such a cut exists for every graph of minimum degree five.

[Companion 5-regular mixed-edge criterion](mixed-five-regular.md). The probabilistic construction and numerical constants were independently checked internally.
