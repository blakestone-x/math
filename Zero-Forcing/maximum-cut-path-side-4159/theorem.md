# Max-cut thinning with arbitrarily long path components

Let \(G\) be a finite simple graph of minimum degree at least five, or consider the game with a suppressed root and that degree condition only on eligible vertices. Let \(A\sqcup B\) be a maximum cut, \(|B|\le |A|\), and \(C\subseteq B\) an independent set of vertices each of total degree five and internal \(B\)-degree two. Then there is an ordinary or rooted fort, respectively, of size at most
\[
 |B|-\frac5{16}|C|.
\]
If this size bound is at most \(.468n\), the corresponding comparison of Boyer holds at every rank. In particular the condition holds when all \(B\) vertices have degree five and the components of \(G[B]\) are paths and cycles on at least three vertices; the fort bound there is \(59n/128=.4609375n\). For a rooted graph the same corollary allows an exceptional lower degree at a root in \(B\) when \(n\ge45\), as long as the other \(B\) vertices have degree five and the component hypothesis still holds. There is no upper degree restriction in \(A\), no triangle or incidence assumption, and no upper bound on lengths of \(B\)-components. This does not cover every maximum cut or resolve degree five.

An ordinary fort is a nonempty white set \(W\) such that every exterior vertex has zero or at least two neighbors in \(W\); for suppression require this only of eligible exterior vertices. Seeds avoiding \(W\) cannot force its first white vertex. In particular if \(|W|\le k\), its avoiders already reach the stronger endpoint-rooted failed-seed count \(\binom{n-k}k\), for either comparison.

For any eligible \(x\in A\), let \(c=|N(x)\cap B|\), \(a=|N(x)\cap C|\). A single-vertex switch gives \(c\ge\lceil\deg(x)/2\rceil\ge3\). More generally
\[
 a\le 2c-\deg(x)\le 2c-5.
\]
Indeed, flipping the set consisting of \(x\) and all its \(a\) neighbors in \(C\) has cut-loss \(2c-\deg(x)+a-2a\). Each selected \(C\) vertex has single-vertex cut-loss margin \(3-2=1\). There are no edges among the selected \(C\) vertices, and the \(a\) incident cut edges of \(x\) count twice in the summed margins despite not changing under the simultaneous flip. Maximality gives the claimed inequality. It gives \(a\le1\) when \(c=3\) and \(a\le3\) when \(c=4\).

Start with \(W=B\) and independently omit every vertex of \(C\) with probability \(1/2\). Any omitted vertex of \(C\) still sees both its internal \(B\) neighbors in \(W\), because \(C\) is independent. Immediately after the omissions, add to \(W\) every eligible \(x\in A\) seeing at most one initially white cross-neighbor, **including zero**. Every eligible vertex left outside \(W\) has at least two white neighbors; the suppressed root can be left blue if it lies in \(A\). The white set is nonempty: \(B\) is nonempty on nontrivial orders, and if \(C\ne\varnothing\) each of its vertices has two \(B\) neighbors outside \(C\) retained in \(W\).

For \(c=3\) the repair probability is zero because \(a\le1\). For \(c\ge4\), to see at most one initially white cross-neighbor, at least \(c-1\) candidates must be omitted. Thus the probability is zero if \(a<c-1\), and if \(a=c-1\) it is \(2^{-(c-1)}\le a/16\). If \(a=c\) the probability is \((c+1)2^{-c}\); in this case \(c\ge5\) by the maximum-cut bound, so \((c+1)2^{-c}\le c/16=a/16\). Therefore the expected number of repairs is at most \(\sum_{x\in A}|N(x)\cap C|/16=3|C|/16\), which subtracted from the \(|C|/2\) expected omissions gives the claimed fort bound.

For the component corollary, take independent sets of interior vertices in each path and independent sets on cycles. A path of order \(l\ge3\) supplies \(\lfloor(l-1)/2\rfloor\ge l/4\) independent interior vertices, and a cycle supplies \(\lfloor l/2\rfloor\ge l/4\). Their union has size at least \(|B|/4\). If the suppressed root in \(B\) has lower degree, remove it from that union if needed, costing at most one candidate; the fort bound becomes \(59n/128+5/16\le .468n\) for \(n\ge45\). The degree-five case ordinarily has no such exception.

Use the universal degree-five band 4155 through \(.468n\). Above it the fort-avoidance count applies. Orders with no eligible vertices are immediate. Prior work checked: Boyer et al., arXiv:1801.08910; Curtis et al., arXiv:2208.12899; German, arXiv:2605.10836v2; repo 4155. This is a sufficient structural condition; no external review or historical-priority claim.


## Sharper constant

One can strengthen \(5/16\) to \(132/343\). Use omission probability \(u=4/7\) instead. For \(c=3\) the repair probability is still zero. If \(a=c-1\ge3\), its ratio to \(a\) is \(u^a/a\le u^3/3\). If \(a=c\ge5\), this ratio is \(u^{c-1}(1-u+u/c)\le u^4(1-u+u/5)\le u^3/3\); the last inequality follows from \(u-(4/5)u^2\le 5/16<1/3\). Thus the expected repair count is at most \(u^3|C|\), yielding \(|B|-(u-u^3)|C|\). In particular, for a path-or-cycle side with degrees as above, the fort size is at most \(155n/343\), or \(155n/343+132/343\) with one lower-degree suppressed root on that side. The latter is at most \(.468n\) for \(n\ge24\).

The cut switch, necessity of repairing zero as well as one initial white neighbor, and improved probability budget were independently reconstructed internally.
