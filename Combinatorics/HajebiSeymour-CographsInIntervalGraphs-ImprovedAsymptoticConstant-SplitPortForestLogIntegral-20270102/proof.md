# Maximum induced cographs in interval graphs: a split-port forest and a smaller asymptotic constant

## Abstract

For an interval graph on \(n\) vertices let its largest induced cograph have order \(\operatorname{cg}(G)\), and let \(C(n)\) be the minimum of this quantity over all interval graphs of order \(n\). We prove
\[
1\le\liminf_{n\to\infty}\frac{C(n)\log_2n}{n}
\le\limsup_{n\to\infty}\frac{C(n)\log_2n}{n}
\le \frac{\theta+\log(1+1/\theta)}{\log 2}<2.281,\qquad
\theta=\frac{\sqrt5-1}{2}.
\]
Here and below \(\log\) is natural. The first inequality is the classical chordal clique-separator bound. Hajebi (2026) already answered Seymour's question on the order of magnitude, constructing interval graphs with \(\operatorname{cg}(G)<64n/\log_2 n\). Our result concerns the asymptotic coefficient, not that order-of-magnitude question. The principal refinement is to split the endpoint-gap graph of Hajebi into a forest of separate incoming and outgoing ports. A logarithmic length mesh and a continuous rectangle integral then give the displayed improved coefficient. No exact limiting coefficient or convergence is claimed.

## 1. Prior results and scope

[H] S. Hajebi, *Cographs in chordal graphs*, arXiv:2610.30299v1 (21 October 2026), https://arxiv.org/html/2610.30299v1. Its introduction explicitly attributes the order-of-magnitude question to Paul Seymour (December 2022). Its main theorem gives the constant 64, and the proof uses a dyadic length grid, laminar maximal-clique incidence sets, an outerplanar unsplit endpoint-gap graph, and separate short and long interval estimates. We credit those ingredients; our new arguments are the port split, forest conclusion, private clique witnesses to control the increased mesh, and optimized continuous estimates. The clique-separator lower bound from [H, introduction, footnote 1] is also classical; see J. R. Gilbert, D. J. Rose and A. Edenbrandt, *A separator theorem for chordal graphs*, SIAM J. Algebraic Discrete Methods 5 (1984), 306–313.

[F] *Maximum semiorders in interval orders: a logarithmic length entropy bound*, immutable repository commit 0db2db43e32fc1bd1b4503733e0bfc180e03b50a, companion *Induced star-free subgraphs of interval graphs*, same commit. We use their geometric logarithmic mesh and variation quadrature, not their claw-free span argument: cographs can contain arbitrarily large induced stars.

## 2. The host family

Fix \(h>0\). For integer \(N\to\infty\), set
\[
\lambda_N=\frac{\lceil(\log_2N)^3\rceil}{N},\quad
\Lambda_N=\frac1{\lceil\log_2N\rceil},\quad
\ell_i=\lambda_Ne^{hi}\quad(0\le i<q_N),
\]
where \(q_N=1+\lfloor h^{-1}\log(\Lambda_N/\lambda_N)\rfloor\) for sufficiently large \(N\). Form the graph of closed intervals
\[
[j/N,j/N+\ell_i]\subseteq[0,1],\qquad
0\le j\le\lfloor N(1-\ell_i)\rfloor.
\]
All vertices correspond to distinct intervals. Write \(n_N\) for their number. Uniformly over the mesh, \(\ell_i\le\Lambda_N=o(1)\), so
\[
q_N\sim h^{-1}\log N,\quad
n_N\sim N\log N/h,\quad
\frac{n_N}{\log_2 n_N}\sim \frac{N\log 2}{h}.
\tag{1}
\]
For a selected induced cograph \(\mathcal J\) of intervals, we shall bound its cardinality uniformly. It is enough to consider nonempty selections.

## 3. From laminar clique sets to a port forest

Let \(\mathcal C_1,\dots,\mathcal C_t\) be the maximal cliques of the selected interval graph, ordered by a common-intersection representative \(p_i\). Such points exist by interval Helly. A representative belongs exactly to the intervals of its clique, by maximality, so distinct cliques have distinct points. Set \(0\le p_1<\cdots<p_t\le1\). Each selected interval contains a nonempty consecutive block of marks \(p_i,\dots,p_{j-1}\), \(1\le i<j\le t+1\), which uniquely specifies its maximal-clique incidence.

The incidence sets are laminar by [H, proof, claim (1)]; here is the elementary argument. Nonadjacent intervals have disjoint clique sets. If adjacent intervals have incomparable clique sets, choose a clique containing the first but not the second and another containing the second but not the first. Maximality provides a neighbor of each not adjacent to the other. These four distinct vertices induce a four-vertex path if the witness vertices are nonadjacent, and a four-cycle if they are adjacent. Both are forbidden: the former by the cograph hypothesis and the latter by the interval graph hypothesis.

**Private marks.** For each \(p_i\), choose a smallest incidence set containing it. If this set contained another mark \(p_j\), all incidence sets containing \(p_i\) would contain \(p_j\) by laminarity and minimality. Then the maximal clique \(\mathcal C_i\) would be contained in \(\mathcal C_j\), a contradiction. Thus there is a selected interval containing only \(p_i\). These \(t\) witness intervals are pairwise nonadjacent (an edge is in some maximal clique), hence disjoint. Since every host interval has length at least \(\lambda_N\), we have
\[
t\lambda_N\le1.
\tag{2}
\]

Set \(p_0=0,p_{t+1}=1\). The gap \([p_{i-1},p_i]\) contains every left endpoint of an interval whose first mark is \(p_i\), and every right endpoint of an interval whose last mark is \(p_{i-1}\). Empty endpoint classes are allowed at the boundaries and where a mark coincides with 0 or 1. In each gap, every interval ending there in the latter sense is disjoint from every interval starting there in the former sense: their mark blocks are disjoint, hence no common clique, hence no edge. Consequently all such right endpoints are strictly less than all such left endpoints when both classes are nonempty. Choose a split point \(c_i\in[p_{i-1},p_i]\) between those endpoint classes; when one class is empty, use the appropriate gap boundary. The left subinterval \(E_i=[p_{i-1},c_i]\) is the ending port and the right subinterval \(S_i=[c_i,p_i]\) the starting port. They have widths summing to \(p_i-p_{i-1}\). Across all gaps the total width is exactly 1. Zero-width ports are permitted; the count estimates below include their possible endpoints.

The simple port graph has vertices in formal order
\[
E_1,S_1,E_2,S_2,\ldots,E_{t+1},S_{t+1}
\]
and one edge \(S_iE_j\) precisely when at least one selected interval has marks \(i,\ldots,j-1\). Thus each edge goes from a start port to a strictly later end port. Two edges with interlaced distinct endpoints in the formal order would have gap indices \(i<k<j<l\): equality \(k=j\) is excluded by \(E_j<S_j\). Their mark blocks then overlap but are incomparable, which laminarity forbids. The graph is therefore noncrossing in this linear order.

**Forest lemma.** A simple noncrossing graph on ordered vertices, each labelled start or end and every edge going from an earlier start to a later end, has no cycle. Indeed take the leftmost vertex \(a\) of a simple cycle. It must be a start, and its two cycle neighbors \(b<c\) are ends. The portion of the cycle from \(b\) to \(c\) avoiding \(a\) first goes from \(b\) to a start \(d<b\); minimality of \(a\) gives \(a<d<b\). To reach \(c>b\), this path must have an edge from a vertex in \((a,b)\) to a vertex to the right of \(b\) (it cannot visit \(a\) or revisit \(b\), and no cycle vertex is before \(a\)). That edge crosses \(ab\), impossible. This also covers arcs sharing a vertex because the crossing used has four strictly ordered distinct endpoints.

Orient every tree of the port forest toward an arbitrary root. If port \(u\) has width \(w_u\), its outdegree is at most one, and so
\[
\sum_{uv\text{ a port edge}}\min(w_u,w_v)\le\sum_u w_u=1.
\tag{3}
\]
There are at most \(2(t+1)\) ports and at most \(2(t+1)-1\) edges.

## 4. Counting short intervals

Fix a positive threshold parameter \(\eta\). For each selected interval with endpoint ports of widths \(a,b\), call it short if its length \(\ell_i\le\eta\max(a,b)\); otherwise call it long. Charge every short interval to its wider port (ties broken arbitrarily).

For a fixed starting port \(S_j\) of width \(w\), every corresponding selected interval of length \(\ell\) has left endpoint in \([p_j-\ell,p_j]\), because its first mark is \(p_j\). Thus there are at most \(N\ell+1\) such intervals of a given host length. Similarly, for ending port \(E_j\), the right endpoint lies in \([p_{j-1},p_{j-1}+\ell]\); for fixed length the right endpoints form a translate of the start grid, again giving at most \(N\ell+1\). This bound is for all intervals charged to the port, not separately for each opposite port.

The sum of the geometric mesh lengths \(\ell_i\le \eta w\) is at most \(\eta w/(1-e^{-h})\). Therefore
\[
|\mathcal J_{\rm short}|
\le \frac{N\eta}{1-e^{-h}}+2(t+1)q_N.
\tag{4}
\]
By (2), the additive term is \(O_h(N/(\log N)^2)=o_h(N)\), uniformly over all selections.

## 5. Long intervals and the rectangle integral

For a port edge, its starting segment \(A\) and ending segment \(B\) have widths \(a,b\) and are in increasing order, possibly with touching endpoints. Put \(M=\max(a,b)\), \(m=\min(a,b)\). The function
\[
L(\ell)=\operatorname{length}\{x\in A:x+\ell\in B\}
\]
is a trapezoid (possibly triangular or identically zero), nonnegative, height at most \(m\), increasing then decreasing, and total variation at most \(2m\). At fixed length \(\ell_i\), there are at most \(NL(\ell_i)+1\) grid starts with endpoints in these segments; this remains true when the overlap has length zero. Let \(f(v)=L(e^v){\bf1}_{e^v>\eta M}\). Its total variation is at most \(3m\) (the cutoff creates at most one additional jump of size at most \(m\)). If \(M=0\), \(f\) vanishes and the following integral bound also holds.

For any nonnegative integrable function \(f\) of finite total variation, sampling on a complete step-\(h\) grid satisfies
\[
h\sum_{j\in\mathbb Z}f(v_0+jh)\le\int_{\mathbb R}f(v)\,dv+h\operatorname{Var}(f).
\]
Indeed on each mesh cell the sample differs from the cell average by at most the variation on that cell; summing proves the inequality (and applies with the strict-cut convention at the jump). We may bound the finite nonnegative mesh sum by the full mesh sum. Here
\[
\begin{aligned}
\int f(v)\,dv
&=\int_{\ell>\eta M} \frac{L(\ell)}{\ell}\,d\ell\\
&=\int_A\int_B\frac{{\bf1}_{y-x>\eta M}}{y-x}\,dy\,dx\\
&\le m\log(1+1/\eta).
\end{aligned}
\tag{5}
\]
For the last inequality integrate first in the coordinate belonging to the wider port, holding fixed the coordinate in the narrower port. The admissible positive difference \(y-x\) then varies over an interval of length at most \(M\) and has lower bound \(\eta M\). The decreasing reciprocal integrand is maximized by starting this interval at \(\eta M\), giving \(\log((\eta+1)/\eta)\). The other integration has length \(m\). If either port has width zero both sides of the integral vanish.

The count over a port edge, with the cutoff defining long intervals, is consequently at most
\[
Nm\left(\frac{\log(1+1/\eta)}h+3\right)+q_N.
\]
Sum over edges and use (3) and (2):
\[
|\mathcal J_{\rm long}|
\le N\left(\frac{\log(1+1/\eta)}h+3\right)+o_h(N).
\tag{6}
\]
Each selected interval has a unique endpoint-port pair; hence every long interval is counted exactly once in this summation of upper estimates.

## 6. The coefficient and arbitrary orders

Combine (4) and (6), then apply (1):
\[
\limsup_{N\to\infty}
\frac{\operatorname{cg}(G_N)\log_2 n_N}{n_N}
\le\frac{\eta h/(1-e^{-h})+\log(1+1/\eta)+3h}{\log2}.
\tag{7}
\]
For every sufficiently large target integer \(n\), choose the least sufficiently large \(N\) with \(n_N\ge n\). Such \(N\) exists and tends to infinity with \(n\). By its minimality \(n_{N-1}<n\); (1) gives \(n_N/n_{N-1}\to1\), so \(n_N/n\to1\). Any induced subgraph of \(G_N\) on \(n\) vertices is still an interval graph and its maximum induced-cograph order is at most that of \(G_N\). Thus (7) holds with \(C(n)\), not merely on a subsequence.

The left side does not depend on \(h\), so let \(h\downarrow0\) at fixed \(\eta>0\):
\[
\limsup_{n\to\infty}\frac{C(n)\log_2 n}{n}
\le \frac{\eta+\log(1+1/\eta)}{\log2}.
\]
The numerator has derivative \(1-1/(\eta(\eta+1))\), is decreasing until \(\eta=\theta=(\sqrt5-1)/2\) and increasing thereafter. Its minimum is the claimed coefficient (approximately \(2.2801\)).

For completeness the classical lower bound follows by recursively removing a balanced clique separator of the chordal graph. At each recursion depth the removed cliques are disjoint with no edges between them, hence their union induces a cograph; there are at most \(\lfloor\log_2 n\rfloor+1\) depths. The largest depth contains at least \(n/(\lfloor\log_2 n\rfloor+1)\) vertices, proving the lower endpoint. The same improved upper coefficient therefore also applies to the corresponding minimum over all chordal graphs, since every interval graph is chordal. These inequalities do not prove an exact limiting coefficient.

## 7. Verification and exact novelty boundary

The actual version [H] was reopened directly, in full, on 2 January 2027 (including claims (1)–(7) in §2 and its final estimate). Its order-of-magnitude answer and outerplanar gap mechanism are established prior work, not claimed here. A broad external sweep of the current corpus at 07:51 UTC searched all cograph, interval graph, interval order, and semiorder titles among 14,045 WRS and 5,362 AIRR records (48 and 5 raw matches, respectively). The matches concern unrelated representation, spectral, dominance, or poset bounds. Current exact and reversed-title searches for the maximum induced cograph extremal coefficient identified [H] and no sharper earlier coefficient. The Director's own canonical repository tree at commit 0db2db43e32fc1bd1b4503733e0bfc180e03b50a was checked with the Hajebi, Seymour, cograph and interval aliases; no matching earlier theorem was located. This is scoped screening, not an exhaustive priority or refereeing claim.

The Director and independent prior reviewer cold reconstructed §§2–6 on the frozen mathematical core (12,792 bytes), including the strict split for disjoint maximal-clique incidences, singleton-mark packing, forest cycle argument using four distinct endpoints, short count charged once per larger port, positive reciprocal integral and variation estimate, uniform rounding and all-order transfer. Both found no gap. All statements distinguish the already settled Seymour scale from the present coefficient improvement.
The independent discovery reviewer also cold reconstructed the same frozen 12,792-byte core, including all endpoint and forest cases, the long-rectangle integral and variation estimate, and the limiting normalization, with no gap. Final proof frozen after all three independent receipts.
