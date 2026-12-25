# Sharp temperature orders for exact tree agreement and algorithm-order agreement: removing both logarithms in Kúsz's spanning-tree thresholds

**Candidate manuscript, December 25, 2026.** Independent mathematical and priority audits required.

## Abstract

For iid uniform edge labels on the complete graph, the Gibbs weighted spanning tree interpolates between the uniform and the minimum spanning tree. Kúsz (arXiv:2410.18269, Theorems 1.4 and 1.5, Problem 2) determined the thresholds for agreement of the Aldous–Broder and Prim construction orders and agreement of the two tree edge sets up to a logarithmic factor. We remove both logarithms. Exact agreement of the tree edge sets occurs with probability tending to one when \(\beta_n/n^2\to\infty\), and exact agreement of the two algorithms' complete construction orders occurs with probability tending to one when \(\beta_n/n^3\to\infty\). Combined with Kúsz's prior converses for the small ratios, these identify the two threshold orders up to constant factors. Our proof for the tree uses the matrix-tree determinant relative to the minimum spanning tree, conditional uniform off-tree excess labels, and an order-statistic sum. Our proof for the construction order uses the electrical exit identity and a Prim path lemma, then averages over numerical label spacings rather than insisting that all spacings exceed a logarithmic multiple of the thermal scale. We also bound the tree agreement probability away from both zero and one throughout the constant-order critical regime, and bound the complete-order agreement probability away from zero at the algorithmic critical scale. No precise critical scaling law is claimed.

## 1. Model and source

Let \(n\ge3\), \(K_n\) be the complete graph on \(n\) vertices, \(m=\binom n2\), and let \((U_e)_{e\in E(K_n)}\) be independent uniform \([0,1]\) labels. With probability one the labels are distinct. The minimum spanning tree \(M\) is unique. Write \(w_e=e^{-\beta U_e}\) for finite inverse temperature \(\beta\ge0\), and \(W_\beta\) for the weighted uniform spanning tree with conditional distribution
\[
\mathbb P(W_\beta=T\mid U)
=\frac{\prod_{e\in T}w_e}{Z_\beta(U)},\qquad
Z_\beta(U)=\sum_{T\text{ spanning tree}}\prod_{e\in T}w_e.
\tag{1}
\]
All probabilities without an explicit conditioning average over the labels and over any required walk or sampled tree.

Fix a deterministic starting vertex \(s=s_n\). Prim's algorithm starts with \(s\) and at each step adds the minimum-labelled edge crossing from its visited set to its unvisited complement, thereby building \(M\). Aldous–Broder runs the weighted random walk with transition probabilities \(w_{xy}/\sum_z w_{xz}\), starting at \(s\), adding the traversed edge whenever a previously unvisited vertex is first discovered. This builds \(W_\beta\) conditional on the labels; use their common environment to compare the two lists of edges in their actual discovery order. Let \(E_n\) be the event that their complete lists agree, including order.

The exact source is Á. Kúsz, *The diameter of random spanning trees interpolating between the UST and the MST of the complete graph*, arXiv:2410.18269, current version checked December 25, 2026, §1. Theorems 1.4(a,b) assert respectively complete construction-order agreement with probability tending to one for \(\beta_n\gg n^3\log n\), and disagreement with probability tending to one for \(\beta_n\ll n^3\). Theorems 1.5(a,b) give the analogous edge-set statements, respectively \(\beta_n\gg n^2\log n\) and \(\beta_n\ll n^2\). Problem 2 expressly asks to close the logarithmic gaps up to constant-factor threshold orders. Here \(a_n\gg b_n\) means \(a_n/b_n\to\infty\), and \(\ll\) means the ratio tends to zero.

**Theorem 1 (exact tree model order).** In the source model,
\[
\begin{array}{ll}
\beta_n/n^2\to\infty &\Longrightarrow \mathbb P(W_{\beta_n}=M)\to1,\\
\beta_n/n^2\to0 &\Longrightarrow \mathbb P(W_{\beta_n}=M)\to0.
\end{array}
\tag{2}
\]
If \(0<a\le \beta_n/n^2\le A<\infty\) eventually, there exist constants \(0<c_a\le C_A<1\) such that
\[
c_a\le\liminf_n\mathbb P(W_{\beta_n}=M)
\le\limsup_n\mathbb P(W_{\beta_n}=M)\le C_A.
\tag{3}
\]
In fact, \(\mathbb P(W_{\beta_n}=M)\to1\) if and only if \(\beta_n/n^2\to\infty\), and it tends to zero if and only if \(\beta_n/n^2\to0\). The upper-temperature agreement regime also implies convergence in probability of the conditional Gibbs mass of \(M\) to one, so the median energy-ranked Gibbs count is one with probability tending to one. This answers the very-high-disorder special case of Makowiec–Salvi–Sun's Question 6 (arXiv:2410.16830).

**Theorem 2 (exact algorithm order).** For each deterministic choice of starting vertex,
\[
\begin{array}{ll}
\beta_n/n^3\to\infty &\Longrightarrow \mathbb P(E_n)\to1,\\
\beta_n/n^3\to0 &\Longrightarrow \mathbb P(E_n)\to0.
\end{array}
\tag{4}
\]
For every \(a>0\), if \(\beta_n/n^3\ge a\) eventually, then \(\liminf_n\mathbb P(E_n)>0\). The second line of (4) is Kúsz's Theorem 1.4(b), not a new lower-disorder result. We prove the first line and the critical positive bound. We do not assert any critical limiting function or an upper bound away from one at each fixed critical ratio for the algorithm-order event. Equations (2) and (4) answer both logarithmic-gap requests of Problem 2.

## 2. Preliminary uniform-order identities

Write \(V_1<\cdots<V_m\) for the sorted labels and \(\pi\) for their permutation of the edges. The permutation is independent of the sorted vector, and is uniform among all \(m!\) permutations. This follows directly by symmetry of the constant joint density on the cube, whose distinct ordering regions have equal volume. Given \(\pi\), both the Prim algorithm and the MST edge set and paths are determined.

For fixed rank \(j\), conditional on \(V_j=u\), the preceding labels in increasing order have the law of the ordered sample of \(j-1\) uniform variables on \([0,u]\). Hence for \(\beta>0\),
\[
\begin{aligned}
\mathbb E\left[\sum_{i<j}e^{-\beta(V_j-V_i)}\mid V_j=u\right]
&=(j-1)\frac{1-e^{-\beta u}}{\beta u}.
\end{aligned}
\]
For \(j\ge2\), the beta density of \(V_j\) gives \(\mathbb E[1/V_j]=m/(j-1)\) by direct beta integration. For \(j=1\) the sum is empty. Thus, uniformly in \(1\le j\le m\),
\[
\mathbb E\sum_{i\le j}e^{-\beta(V_j-V_i)}
\le 1+\frac m\beta .
\tag{5}
\]
The position \(j\) may be any function of the independent permutation \(\pi\), without changing this uniform conditional bound.

We also need a rank-gap estimate. For fixed \(i<j\) and \(k=j-i\), the marginal difference \(V_j-V_i\) has beta distribution with parameters \(k,m+1-k\): the \(m+1\) spacings of \(m\) uniform order statistics, including the two boundary spacings, have jointly uniform density on the simplex. Summing \(k\) consecutive spacings gives this beta distribution. Its density \(m!t^{k-1}(1-t)^{m-k}/[(k-1)!(m-k)!]\) is bounded by \(m^k t^{k-1}/(k-1)!\). Integration against \(e^{-\beta t}\), extended to \([0,\infty)\), gives
\[
\mathbb E e^{-\beta(V_j-V_i)}\le (m/\beta)^{j-i}.
\tag{6}
\]
This estimate is useful whenever \(\beta>m\). It also remains valid conditioned on \(\pi\).

## 3. Matrix-tree ratio relative to the minimum tree

Fix the labels. Choose an arbitrary orientation of each edge, and let \(b_e\in\mathbb R^n\) be its signed incidence vector. Work on the \((n-1)\)-dimensional subspace \({\bf1}^\perp\), where the weighted Laplacian
\[
L=\sum_{e\in E}w_e b_e b_e^{\mathsf T}
\]
is positive definite. Let \(L_M=\sum_{f\in M}w_f b_f b_f^{\mathsf T}\), likewise positive definite there. By the matrix-tree theorem, \(Z_\beta=\det(L|_{{\bf1}^\perp})/n\) and \(\prod_{f\in M}w_f=\det(L_M|_{{\bf1}^\perp})/n\). Define the positive semidefinite symmetric matrix
\[
A=L_M^{-1/2}\left(\sum_{e\notin M}w_e b_e b_e^{\mathsf T}\right)L_M^{-1/2}
\]
on this subspace. Then
\[
\frac{Z_\beta}{\prod_{f\in M}w_f}=\det(I+A),\qquad
\mathbb P(W_\beta=M\mid U)=\det(I+A)^{-1}\ge e^{-\operatorname{tr} A}.
\tag{7}
\]
The inequality follows by summing \(\log(1+x)\le x\) over the nonnegative eigenvalues of \(A\).

On a tree the effective resistance between the endpoints of \(e\) equals the sum of edge resistances along their unique tree path \(P_M(e)\); equivalently \(b_e^{\mathsf T}L_M^{-1}b_e=\sum_{f\in P_M(e)}w_f^{-1}\). This follows by sending unit current along that unique path. Consequently
\[
\operatorname{tr} A
= \sum_{e\notin M} \sum_{f\in P_M(e)}e^{-\beta(U_e-U_f)} .
\tag{8}
\]

Write \(t_e=\max_{f\in P_M(e)}U_f\). The MST cycle criterion states that, given \(M\) and its edge labels, an off-tree label must satisfy \(U_e>t_e\), and these inequalities for all off-tree edges are sufficient for \(M\) to be the unique minimum spanning tree. Indeed replacing a maximum path edge by \(e\) would improve \(M\) if an inequality failed. Conversely if all inequalities hold, Kruskal's algorithm, in increasing edge-label order, rejects each off-tree edge because its endpoints are already joined by lighter tree edges, and accepts the tree edges since they form a forest. Therefore, under this conditioning, the off-tree labels are mutually independent uniform random variables on \([t_e,1]\). This is exactly Kúsz's Lemma 3.2 and is explicitly credited as prior, including its use in the previous threshold argument. For a positive temperature parameter,
\[
\mathbb E[e^{-\beta(U_e-t_e)}\mid M,(U_f)_{f\in M}]
=\frac{1-e^{-\beta(1-t_e)}}{\beta(1-t_e)}
\le\frac1{\beta(1-t_e)} .
\tag{9}
\]

Let \(G\) be the event that every edge of \(M\) has label at most \(1/2\). It has probability tending to one: if the graph of labels at most \(1/2\) is connected, Kruskal finishes within that graph. The graph is the ordinary independent-edge random graph with parameter \(1/2\), and the probability that some cut has no edge is bounded above by \(\sum_{k=1}^{\lfloor n/2\rfloor}\binom nk 2^{-k(n-k)}\to0\), since each summand is at most \((n2^{-n/2})^k\). The event \(G\) is measurable with respect to the conditioning in (9).

Using (8), (9) and \(t_e\le1/2\) on \(G\),
\[
\mathbb E[\operatorname{tr} A\,{\bf1}_G]
\le \frac2\beta\,\mathbb E\!\left[{\bf1}_G\sum_{e\notin M}
\sum_{f\in P_M(e)}e^{-\beta(t_e-U_f)}\right].
\tag{10}
\]
We may now drop \({\bf1}_G\) in the right side and use a different conditioning, namely on the full permutation of ranks. This is not an assertion that off-tree excess labels are independent conditioned on the full ranks; (9) has already integrated them using the MST conditioning. Given the ranks, the maximum path edge of each \(e\notin M\) has a fixed rank \(j(e)\). Every edge of its tree path has a distinct rank at most \(j(e)\). Thus the inner sum in (10) is bounded by the sum in (5) for \(j=j(e)\). By (5) and the number \(m-n+1\) of off-tree edges,
\[
\mathbb E[\operatorname{tr} A\,{\bf1}_G]
\le \frac{2(m-n+1)}{\beta}\left(1+\frac m\beta\right).
\tag{11}
\]

If \(\beta_n/n^2\to\infty\), (11) tends to zero; (7) and \(1-e^{-x}\le x\) imply that the model disagreement probability is at most \(\mathbb P(G^c)+\mathbb E[\operatorname{tr} A\,{\bf1}_G]\to0\). The same bound shows the conditional disagreement probability tends to zero in probability, either directly via Markov or because its expectation tends to zero. If merely \(\beta_n/n^2\ge a>0\), the right side of (11) is bounded by an \(a\)-dependent constant \(B_a<\infty\). Jensen's inequality conditional on \(G\) gives
\[
\mathbb P(W_\beta=M)\ge \mathbb E[e^{-\operatorname{tr} A}{\bf1}_G]
\ge \mathbb P(G)\exp\{-B_a/\mathbb P(G)\}.
\tag{12}
\]
This is bounded away from zero.

For the converse let \(\beta>0\), and put \(h=\min(1/(1\vee\beta),1/4)\). For \(\beta=0\) use the same definition \(h=1/4\). The choice ensures \(\beta h\le1\). Given \(M\) and its labels, on \(G\) each independent event \(U_e-t_e\le h\), for \(e\notin M\), has conditional probability \(h/(1-t_e)\ge h\); here \(h\le1/4<1-t_e\). The number \(N\) of such edges stochastically dominates \(\operatorname{Bin}(m-n+1,h)\). For each of these edges, swapping it into \(M\) for the unique maximum-labelled edge on its path gives a distinct spanning tree of Gibbs weight at least \(e^{-1}\) times that of \(M\). Different inserted off-tree edges produce different trees. Therefore
\[
\mathbb P(W_\beta=M\mid U)\le (1+e^{-1}N)^{-1}.
\tag{13}
\]
When \(\beta_n/n^2\to0\), \((m-n+1)h\to\infty\), so the binomial tends to infinity in probability, and (13) implies model agreement probability tends to zero. This is also Kúsz's prior Theorem 1.5(b); the simple one-edge swaps are a separate proof of that direction using her Lemma 3.2. When \(\beta_n/n^2\le A<\infty\), the binomial probability of being at least one is bounded away from zero uniformly for large \(n\). Since (13) is at most \((1+e^{-1})^{-1}<1\) on that event, the annealed agreement probability is bounded away from one. Together with (12), this proves (2)–(3), and the two claimed iff statements follow by applying their one-sided contrary bounds along subsequences. At \(\beta=0\) the exact agreement probability is also \(n^{-(n-2)}\) by Cayley, consistent with the argument.

## 4. A Prim path property

Fix an environment of distinct labels and the deterministic initial vertex \(s\). Write \(W_i\) for Prim's visited set immediately before its \(i\)-th edge, \(1\le i\le n-1\). Write \(s_i\) for the vertex most recently added to \(W_i\) (with \(s_1=s\)). Let \(g_i\) be the minimum-labelled cut edge from \(W_i\) to its complement, with endpoint \(x_i\) in \(W_i\). The tree edges already built by Prim form a tree on \(W_i\).

**Lemma.** Every edge on the unique path in that partial Prim tree from \(s_i\) to \(x_i\) has label at most \(U_{g_i}\).

Proof. If no previously built edge has label greater than \(U_{g_i}\), the claim is immediate. Otherwise let \(g_j\), \(j<i\), be the last previously built edge with label greater than \(U_{g_i}\). Immediately before \(g_j\) was built, every cut edge of \(W_j\) had label at least \(U_{g_j}>U_{g_i}\). In particular \(g_i\) cannot have its inside endpoint in \(W_j\): its outside endpoint is outside even \(W_i\), hence was outside \(W_j\), and it would have been a lighter cut edge. All edges built strictly after \(g_j\) and before \(g_i\) have labels at most \(U_{g_i}\), by the choice of \(j\). None of those edges can join a vertex of \(W_j\) to a vertex outside \(W_j\), since every edge crossing that fixed cut is heavier than \(U_{g_i}\). The vertices of \(W_i\setminus W_j\) are consequently joined by the partial Prim edges added strictly after \(g_j\): the first such vertex is the new endpoint of \(g_j\), and each later new vertex is connected by an edge originating in the already added new vertices. Both \(s_i\) and \(x_i\) are in this connected subtree. The path between them stays in it and completes the proof. \(\square\)

Let \(P_i\) be this path together with the edge \(g_i\); it goes from \(s_i\) to the unvisited set, and all its labels are at most \(U_{g_i}\).

## 5. Electrical exit estimates and full construction-order agreement

Consider the random walk at the \(i\)-th discovery, on the event that all previous discoveries agree with Prim. Its current location is precisely \(s_i\), its visited set is \(W_i\), and the next edge is the first exit from \(W_i\). Conditional on the entire environment and previous success, its transitions after this stopping time are given by the same weighted walk. Contract all vertices outside \(W_i\) into one absorbing sink, keeping individual cut edges as distinguishable parallel edges. For unit current injected at \(s_i\) and extracted at the sink, denote the nonnegative voltage at an inside vertex \(x\) by \(v(x)\), with sink voltage zero. The probability of exiting via any given edge \(e\) from \(x\) is \(w_e v(x)\). One may verify this either from the usual killed random walk/electrical correspondence or directly using the continuous-time chain on the weighted graph with rates \(w_{xy}\): its embedded jump chain is the given walk, and its expected occupation before hitting the sink solves the symmetric grounded-Laplacian equation with point source at \(s_i\). The expected number of jumps through \(e\) before stopping equals \(w_e\) times the occupation at \(x\), and this number is the exit-edge indicator. The maximum principle gives \(0\le v(x)\le v(s_i)\), and \(v(s_i)\) is the effective resistance from \(s_i\) to the sink. Sending unit current along \(P_i\) bounds this resistance by \(\sum_{f\in P_i}w_f^{-1}\).

It follows that the conditional probability of exiting by an edge other than \(g_i\) is bounded above by
\[
R_i(U)=\sum_{e\in\partial W_i\setminus\{g_i\}}\sum_{f\in P_i}
e^{-\beta(U_e-U_f)}.
\tag{14}
\]
The notation \(\partial W_i\) here means the edge cut. The path lemma is critical: its labels have ranks at most the rank \(j\) of \(g_i\), while every other cut edge has rank greater than \(j\), by the minimum cut choice. Thus conditional on the entire permutation of ranks, every summand in (14) corresponds to a distinct rank pair \(a\le j<c\). For a given difference \(k=c-a\), there are at most \(k\) such pairs spanning the cut in rank positions. By (6), for \(\beta>m\) with \(r=m/\beta<1\),
\[
\mathbb E R_i(U)\le\sum_{k\ge1} k r^k=\frac r{(1-r)^2}.
\tag{15}
\]
This bound is uniform over \(i\), the starting vertex, and every conditioning on the permutation. The possible rank \(j(i)\) need not be monotone in Prim's sequence.

Given the environment, use the chain rule for conditional probabilities of successful discoveries. If any step fails, consider its first failing step; (14) bounds its probability conditional on all previous successes. A union bound over first failures followed by averaging and (15) gives
\[
\mathbb P(E_n^c)
\le (n-1)\frac{m/\beta_n}{(1-m/\beta_n)^2}
\quad(\beta_n>m).
\tag{16}
\]
For \(\beta_n/n^3\to\infty\), the right side tends to zero, proving the first line of (4) without a logarithmic loss.

One also obtains a positive agreement bound at the critical algorithmic scale. In the above exit problem suppress all cut edges except \(g_i\) temporarily, leaving the inside conductance graph unchanged and \(g_i\) as its only exit. Its internal graph is connected by the already built Prim tree. Run this continuous-time chain, and let \(\tau\) be its exit time via \(g_i\). Superimpose independent killing clocks corresponding to the other cut edges whenever the chain is at their inside endpoints (or equivalently exponential clocks in local occupation time). The probability of taking the correct exit in the original chain is exactly
\[
\mathbb E\exp\left(-\int_0^\tau \sum_{e\in\partial W_i\setminus\{g_i\}}
w_e{\bf1}_{\{X_t=x(e)\}}\,dt\right).
\]
This is the standard construction by competing independent exponential rates and is valid even if different cut edges share an inside endpoint. The expectation of the integrated hazard is bounded by \(R_i(U)\), using the same occupation/electrical estimate now for the graph with only \(g_i\) as exit (the path \(P_i\) still exists). All occupation means are finite in this finite connected killed chain. Jensen's inequality therefore gives conditional correct-exit probability at least \(e^{-R_i(U)}\). Applying this at each step of an agreeing history, the strong Markov property at discoveries gives
\[
\mathbb P(E_n\mid U)\ge\prod_{i=1}^{n-1}e^{-R_i(U)} .
\]
Averaging with Jensen again and (15),
\[
\mathbb P(E_n)\ge \exp\left(-(n-1)\frac{m/\beta_n}{(1-m/\beta_n)^2}\right)
\quad(\beta_n>m).
\tag{17}
\]
For \(\beta_n/n^3\ge a>0\), the exponent is bounded and the probability is bounded away from zero.

The second line of (4) follows from the exact cited Kúsz Theorem 1.4(b) under the same edge labels and initial vertex coupling. That theorem uses a nontrivial abundance and symmetry analysis of close cut competitors. It is not re-proved here; no lower-temperature novelty is claimed. Our two quantitative upper-disorder inequalities (16) and (17) remove the log factor in the sufficient regime by replacing a uniform worst-spacing requirement with an ordered-label expected exponential ratio.

## 6. Prior and limits

* Á. Kúsz, *The diameter of random spanning trees interpolating between the UST and the MST of the complete graph*, arXiv:2410.18269, https://arxiv.org/pdf/2410.18269. Theorems 1.4, 1.5 and Problem 2 explicitly state the two logarithmic gaps, the small-ratio converses and the desired threshold order; Lemma 3.2 already proves the independent uniform off-tree conditional law used in (9); her Lemma 3.1 and proof of Theorem 1.4(a) already use independence of order and labels, as does §2 here. Her proof of Theorem 1.5(a) controls significant edges by comparing labels with a logarithmic buffer. Our distinct new upper arguments use determinant trace (8)–(11), the Prim path lemma with electrical exit probabilities, and the mean exponential spacings (5),(6). The existing convergences, local limits, and diameter results are not claimed new.
* L. Makowiec, M. Salvi and R. Sun, *Random spanning trees in random environment*, arXiv:2410.16830v4, §1.3 Question 6 asks among other things about the Gibbs median count \(k_0\) in energy rank. Our high-disorder conclusion \(k_0=1\) with high probability for \(\beta_n\gg n^2\) follows from the stronger model agreement, not a full resolution of their unrelated rank/diameter or intermediate-disorder questions.
* Kirchhoff's matrix-tree theorem, the tree effective-resistance series law, Thomson's principle, and the Aldous–Broder weighted spanning-tree law are standard established results, and also covered by the electrical-network literature and Kúsz's preliminaries. No priority claim is made for these ingredients. The innovation is their combination with exact order-statistic expectations.
* For the small ratio model conclusion the conditional-count idea already exists in Kúsz's proof; we give a simple direct partition-function bound (13). The small ratio algorithm conclusion explicitly relies on her prior Theorem 1.4(b).

No result here settles the intermediate-disorder diameter conjecture, no precise critical-window limiting agreement function is claimed, and no all-root simultaneous statement at these same thresholds is made. These theorems concern mathematical probability, not computational timing of the simulation (the walk may take extremely long at high disorder). Priority and independent validation remain pending.


Priority screening December 25, 2026: indexed searches located Kúsz's exact source and prior MSS/Makowiec papers, but no matching theorem removing both logarithms. Independent direct WRS gates (12,447 works, 12,635 PDF versions) for exact 2410.18269, title/summary 'random spanning tree MST agreement threshold n squared' and 'Aldous Broder Prim agreement n cubed', full text 'Kusz model agreement logarithmic threshold' and 'Kusz algorithm agreement phase transition' returned zero matches. This is provisional, not an originality guarantee. Analytical proof only; independent human review and Lean formalization not claimed.
