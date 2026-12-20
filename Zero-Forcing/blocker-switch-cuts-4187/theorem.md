# Independent pair switches give all Boyer ranks from a degree-five cut

**Theorem.** Let \(G\) have even order \(n=2N>0\), and let \(V(G)=A\sqcup B\) with \(|A|\ge N\). Assume all vertices have degree at least five for the ordinary comparison. For the comparison with one arbitrary suppressed actor, assume this only at the eligible vertices. Suppose every eligible \(a\in A\) has at least three neighbors in \(B\). Then all ranks of the corresponding Boyer path comparison hold under **any** of the following conditions:

1. \(|B|\le .468n\);
2. \(|A|=|B|=N\), and at least \(.36n\) pairwise disjoint edges cross the cut with each \(B\)-endpoint having a neighbor in \(B\);
3. there are at least \(.37n\) such pairwise disjoint edges, with no requirement of a balanced cut.

There is no maximum-cut, regularity, local-lemma conflict-degree, or maximum-degree restriction on \(G[B]\). A matched edge here means an edge of this *partial crossing matching*, not a perfect matching of the graph.

## Construct the failed seeds through switch blockers

Use [the degree-five band](../uniform-degree-five-468-band-4155/theorem.md) for \(k\le .468n\), and note that the stronger endpoint-rooted failure benchmark \(\binom{n-k}{k}\) vanishes above \(k=N\). For the remaining ranks, if \(|B|\le .468n\) then \(B\) is already a nonempty fort in the relevant rule: every eligible exterior vertex sees at least three white neighbors. If \(B=\varnothing\), there would be no eligible vertices in \(A=V(G)\); this is excluded by the positive even order and the presence of at most one suppressed actor. Thus all its \(k\)-set avoiders give at least the required benchmark. It remains to treat \(|B|>.468n\).

Take \(m\) qualifying disjoint edges, let \(X\) be their \(B\)-endpoints, and write \(a(b)\) for the distinct mate in \(A\) of \(b\in X\). They determine \(m\) two-vertex blocks. Complete the set of blocks to exactly \(N\) by taking \(N-m\) unused vertices of \(A\), each as a singleton block. Other vertices of \(A\) need no block.

Construct a blocker graph \(J\) on \(X\). For each eligible vertex of \(A\), choose any three \(B\)-neighbors and add all blocker edges between its chosen neighbors that belong to \(X\). For each \(b\in X\), choose one witness \(w(b)\) adjacent to \(b\) in \(B\); add \(bw(b)\) as a blocker if \(w(b)\in X\). Repeated blocker edges coalesce. In particular, writing \(e=|E(J)|\), we have \(e\le 3|A|+m\), irrespective of the full \(B\)-side degrees.

For an independent set \(I\subseteq X\) of \(J\), start all of \(A\) blue and switch each pair \(a(b),b\) with \(b\in I\), making \(a(b)\) white and \(b\) blue. Any eligible blue in \(A\) sees at least two of its three designated neighbors still white, since at most one was switched. Any new blue vertex \(b\) in \(B\) sees its white mate and its distinct white witness \(w(b)\). Thus every eligible blue vertex has at least two white neighbors, even if the suppressed root lies anywhere in the cut. Every subset of these blue vertices also stalls, as deleting blue vertices only adds whites.

For a domain \(U\) of exactly \(k\) of the \(N\) blocks, each independent set of the induced blocker graph on the active blocks in \(U\) yields a distinct \(k\)-seed: switch just those pairs and use the blue vertex of every block in the domain. Different domains give different seeds. Writing \(F_k\) for the number of failed \(k\)-seeds, this gives
\[
 F_k\ \ge \sum_{|U|=k} i(J[X(U)]),
\]
where \(X(U)\subseteq X\) records the active blocks in \(U\), and \(i\) counts independent sets including the empty one. This lower bound is a count of distinct seeds, not a count of coverings of seeds by full transversals.

## An entropy bound on the shadow

Put \(f(x)=\log(x+2)/(x+1)=\int_0^1[1+(x+1)t]^{-1}\,dt\), a decreasing convex function for \(x\ge0\). [Sah, Sawhney, Stoner and Zhao, Theorem 1.4](https://arxiv.org/html/1805.04021#S1) prove that any graph \(H\) with \(a>0\) vertices and \(b\) edges has
\(\log i(H)\ge\sum_{v} f(d(v))\ge a f(2b/a)\); the second inequality is Jensen. At \(a=b=0\) set this lower bound to zero. Its perspective is convex (apply Jensen to the ratios with weights proportional to \(a\)), including at \((0,0)\).

Choose \(U\) uniformly from the \(k\)-subsets of the \(N\) blocks, and let \(q=k/N\). Then \(E|X(U)|=mq\) and \(E|E(J[X(U)])|=e q(k-1)/(N-1)\) when \(N>1\). Apply Jensen to the logarithm in the count above, and then the perspective. Since \((k-1)/(N-1)\le q\) and \(f\) is decreasing, we obtain
\[
 \log\frac{F_k}{\binom Nk}
 \ge mq\, f\!\left(\frac{2e}{m}\frac{k-1}{N-1}\right)
 \ge mq\,f\!\left(\frac{2e}{m}q\right).
\]
For \(N=1\) one may directly apply the deterministic zero-edge blocker bound when there is an active block. The hypotheses with no active block fall under case 1 or are impossible at order two. Equivalently, the displayed lower bound with the final argument still holds if the intermediate pair factor \((k-1)/(N-1)\) is interpreted as zero when \(N=1\).

For \(D\ge0\), the function \(q f(Dq)\) is increasing, since \(q/[1+(1+Dq)t]\) increases for every \(t\in[0,1]\). Therefore use \(q_0=.936=117/125\). In the balanced case \(m/n\ge .36=9/25\), \(2e/m\le3n/m+2\). In the unbalanced case \(m/n\ge.37\) and \(|A|<.532n\), hence \(2e/m\le3.192n/m+2\). In each bound both the outer multiplier and the value of the decreasing \(f\) are weakest at the assumed minimum \(m/n\). Denote the two resulting arguments by \(d\). For the balanced case \(d=1209/125\), and for the unbalanced case \(d=230022/23125\). In both,
\[
 d+2>58/5,\qquad (m/n)_0q_0/(d+1)>63/2000.
\]
The integer guard \(58^{63}25^{2000}>5^{63}27^{2000}\) now gives \(F_k/\binom Nk>(27/25)^n\).

## Compare with the path

For \(r=k/n>.468\) up to \(1/2\), the natural logarithm of \(\binom{n-k}{k}/\binom Nk\) is the left sum of
\(x\mapsto \log[(1-r-x)/(1/2-x)]\) on step \(1/n\) between \(0\) and \(r\). The integrand is increasing when \(r<1/2\); at \(r=1/2\) it is zero away from the endpoint. The sum is at most \(n\Phi(r)\), where
\[
 \Phi(r)=(1-r)\log(1-r)-(1-2r)\log(1-2r)-\tfrac12\log(\tfrac12)
       +(\tfrac12-r)\log(\tfrac12-r),
\]
using \(0\log 0=0\). Its derivative for \(r<1/2\) is \(\log[2(1-2r)/(1-r)]\), negative for \(r>1/3\). At \(r=117/250\) the exact guard
\[
 266^{266}16^{16}25^{500}<32^{32}250^{250}27^{500}
\]
shows \(\exp\Phi(r)<27/25\). Hence \(\binom{n-k}{k}< (27/25)^n\binom Nk < F_k\) throughout this band. Together with the previous low band this proves both comparisons.

## Connected 5-regular examples without a perfect matching

Let \(s\ge4\). Put \(s\) pairs \(b_{i,0},b_{i,1}\) in \(B\), each joined internally; put low vertices \(L_i\) in an \(s\)-cycle in \(A\) and high vertices \(H_i\) with no internal neighbors in \(A\). Indices are modulo \(s\). The crossing lists are
\[
 L_i:\ b_{i,0},b_{i,1},b_{i+1,0},\qquad
 H_i:\ b_{i,0},b_{i+1,0},b_{i,1},b_{i+1,1},b_{i+2,1}.
\]
The graph is connected and 5-regular, with qualifying crossing matching \(L_i b_{i,0},H_i b_{i,1}\). Delete the two cycle edges incident to \(L_0\), and join their two other endpoints (not previously adjacent). Attach at \(L_0\) two disjoint seven-vertex lobes by one bridge each. A lobe is a \(K_7\) on \(s_*,a,b,c,d,e,f\) with \(s_*a,s_*b,cd,ef\) deleted, and its bridge meets \(s_*\). In the first lobe use \(B\cap V=\{s_*,a,b\}\) and choose two crossing matches to \(a,b\), which are adjacent. In the second reverse this bipartition and choose three crossing matches, with all four \(B\)-vertices on a four-cycle. Each lobe's bridge restores degree five at \(s_*\), and the two bridges restore degree five at \(L_0\).

The cut is balanced, has at least three designated neighbors for every \(A\)-vertex, and the displayed matches give \(m=2s+5>(.36)(4s+14)\). The graph has no perfect matching: each odd lobe would need its unique bridge in one, but they share \(L_0\). Hence it cannot have a spanning even-cycle factor. The chosen \(B\)-side contains arbitrarily many isolated edges while arbitrarily many \(A\)-vertices have cross-degree three, so this cut is not an application of the previous all-four-neighbor or cycle-side tests. This does not rule out every other certificate for these graphs.

**Prior art and replay.** [Boyer et al.](https://arxiv.org/abs/1801.08910) pose the original conjecture; [Sah et al.](https://doi.org/10.1016/j.jctb.2019.01.007) supply the general independence-count inequality. The earlier [cut thinning](../maximum-cut-path-side-4159/theorem.md), [cycle-side](../cycle-side-cut-forts-4157/theorem.md), [four-neighbor matching-side](../uniform-degree-five-468-band-4155/cut-fort.md), and [lopsided matching](../lopsided-matching-4179/theorem.md) results do not provide the blocker-graph shadow bound. The no-perfect-matching method here does not depend on opposite-conflict degrees. Run \(\mathtt{node\ check.cjs}\) for both exact power guards, the lower-bound rational constants, and finite replays of the example and switching construction. These checks are not proof dependencies.


**Automatic matching in balanced 5-regular cuts.** Suppose \(G\) is 5-regular and \(A,B\) is a balanced cut in which every vertex has at least three cross-neighbors (in particular a balanced maximum cut). Let \(z\) count isolated vertices of the induced graph \(G[B]\). If \(z\le27N/325\), the theorem applies. Indeed let \(X\) be the nonisolated \(B\)-vertices and take \(U\subseteq X\) with \(u=|U|\), \(v=|N_{\rm cross}(U)|\). Counting the edges from \(U\) gives \(v\ge3u/5\). Also every \(A\)-vertex outside \(N_{\rm cross}(U)\) has at least three neighbors in \(B\setminus U\), where each nonisolated \(B\)-vertex has cross-degree at most four and each isolated one at most five. Therefore \(3(N-v)\le4(N-u)+z\), and
\[
 u-v\le\min(2u/5,(N+z-u)/3)\le 2(N+z)/11.
\]
The defect form of Hall's theorem gives a matching from \(X\) of size at least \((9N-13z)/11\ge(18/25)N=.36n\). Thus this version needs only the cut and its isolate count, not a matching certificate or a bound on repeated triangle pairs.

**Independent cold audit.** A second reviewer reconstructed the padding for unequal cuts, blocker counting, shadow Jensen inequality, exact rational bounds, rooted comparison and no-perfect-matching construction; the audit passed. The Hall corollary was separately checked by the root reviewer against the actual edge counts and the stated constant. This is internal mathematical verification, not peer review.
