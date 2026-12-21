# A linear threshold for even-path domination by trees with many leaves

**Theorem.** Let \(m\ge3\) be odd and let \(H\) be a tree with \(E\) edges, \(L\ge m+1\) leaves, and \(B\) branch vertices (degree at least three). If
\[
E\ge m\left(1+\frac{2B}{L-2}\right),
\]
then \(t(H,G)^m\ge t(P_{m+1},G)^E\) for every finite nonempty host graph \(G\). In particular \(E\ge3m\) suffices. This strengthens the high-leaf case of [4209](../positive-surplus-transport-4209/theorem.md); the universal linear threshold for the [Behague–Crudele–Noel–Simbaqueba problem](https://arxiv.org/html/2305.16542v2#S8) remains open.

**Proof.** Put \(P=L-2\) and \(s=1+2B/P\). The tree surplus identity gives \(\sum_{\deg v\ge3}(\deg v-2)=P\), so \(1\le s\le3\). On target vertices \(0,\ldots,m\), with \(a=(m-1)/2\), route the odd interior site \(2j-1\) to \(2j+1\) with weight \(j\), and the even interior site \(2j\) to \(2j-2\) with weight \(a-j+1\), \(1\le j\le a\). Each interior has outward minus inward weight one and endpoints receive \(a\). Number edges by the smaller endpoint: each odd edge carries first steps of total weight \(a+1\), each even edge second steps of total weight \(a\). Every individual link weight \(c\le a\).

For \(\theta\in[0,1]\) put \(r=\theta-s(1-\theta)\) and
\[
q_o=\frac{E+rm}{m(E-r)},\quad q_e=\frac{E-rm}{m(E-r)},\quad
\alpha=q_o+q_e=\frac{2E}{m(E-r)}.
\]
Choose a baseline edge with probability \(q_o\) or \(q_e\) according to its index parity, then orient the source bipartition fairly onto its endpoints. These probabilities sum to one because \(a q_o+(a+1)q_e=1\). On a link of weight \(c\), conditional on its first edge move each leaf at departure to arrival with probability \(2\theta\alpha c/(q_o L)\). The two directions are compatible since no leaves are adjacent. Conditional on the second edge, choose at most one endpoint, assigning each eligible direction probability \(2(1-\theta)\alpha c/(q_eP)\), and move all branch vertices at that endpoint from the link arrival back to the departure. They form a subset of one bipartition class. Every moved vertex stays adjacent in the target to its unchanged neighbors. Zero-weight operations are omitted when a baseline probability is zero. The required probability guards, using the one-link maximum \(a\) and the even-edge aggregate \(a\), are
\[
L(E+rm)\ge 2\theta E(m-1),\qquad P(E-rm)\ge 2(1-\theta)E(m-1).
\]

The expected available leaf or branch surplus before a move is respectively \(L/2\) or \(P/2\), by fair orientation. Thus both actions jointly give surplus correction \(+\alpha c\) at departure and \(-\alpha c\) at arrival. The ratio of expected moved degree to expected moved positive surplus is \(s\) for the branch operation, because its choice does not depend on the orientation. The net load shifted from odd to even is \(r\alpha c\). Hence each edge has expected load \(E q_o-r\alpha(a+1)=E/m\) or \(E q_e+r\alpha a=E/m\). Baseline expected surplus at a vertex is the negative sum of incident baseline edge probabilities; the corrections give zero at interiors and \(-q_e-\alpha a=-1\) at endpoints, at least \(-E/m\). Since incident expected edge load minus expected surplus equals twice expected vertex load, this is the uniform-edge, bounded-vertex certificate of [Lemma 2.6](https://arxiv.org/html/2305.16542v2), as in 4209.

To obtain the guards when \(E>sm\), use the fixed point
\[
\theta=\frac{L(E+rm)}{L(E+rm)+P(E-rm)}.
\]
Both denominator terms are positive on the whole interval, so continuity supplies a fixed point. Their sum exceeds \(2E(m-1)\) because the difference is \(2((L-m)E+rm)\ge 2(E-sm)>0\). The split at this point proves both guards. For a rational choice put \(D=2E(m-1)-Lm(1+s)\); use \(\theta=1\) if \(D\le L(E-sm)\), otherwise \(\theta=L(E-sm)/D\). The leaf guard then holds (with equality in the second case); the branch guard is trivial at \(\theta=1\), and follows from the sum in the second case. If \(E=sm\), use \(\theta=0\); the odd probability is zero and the branch guard follows from \(P\ge m-1\). This completes the proof.

**Audit and limits.** An independent referee reconstructed the budget, normalization and vertex loads. The accompanying integer replay checks both capacity guards including the zero odd-weight boundary. The original article and adjacent repo proofs were checked for a subsuming high-leaf statement; this uses the pre-existing method of batch 4209 but modifies its fixed one-half transport split. This does not settle a linear threshold for the low-leaf case, or show that the high-leaf factor three is sharp. No external peer review.
