# Degree-five all-rank comparison with mixed cycle, edge, and isolated cut components

Let \(G\) be a finite simple 5-regular graph of order \(n>0\). Suppose it has a cut \(A\sqcup B\) with \(|B|\le |A|\), every vertex of \(A\) has at least three neighbors in \(B\), and \(G[B]\) consists of cycles, isolated edges and isolated vertices. Assume that no vertex of \(A\) is adjacent to both endpoints of an isolated edge of \(G[B]\). Then \(G\) satisfies Boyer's comparison at every ordinary rank and, for any one suppressed actor, at every rooted rank. The same proof gives an ordinary fort of size at most \(.467n\). In particular a 5-regular triangle-free graph with such a cut qualifies. This does not say all 5-regular graphs have such a cut.

Start with every vertex of \(B\) white. On each cycle of length at least five, mark vertices with probability \(u=19/100\), independently, and remove a white vertex if it is marked and both cycle neighbors are unmarked. Here and below removal means making the vertex blue. The removed vertices are an independent set and each has marginal \(p=u(1-u)^2=.124659\). On a short cycle of length \(l=3,4\), choose each individual vertex as the sole removal with probability \(p\), and make no removal with remaining probability \(1-lp\). Independently remove each isolated edge as a whole with probability \(v=1/10\), and each isolated vertex with that same probability. All choices are independent across components.

For specified cycle vertices, the joint probability that all \(j\) of them are removed is at most \(J_j\), where \(J_0=1,\ J_1=p,\ J_2=u^2(1-u)^3\), and \(J_j=[u(1-u)]^j\) for \(j\ge3\). For two vertices in one long cycle either they are adjacent (probability zero), or their sets of two immediate neighbors collectively have at least three vertices. A pair on a short cycle cannot both be removed, and on distinct cycles the bound follows from independent marginals. For \(j\ge3\), selected vertices must form an independent set in each long cycle. Their successors in a fixed cyclic orientation are distinct unselected vertices, all of which must be unmarked; this gives the joint bound on each long cycle. On short cycles use the at-most-one rule and \(p\le u(1-u)\).

For each \(x\in A\), repair by restoring to white enough of its removed neighbors to reach two white neighbors, restoring whole K2 components when needed. Earlier repairs can only help. Relative to the initial removal, write \((a,d,e)\) for the numbers of \(x\)'s cross-neighbors in cycles, isolated edges, and isolates, with \(c=a+d+e\in\{3,4,5\}\). Any two specified isolated-edge neighbors belong to different components by assumption. If exactly \(c-1\) cross-neighbors were removed, repair costs at most one when a cycle vertex or isolate is among the removals, and at most two otherwise. If all \(c\) were removed, the total of the same respective costs over the \(c\) subsets of size \(c-1\) still bounds the actual repair: at most three vertices suffice if a singleton restoration is possible and all \(c\) subsets have cost at least one; if not, at most four suffice and all \(c\) subset costs equal two. Thus expected cost at \(x\) is at most
\[
 g(a,d,e)=\sum_{j+z+i=c-1}\binom aj\binom dz\binom ei J_j v^{z+i}
 \bigl(1+\mathbf1_{\{j+i=0\}}\bigr).
\]
The union always consists of whole choices on isolated edges. Every still-blue vertex in \(B\) either has two retained cycle neighbors or has no white neighbor in \(B\). No vertex in \(A\) is turned white, and every \(A\) vertex has two white neighbors after repairs. Thus the final white set is a nonempty ordinary fort.

Let \(\beta=a/3+d/4+e/5\). As a vertex in the corresponding \(B\) class has exactly 3, 4, or 5 cross-neighbors, summing \(\beta\) over \(A\) gives \(|B|\). More precisely summing the three summands gives the sizes of the corresponding three classes. Let
\[
 h(a,d,e)=(1-p)a/3+(1-v)(d/4+e/5)+g(a,d,e).
\]
The expected final white size is at most \(\sum_A h\). Direct rational verification on the 46 nonnegative integer triples with \(c=3,4,5\) gives
\[
 h(a,d,e)\le {467\over1000}(1+\beta)+{327\over1000}(\beta-1).
\]
The minimum margin is \(1/2000\) at \((0,3,0)\). Summing uses \(|B|\le |A|\) and proves the claimed fort bound. For \(k>.468n\), all \(k\)-seeds disjoint from a fort of size at most \(.467n\) fail, so there are at least \(\binom{n-k}{k}\) failed seeds, which dominates the ordinary-path benchmark as well. The audited degree-five band 4155 gives the remaining ranks. The proof is independent of the choice of root.

Primary context: Boyer et al., https://arxiv.org/abs/1801.08910; German, https://arxiv.org/abs/2605.10836v2; Curtis et al., https://arxiv.org/abs/2208.12899. Targeted searching did not locate this particular mixed cut theorem. It extends 4155's white-side matching cut criterion in directions allowing cycles and only three cross-neighbors, with 5-regularity and the no-repeated isolated edge condition as new restrictions, so neither class is asserted to contain the other.


Reproduce the exact inequality with `node check-mixed.cjs`. The sampling, repair bound and rational profiles were independently checked internally.
