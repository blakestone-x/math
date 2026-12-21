# A source-wide two-step transport test for even-path domination

Let \(H\) be a tree with \(E\) edges, and \(m\ge3\) odd. Suppose there are numbers \(w_v\in[0,1]\) with \(w_v+w_u\le1\) on every edge. Put
\[
 C=\sum_v(2-\deg_H(v))w_v,\qquad T=\sum_v\deg_H(v)w_v .
\]
If \(E\ge m\) and
\[
 mT\le EC,\qquad EC+mT\ge 2E(m-1),
\]
then \(H\) dominates the \(m\)-edge path in normalized homomorphism density for every finite nonempty host, in the sense of [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/html/2305.16542v2#S8). These are two linear inequalities on a fractional independent set of the source. There are no neutrality constraints on the source's branches and no straight spine or decorated-ray hypothesis.

**Proof.** Let \(H\) have bipartition \(A,B\). Take one \(U\) uniform on \([0,1]\); include \(v\in A\) if \(U<w_v\) and \(v\in B\) if \(U>1-w_v\). This is an independent set with marginals \(w_v\), by the edge guards. Put \(a=(m-1)/2\), \(\rho=T/(EC)\), and \(D=2/(1-\rho)\). The guards give \(C\ge m-1>0\) and \(0\le\rho\le1/m\). In the target path label vertices \(0,\ldots,m\) and edges by their smaller endpoint. Route an interior odd site rightward by two and an interior even site leftward by two, moving to their corresponding parity endpoints. Let \(k_i\) count the number of origin sites whose arrows eventually pass through \(i\), including \(i\) (\((i+1)/2\) on odd sites and \((m+1-i)/2\) on even). This gives one unit of net outward flow at each interior and \(a\) into each endpoint. Every odd launch edge is crossed initially by two arrows of total weight \(a+1\); every even edge is crossed as the second step by arrows of total weight \(a\). In particular \(k_i\le a\).

Choose a baseline target edge with probability
\[
 q_o=(1+D\rho(a+1))/m,\qquad q_e=(1-D\rho a)/m
\]
according to parity, then assign the two source bipartition classes fairly to that edge's endpoints. The weights are nonnegative and normalize since \(a q_o+(a+1)q_e=1\). On an odd launch edge sample the independent set above. For each selected source vertex now at color \(i\), apply its two-step recoloring with probability \(2Dk_i/(m C q_o)\). This conditional probability is at most one, since \(k_i\le a\) and the second guard says \(C(1+m\rho)\ge2(m-1)\). On even edges do nothing, so no division by \(q_e\) occurs if it vanishes. No adjacent vertices move, so every moved vertex retains all neighbors at the intermediary and the result is a homomorphism. Moved vertices have edge-disjoint incident edge sets, allowing all effects to be added linearly. Fair orientation and marginals give expected outward transport of negative charge \(Dk_i/m\) and edge-load transfer \(Dk_i T/(mC)\) on the corresponding pair of edges; charge is signed, so vertices of degree above two contribute with the opposite sign and are fully accounted for.

Each odd edge then has expected load \(E q_o-(a+1)DT/(mC)=E/m\); the even-edge identity with plus \(aDT/(mC)\) is analogous. The usual baseline charge (degree minus two) at a site is the negative sum of incident edge probabilities. Interior sites gain \(D/m=q_o+q_e\), so finish with zero charge. Endpoints have charge \(-q_e-Da/m=-1\ge-E/m\). These are precisely the edge-load and vertex-load inequalities in the [homomorphism certificate](https://arxiv.org/html/2305.16542v2) (Lemma 2.6), completing the proof.

## A short-segment low-leaf family

Suppose \(H\) has a branch vertex and exactly \(m-1\) leaves. Suppress degree-two vertices to define maximal segments between leaves and branch vertices or between pairs of branch vertices. Count \(Q\) segments which are either leaf-to-branch of even length or branch-to-branch of odd length. If \(E\ge m\) and \(Q\le E/m\), the comparison follows. Indeed set all leaves to weight one and all branch vertices to zero, giving \(C=m-1\). Taking no degree-two vertices gives \(T=m-1\). Selecting alternating eligible degree-two sites along each segment covers every edge except one per counted segment (the selected source sites are independent even across segments). This gives \(T=E-Q\). The convex combination attaining \(T=E(m-1)/m\) is available under the hypothesis and satisfies both guards with equality. This includes linear-size trees obtained by taking any bounded-degree tree skeleton with \(m-1\) leaves, making every branch-to-branch edge a segment of length two, and all leaf-to-branch segments of length one or three. It also handles small numbers of exceptions to those segment parities. There need be neither long neutral rays nor many leaves beyond the target length.

Prior [4209](../positive-surplus-transport-4209/theorem.md) and [4224](../many-leaf-linear-threshold-4224/theorem.md) split opposite charges using separate families of moves and the latter closes the many-leaf regime; [4229](../neutral-reach-thirteen-4229/theorem.md) handles neutral bundles. Here one mixed independent-set distribution can jointly move arbitrary signed source contributions without neutrality. The criterion itself requires \(C\ge m-1\) and \(C\le\) the number of leaves, so it does not settle the genuinely low-leaf problem. An independent internal check reconstructed both load signs and the equality case \(q_e=0\); a companion replay checks the parity-arrow flows. No external peer review.
