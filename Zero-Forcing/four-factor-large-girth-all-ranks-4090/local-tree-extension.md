# Four-regular factors: a local tree condition suffices for every rank

**Theorem.** Let \(G\) have \(n\ge1200\) vertices and a spanning four-regular factor \(H\). If at least \(993n/1000\) vertices of \(H\) have an induced radius-35 ball that is a tree, then every ordinary and every endpoint-rooted path coefficient comparison holds on \(G\) (any suppressed vertex, any extra host edges). In addition to the [girth-70 theorem](theorem.md), this admits localized short cycles in an arbitrary host. The thresholds are sufficient, not necessary.

First use the greedy selection algorithm and coupling of [4090](theorem.md) with reaching depth \(\rho=34\). At each good vertex its own ball is enough; no short-cycle restriction elsewhere enters. The checked infinite-tree acceptance is \(>.5476\), and the local disagreement probability is \(<.0036\), giving selected marginal \(>.544\). Elsewhere lower bound by zero. Thus the selected fraction in some realization exceeds \(.993(.544)>.54\). Its complement \(W\) is nonempty, has size \(<.46n\), and gives two \(H\)-white neighbors to every outside vertex, irrespective of short cycles and host edges. For \(k>.46n\), the same fixed-fort comparison as in 4090 applies.

For the other ranks use the [4085 radius-three repair](../degree-four-factor-transfer-4085/girth-seven.md). The pointwise bound on total survivors is the sum of local nonnegative credits
\[
 \mathbf1_S(v)-\mathbf1_{C_0}(v)-\mathbf1_U(v)
 +\tfrac12\mathbf1_{\{v\in U,\ v\text{ nonisolated in }H[U]\}}.
\]
For a good vertex, its radius-three tree is enough for exactly the conditional branch count \(\mu(p)\) of 4085. Therefore the total expected survivor count is at least \(.993n\mu(p)\); nothing about the conditional distribution at a bad vertex is needed. The same five rows and entropy windows apply through \(.46n\): the new exact interval guard verifies
\[
 .993\mu(p)-m>\tfrac12\sqrt{p(1-p)/1200}
\]
at each row. The 4085 entropy correction bounds remain valid (it uses the same ceiling upper bound \(p+1/600\)), and the universal degree-four coefficient bound gives \(k\le.31n\) independently of local geometry.

For context, an almost-sure assertion on uniform simple random four-regular graphs is already implied by [Robinson–Wormald's Hamiltonicity theorem](https://doi.org/10.1002/rsa.3240050209) and [Boyer et al., Propositions 18–19](https://arxiv.org/abs/1801.08910). In the rooted case break the Hamiltonian cycle at an edge incident to the suppressed root, use it as one endpoint and exclude the other endpoint from independent nonforcing path seeds. The two path-white neighbors at all eligible blue vertices survive host edges. We do not claim this almost-sure consequence as new.

The high-girth theorem does go beyond comparison via a Hamiltonian path even for connected graphs. Take four disjoint connected four-regular graphs of girth at least 70, remove an edge \(a_i b_i\) from each, and add two vertices joined respectively to all \(a_i\)'s and all \(b_i\)'s. No removed edge is a bridge in an even-regular graph. The resulting connected four-regular graph retains girth at least 70 (a cycle using a new vertex must use paths through at least two blocks, between their former edge endpoints). Removing the two new vertices leaves four components, impossible for a graph with a spanning path. Arbitrarily large girth at fixed regular degree is classical, e.g. Erdős–Sachs.

Run node local-tree-check.cjs for the five new exact mean guards, the causal path bound and the ODE enclosure. An independent reconstruction checked the local credit calculation and prior Hamiltonian overlap; no external review is asserted.
