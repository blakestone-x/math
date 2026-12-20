# Near-regular addendum: sparse degree excess

**Theorem.** Let \(G\) be a finite simple graph on \(n=2N>0\) vertices, with \(d_G(v)\ge5\) for all vertices. If
\[
 E:=\sum_{v\in V(G)}(d_G(v)-5)\le N/100,
\]
Boyer's path-extremal comparison holds for every seed size, both ordinarily and when any one vertex is suppressed as a forcing actor. In the suppressed rule the benchmark is the path \(P_n\) with one endpoint suppressed. Thus this result extends the full 5-regular theorem to even-order graphs whose average degree is at most \(5+1/200\); no maximum-degree bound is assumed. It is not an unrestricted minimum-degree-five result.

Choose a maximum cut \((A,B)\), with \(|B|=bN\le N\). Every vertex has at least three neighbors across. By the degree-five low-band theorem (batch 4155), it suffices to handle \(.468 n<k\le N\); for \(k>N\) every path seed succeeds even in the suppressed endpoint rule. The failed set benchmark for the latter rule is \(\binom{n-k}{k}\), as a failing seed avoids the nonsuppressed endpoint and contains no consecutive pair. An ordinary fort of size at most \(.468n\) is sufficient because every disjoint seed fails in both rules. In particular, if \(b\le .936\), use the fort \(B\).

For the remaining case let \(y\) be the number of degree-five vertices of \(B\) with exactly three neighbors across the cut. Their induced subgraph has maximum degree two, so an independent set has at least \(y/3\) vertices (greedy deletion of closed neighborhoods). The sharp maximum-cut thinning lemma of batch 4159 requires only that these candidates have total degree five and internal \(B\)-degree two, with all exterior actors of degree at least five. It gives an ordinary fort of size at most \(bN-(132/343)y/3\). Unless that already finishes, we may assume \(y<(b-.936)(343/44)N\).

Write \(E_A,E_B\) for the sums of degree excesses on the two sides. For arbitrary \(U\subseteq B\) let \(u=|U|\), \(v=|N_A(U)|\), and \(d=u-v\). Every vertex of \(U\) has cross-degree at least four except the counted degree-five candidates and at most \(E_B\) higher-degree vertices; each such exception still has at least three. All its cross edges end in \(N_A(U)\), whose total degree is at most \(5v+E_A\). Therefore \(5d\le u+y+E\). Every vertex of \(A\setminus N_A(U)\) has at least three crossing edges, all into \(B\setminus U\), whose total degree is at most \(5(bN-u)+E_B\). It follows that \(2u+3d\le(8b-6)N+E_B\). Combining, \(13d\le(8b-6)N+2y+3E\). By Hall's deficiency form the maximum crossing matching, of size \(m\), satisfies
\[
 \frac m N\ge\frac{5b+6-2y/N-3E/N}{13}\ge M(x):=\frac{767}{1000}+\frac45 x,\qquad x=1-b.
\]
For the last inequality the lower affine function has intercept \((11-2(8/125)(343/44)-3/100)/13>767/1000\) and slope \((2(343/44)-5)/13=233/286>4/5\).

Use the restored-mate switch construction of the full 5-regular theorem, with \(m\) matched pairs and \(N-m\) unused \(A\)-vertex singleton blocks. For each vertex of \(A\), designate three cross-neighbors, using unmatched \(B\) vertices first. If it has \(t\) unmatched neighbors, its savings against three triangle blocker edges are at least \((3/5)\min(t,5)\), since its contribution is at most \(\binom{\max(3-t,0)}2\), with the value zero at arguments zero and one. The aggregate shortfall for using \(\min(t,5)\) rather than \(t\) is at most \((3/5)E_A\). Every unmatched vertex of \(B\) has at least three incidences. Thus triangle blockers number at most \(3|A|-(9/5)(|B|-m)+(3/5)E_A\).

Let \(i\) denote the number of matched \(B\)-vertices isolated in \(G[B]\). Each matched nonisolated vertex supplies at most one white-witness blocker. The isolated-to-nonisolated blockers, joining isolated \(b\) to nonisolated \(b'\) if \(b\) is adjacent to the \(A\)-mate of \(b'\), number at most both \(4i+E_B\) and \(4(m-i)+E_A\): exclude the matched edge, and use total degree sums on the respective vertices or mates. Thus these plus witness blockers number at most \(m-i+4\min(i,m-i)+E\le(5/2)m+E\). The total \(e\) satisfies
\[
 \frac eN\le \frac65+\frac{24}5 x+\frac{43}{10}\frac mN+\frac85\frac EN
 \le\frac{152}{125}+\frac{24}5 x+\frac{43}{10}\frac mN.
\]
The proof of stalledness for a larger blue set uses no upper degree bound: restore the \(A\)-mates of switched isolated \(B\)-vertices, withholding only the \(A\)-mates of switched nonisolated \(B\)-vertices. Then every blue \(A\)-vertex sees at least two designated white cross-neighbors; every switched nonisolated \(B\)-vertex sees its white mate and the distinct designated white witness in \(B\); and every switched isolated \(B\)-vertex has no white neighbors by the isolated-to-nonisolated blockers. The white set is nonempty since every \(A\)-vertex's designated triple includes whites. It is an ordinary fort, and the smaller selected-block seeds, though not necessarily stalled themselves, avoid it. This proves the same injection of independent switches into distinct failed seeds as in the 5-regular theorem, for either rule.

For completeness keep \(f(a)=\log(a+2)/(a+1)=\int_0^1[1+(a+1)t]^{-1}dt\). The degree-product independent-set bound of Sah–Sawhney–Stoner–Zhao, Theorem 1.4, and Jensen applied to uniformly chosen \(k\) blocks yield
\[
 \frac1n\log\frac{F_k}{\binom Nk}\ge\frac{mq}{n}f(2eq/m),\quad q=k/N.
\]
Indeed the active-block and blocker-edge means are \(mq\) and \(eq(k-1)/(N-1)\), respectively, and the perspective of \(f\) is convex. Here \(N\ge3\) since the graph has minimum degree five. Using monotonicity in \(q\) of \(q f(Dq)\) for fixed \(D\ge0\), and then decreasingness of \(f\), this is at least \((117/250)M(x)f(D(x))\), where
\[
 D(x)=\frac{234}{125}\left(\frac{43}{10}+\frac{152/125+(24/5)x}{M(x)}\right).
\]
The expression \(M(x)f(D(x))\) is increasing for \(x\ge0\): \(D\) is increasing, \(M D'\le(234/125)(24/5)<9\), and \((4/5)(D+1)>9\) since \(D(0)=406269/36875>11\). For each integrand the derivative has sign of \(M'[1+(D+1)t]-MD't\), which is positive. At \(x=0\) the exact guards are \(D(0)+2>2603/200\), and \((117/250)(767/1000)/(D(0)+1)>1493/50000\). The exact integer inequality
\[
 2603^{1493}50000^{50000}>200^{1493}53981^{50000}
\]
therefore gives \(\frac1n\log(F_k/\binom Nk)>\log(53981/50000)\).

For the path ratio \(\binom{n-k}{k}/\binom Nk\), the usual left-Riemann integral bound from batch 4187 is \(\exp(n\Phi(k/n))\), with \(\Phi\) decreasing on \([.468,1/2]\). The independent guard
\[
 266^{266}16^{16}50000^{500}<32^{32}250^{250}53981^{500}
\]
gives \(\exp\Phi(.468)<53981/50000\). This completes the comparison with the endpoint-suppressed path and therefore also the ordinary comparison under the stated rule scopes.

The argument uses inequalities that retain the slack from the 5-regular proof; it does not bound a general degree-five graph or odd order. No finite graph census or external review is claimed.


The new scope is strict: start with any 5-regular graph on an even number of at least 400 vertices, and add one edge across a nonedge. Exactly two vertices then have degree six, and the excess is 2, within the bound. The 5-regular proof alone does not apply to this new graph.

**Independent internal audit and replay.** A referee other than the proposer reconstructed the mixed-degree thinning, excess accounting, matching, cut blockers and entropy comparison. Run `node near-regular-check.cjs` to replay the exact arithmetic guards. No external peer review.
