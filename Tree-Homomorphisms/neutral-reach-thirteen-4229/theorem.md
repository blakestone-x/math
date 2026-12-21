# Linear even-path domination with shorter neutral terminal reach

Retain the full neutral decorated-bundle hypotheses and notation of [4194](../bundled-decorated-rays-4194/theorem.md): disjoint whole terminal-ray modules, parity-synchronized bundles with sizes \(a_g\), spine lengths \(L_g\), and branch currents cancelling in expectation at each corresponding spine index. For odd \(m\ge3\) choose each even \(2\le d_g\le\min(m-1,2\lceil L_g/2\rceil)\), write \(D=\sum_g a_g d_g\), and let \(W_g\) be the maximum expected per-ray edge weight over the last \(d_g-1\) spine indices. Write \(\overline W=\sum_g a_g d_g W_g/D\). If a source tree of \(E\) edges satisfies
\[
 D\ge13m,\qquad E\ge13m\overline W ,
\]
then it dominates the \(m\)-edge path in the normalized homomorphism order of [Behague–Crudele–Noel–Simbaqueba](https://arxiv.org/html/2305.16542v2#S8). For bare disjoint arms with \(d_g\le L_g\), the one condition \(D\ge13m\) suffices, since \(E\ge D\) and \(\overline W=1\).

## Exact load bounds

On target vertices \(0,\ldots,m\) send an interior odd vertex \(i\) rightward by \(d=d_g\), clipped at endpoint \(m\); send an interior even vertex leftward, clipped at 0. Write \(D_i\) for actual displacement. It is positive and even. The launch edge is odd-indexed, when numbering by its smaller vertex. Use the existing parity-compatible spine map of 4194: outside attachment remains at its baseline location, at \(i\) if the ray length is even or at the launch neighbor if odd. Put even backtracking on the launch edge before the monotone segment to the tip's destination. The changed edge positions are exactly the last \(D_i-1\) spine indices, each traversing its own off-launch target edge. Their expected weights are between one and \(W_g\). Aggregate branch dipoles still cancel in that bundle. Unlike the earlier proof, use a constant net interior charge correction and bound simultaneous opposite losses and gains separately.

For a fixed bundle, let \(k_i\) be the number of predecessors of \(i\) along all repeated jumps, including \(i\). For an odd \(i\) this is \(1+\lfloor(i-1)/d\rfloor\); for even \(i\) it is \(1+\lfloor(m-1-i)/d\rfloor\). These counts give net unit outward charge at every interior when the amount on each arrow is \(k_i\), since each interior source has a unique jump route to its parity endpoint. Both endpoints receive \((m-1)/2\) units. Also \(k_i\le2m/d\).

For an edge \(j\), \(\sum k_i\) over jumps crossing it off-launch is at most \((m-1)/2\). Indeed each counted predecessor is the start of a distinct route crossing this edge exactly once; possible starts are odd interior sites at or left of \(j\) and even interior sites at or right of \(j+1\). There are \((m-1)/2\) such sites when \(j\) is even and one more when \(j\) is odd. In the latter case the immediate left and right origins \(j,j+1\) both cross at launch and cannot enter this off-launch count.

Only an odd edge \(j\) can lose load, from its two eligible origins \(j,j+1\). Its sum of withdrawn units before weights is bounded by
\[
 (D_j-1)k_j+(D_{j+1}-1)k_{j+1}<2m.
\]
If \(d\le m/2\), bound it by \((d-1)(2+(m-3)/d)<2m\); the distances to possible predecessors sum to \(m-3\). If \(d>m/2\), at most one \(k_i\) equals two, and neither exceeds two. An origin with \(k_i=2\) satisfies \(D_i\le m-d-1\) by clipping, so the result follows from \(2(m-d-2)+(d-1)<2m\). If both \(k_i=1\), the two clipped launch losses sum to at most \((m-j-1)+j=m-1\).

Take \(A=26/9\). For bundle \(g\), schedule probability mass \(t_{gi}=A d_g k_i/(Dm)\) for the joint alteration at origin \(i\). It transports expected charge \(a_g t_{gi}\). The above bounds give edge corrections \(C_e\in[-2A\overline W,(A/2)\overline W]\), as \(\sum_g a_g d_g/D=1\). Pick baseline edge probabilities \(q_e=1/m-C_e/E\), so the final edge loads equal \(E/m\) and \(\sum q_e=1\). The assumed edge bound gives
\[
 \frac{8}{9m}\le q_e\le\frac{13}{9m}.
\]
The joint operation is chosen with conditional probability \(2t_{gi}/q_e\) on the launch edge and compatible global orientation, so it is valid since \(t_{gi}\le2A/D\le4/(9m)\). At most one origin per bundle launches in a realized edge and orientation; distinct bundles may be altered simultaneously without interfering. Fair orientation gives the same baseline negative charges as in 4194, and the net interior amount \(A/m\) cancels the worst possible sum of adjacent baseline probabilities. Endpoint charge is at least \(-A-1>-4\ge-E/m\). This proves the uniform edge-load and allowable vertex-load homomorphism certificate, by the same [Lemma 2.6](https://arxiv.org/html/2305.16542v2) as 4194.

For example, attach a bare arm of length 28 to each of the \((m+1)/2\) leaves of a balanced rooted full binary core; for odd \(m\ge29\), set every \(d_g=28\). Then \(D=14(m+1)\), \(E=15m+13\), and the tree has at most \(m\) leaves and logarithmic-plus-constant diameter. Neither a long straight segment nor a large unweighted leaf count is necessary. This example separates specific earlier sufficient criteria but is not a lower bound for every earlier method. Internally audited via the exact 4194 load bookkeeping and an exact finite replay of 4,950 arrow profiles including 661,650 edge checks; no external peer review or universal linear threshold claim.
