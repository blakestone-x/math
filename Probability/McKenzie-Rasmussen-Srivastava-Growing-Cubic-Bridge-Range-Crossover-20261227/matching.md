# Exact crossover order for the constructed growing cubic bridge traps

Candidate independent companion, 27 December 2026. Parent exact manuscript 12431B SHA f11f46f97cac53bde3525fedace4bd7cf57b22cccd7e7db9a54f00c8cc4f669c, McKenzie–Rasmussen–Srivastava–Sauerwald–Sun–Vagnozzi ClosedWalk Range SimpleCubic OneThird Upper. Parent independently cold mathematically passed. This companion strengthens the order for the *specific constructed examples*, not a universal graph lower bound. Independent review required.

Source: T. McKenzie, P. M. R. Rasmussen, N. Srivastava, STOC2021, arXiv:2007.12819v3 §6 p19 Open Problem3 https://arxiv.org/pdf/2007.12819v3 (every connected fixed-degree regular graph, every root, even length 2k<n; asks exponent α>1/5 and specifically α=1/2). T. Sauerwald, H. Sun, D. Vagnozzi (SSV), *The Support of Open Versus Closed Random Walks*, ICALP2023 DOI10.4230/LIPIcs.ICALP.2023.103 https://drops.dagstuhl.de/storage/00lipics/lipics-vol261-icalp2023/LIPIcs.ICALP.2023.103/LIPIcs.ICALP.2023.103.pdf. Direct published p103:7 Lemma3.3 provides the uniform open-walk support probability used here; §4 Thm4.1 gives prior path/binary-tree irregular bounded-degree counterexamples and escape mechanism. Thm3.1 p103:6 gives the already-known long-time matching lower order for bounded degree. No new universal lower or first priority claim.

## Theorem

For absolute A sufficiently large as chosen in the audited parent, set \(L=\lceil A\max(t^{1/3},\sqrt{t/D})\rceil\). Form the simple cubic graph consisting of a chain of L diamonds K4 minus one edge, joined port to port, with each end attached to the root of a separate full binary tree of depth D, and each tree's leaves connected by a simple cycle. The graph is connected, has \(n=4L+2(2^{D+1}-1)\asymp2^D\), and o is a maximizing vertex of the positive normalized top eigenvector of the killed walk on the chain. For all sufficiently large D and integers \(2\le t\le 2^{D/10}\) (even t for nonlazy), there are absolute positive constants c,C such that
\[
c\max(t^{1/3},\sqrt{t/D})
\le E_o[R_t\mid X_t=o]
\le C\max(t^{1/3},\sqrt{t/D}).
\tag{1}
\]
More strongly, for every sequence of such pairs with \(t\to\infty\), conditionally on return, \(R_t\ge c\max(t^{1/3},\sqrt{t/D})\) with probability tending to one, and the normalized range is upper tight. No claim that normalized range converges to a constant or distribution. Both lazy and nonlazy-even conclusions use the same graph and root for each D,t.

In particular the construction's early regime \(t\le D^3\) has exact order \(t^{1/3}\); the later regime \(D^3\le t\le2^{D/10}\) has exact order \(\sqrt{t/D}\), with orders matching at the crossover. Equivalently crossover \((\log n)^3\). This is a growing nonexpander trap and not a theorem about all expanders or all cubic graphs.

## Proof

The parent upper estimate proves the upper bound in (1) for this exact L, graph and root by the return numerator escape argument. Recall also the parent denominator:
\[
p_t:=P_o(X_t=o)\ge(4L)^{-1}\exp(-C_0 t/L^2),
\tag{2}
\]
with absolute C0, for both walk variants at their allowed lengths. Indeed on the chain use the block-constant vector sin(πj/(L+1)), j=1,...,L. Its killed cubic Rayleigh quotient is at least \(1-\pi^2/[12(L+1)^2]\); positive normalized top eigenvector has maximum amplitude squared ≥1/(4L). Spectral diagonal expansion nonnegative at even nonlazy lengths, and at every lazy length via PSD killed lazy matrix. This yields (2) inside the chain alone, hence in the full graph.

Now apply exact SSV Lemma3.3. On a cubic graph for any integer \(1\le s\le n\), starting at any vertex, the *open* walk of block length \(B_s=32\lceil c_1 s^2\rceil\) has range ≥s with probability at least 3/8, for absolute c1≥1, both lazy and nonlazy. In particular no endpoint conditioning and no parity restriction in this block estimate. Partition [0,t] into floor(t/B_s) complete consecutive blocks of length B_s (an overlap at endpoints is harmless). Given every past block, the next begins at some vertex, and its range ≥s with probability at least 3/8 by Markov. If the total R_t<s then every block has range <s. Thus
\[
P_o(R_t<s)\le (5/8)^{\lfloor t/B_s\rfloor}.
\tag{3}
\]
This bound is unconditional, so dividing by p_t gives an upper bound on the bridge small-range event even though that event may correlate strongly with return.

Take \(s=\lfloor\eta L\rfloor\) for a sufficiently small fixed η>0. Along every admissible sequence t→∞, L and s tend to infinity, with s≤n. Since \(B_s\le C_1\eta^2 L^2\) whenever ηL≥1 and s≥1 (use \(c_1s^2+1\le(c_1+1)\eta^2L^2\)), from (2)–(3),
\[
P_o(R_t<s\mid X_t=o)
\le (32/5)\,L\,\exp\!\left(-[c_2/\eta^2-C_0]t/L^2\right)
\tag{4}
\]
with \(c_2=-\log(5/8)/C_1>0\) (the factor 32/5 is 4·8/5 from the floor). Uniformly for all admissible t,D,
\[
L\le2A\max(t^{1/3},\sqrt{t/D})\le2A\sqrt t,\qquad
t/L^2\ge (4A^2)^{-1}\min(t^{1/3},D).
\]
From \(t\le2^{D/10}\) follows \(D\ge10\log_2t\). Therefore for sufficiently large t, \(\min(t^{1/3},D)\ge\log t\), with natural logarithm. Choose η sufficiently small that
\[
(c_2/\eta^2-C_0)/(4A^2)>2.
\]
Then (4) is bounded by \(C_A t^{-3/2}\), uniformly as t grows, proving the asserted high-probability lower bound. For large t, \(s\ge(\eta/2)L\); hence mean range ≥s times its visit probability lower. For bounded t the lower estimate follows by \(R_t\ge1\) with c adjusted since max(t^{1/3},√(t/D))≤√t. All constants independent of D,t. Upper tightness from Markov and parent upper bound. This completes proof.

## Scope

The novel upper exponent and regularity are from the parent, with SSV prior mechanism credited. The same-family lower here is a clean consequence of an existing SSV open-walk probability bound plus the special killed return denominator, not an improvement of universal closed-walk lower bounds. No uniform-root or fixed-expansion assertion. The original source's query about some α>1/5 remains open; this program bounds the possible fixed-degree regular universal exponent above by 1/3, not below by 1/3. No public edits.
