# Unrooted maximum rank for every positive linear preferential attachment tree

**Candidate, same PA/SKHK research group; independent audit required.** No additional named-problem count or claim of first priority. Depends on growing path moments and root leaf child result in exact PA companion paper.md (16675 B).

The model is the rooted increasing tree in which vertex attachment probabilities are proportional to \(a+b d_v\) with fixed \(a,b>0\), outdegree \(d_v\). Normalize weights \(q+\delta d_v\), \(0<\delta=b/(a+b)<1\), \(q=1-\delta\). Ignore the root orientation when defining \(R_n=\max_v\operatorname{dist}(v,\{\text{degree-one vertices}\})\). Then
\[
\boxed{R_n/(\log n/\log\log n)\longrightarrow 1/2\quad\text{in probability}.}
\]
This extends the separate *uniform* recursive tree maximum-rank candidate answering Stepanyants–Krapivsky–Hartle–Krioukov (SKHK) Conjecture 2 Eq.8, arXiv:2608.04303v2 printed p.5, to all strictly positive linear slopes. The PA companion concerns descendant protection, whose maximum coefficient is instead 1. The present undirected-rank extension is not a literal part of SKHK's uniform-tree conjecture. Holmgren–Janson Example 6.4, arXiv1601.03691, prior model and fringe framework; Gołębiewski–Klimczak ANALCO2019 prior root protection, separate; no exact PA undirected maximum found in indexed terms, no exhaustive priority assurance.

## Proof

Let \(T_j(x)=U_j(x)/\delta\) be the weighted EGF for trees whose root has descendant protection at least j, with \(T_0=(1-(1-x)^\delta)/\delta\). As established in the PA companion, all coefficients nonnegative, \(U_j(1)\le U_1(1)=q<1\) for j≥1, and uniformly on [0,1]
\[
T_k(x)\le C q^k x^{k+1}/(k+1)! .
\]
The offspring generating function from the model is \(\phi(t)=(1-\delta t)^{-q/\delta}\), and its derivative is
\[
\phi'(t)=q(1-\delta t)^{-1/\delta}.
\]
In particular \(\phi'(T_j(x))\le D=q(1-q)^{-1/\delta}\) uniformly for j≥1 and x∈[0,1]. But \(\phi'(T_0(x))=q/(1-x)\).

Fix k≥3. For a prospective center with rank≥k, its own descendant tree has root protection at least k (every descendant leaf is an undirected leaf except the global singleton, irrelevant here). Trace ancestors toward the global root. At ancestor distance j from the center, every off-spine child root must have descendant protection ≥k−j−1 whenever j≤k−1, else it provides an undirected leaf at distance <k from the center. At the kth ancestor there is no restriction on off-spine children. We impose only these necessary conditions, not any conditions on degree of the topmost vertex after truncation; thus we count a superset, safe for upper bounds.

Let \(G_j(x)\) be the weighted EGF for a tree with one marked descending spine of length j from the topmost ancestor to the designated center, requiring the above descendant constraints at all included ancestors, and \(G_0=T_k\). Root removal reserves one distinguished child for \(G_{j-1}\), and the other children receive the stated protection restriction. Differentiation of \(\phi\) counts one marked child among the otherwise unordered children (factor d for choosing the child). Therefore
\[
G_j'=\phi'(T_{k-j-1})G_{j-1}\quad(1\le j\le k-1),\qquad
G_k'=\phi'(T_0)G_{k-1},\quad G_j(0)=0.
\]
In particular **both final steps** \(j=k-1,k\) have multiplier \(q/(1-x)\). For \(j\le k-2\), repeated integration of the bounded multiplier gives
\[
G_j(x)\le \frac{C D^j q^k x^{k+j+1}}{(k+j+1)!}.
\]
Put \(E_k=C D^{k-2}q^k/(2k-1)!\). Then \(G_{k-2}(1)\le E_k\). With \(H(x)=-\log(1-x)\), the last two integrations give
\[
G_{k-1}(x)\le qE_k H(x),\qquad G_k(x)\le q^2 E_k H(x)^2/2 .
\]

For any actual center at depth ≥k, there is a unique kth ancestor; its fringe tree is counted by a mark in \(G_k\). The expected number of such marks in **nonroot** fringe trees is, by the exact fringe-size law from the parent PA companion, at most
\[
(n-\delta)q\int_0^1G_k(x)(1-x)^{q-1}dx\le C_\delta n E_k.
\]
Indeed the same beta integral as for \(T_k\) holds for any nonnegative weighted EGF of marked trees; the log-squared term is integrable against \((1-x)^{q-1}\) because q>0. The possibility that the kth ancestor is the global root is handled separately below.

The whole-tree weighted EGF denominator has coefficients \([x^n]T_0=\Gamma(n-\delta)/(\Gamma(q)n!)\asymp n^{-1-\delta}\). By positivity and the exact first unrestricted derivative \(G_{k-1}'=q G_{k-2}/(1-x)\), every coefficient of \(G_{k-1}'\) is ≤q E_k. Thus \([x^n]G_{k-1}\le q E_k/n\). The next derivative \(G_k'=qG_{k-1}/(1-x)\) has coefficients ≤q² E_k\sum_{j=1}^n j^{-1}\), so \([x^n]G_k\le C E_k(1+\log n)/n\). Dividing by the whole-tree denominator bounds the expected number of marks at depths k−1 and k from the actual root by \(C_\delta n^\delta E_k(1+\log n)\).

It remains to exclude shallower depths. Section5 of the parent PA companion proves that the global root has at least one child that is a terminal leaf with probability tending to one (positive slope is essential to that proof). On this event every vertex of depth j≤k−2 is at distance at most j+1<k from that leaf, so cannot have unrooted rank≥k. Combining all cases gives
\[
{\mathbb P}(R_n\ge k)\le o(1)+C_\delta[n+n^\delta(1+\log n)]E_k.
\]
Here the o(1) is the probability of no leaf child, independent of k. For \(k=\lceil(1/2+\varepsilon)\log n/\log\log n\rceil\), using Stirling in \(E_k\) yields a term tending to zero.

For the lower bound, a fringe path of \(2k+1\) vertices has midpoint at distance k from its terminal leaf. The path's only attachment to the rest of the tree is at the fringe root; all external leaves are at distance at least k from the midpoint. Internal path vertices have degree two except its endpoints. Thus the midpoint has rank≥k, also if the whole tree happens to be that path. By the parent PA companion's exact first and second factorial moment estimates for growing equal-size fringe paths, such paths exist whp when \((n-\delta)\mu_{2k+1}\to\infty\), which holds for \(k=\lfloor(1/2-\varepsilon)\log n/\log\log n\rfloor\). This proves the limit.

## Scope

No fine unrooted maximum distribution or sharp tail constant asserted. The global-root leaf event and bound on \(\phi'\) for j≥1 leverage positive slope and cannot just be applied to the zero slope or bounded-offspring negative slope. Uniform RRT Eq.8 has its own exact marked-ancestor proof; rooted PA has its own exact Poisson-window theorem. This is a broad same-method extension, not a new source conjecture resolution. Prior screening: indexed exact terms preferential attachment unrooted nearest leaf maximum, protection number and source ID reveal prior rooted protection studies and recent random friend-tree results in distinct models; exact current repo broad PA protection gates were zero before parent freeze. Recheck before any release.
