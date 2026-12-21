# Unequal shafts in the near-equal-edge-count comb obstruction

Fix integers \(K\ge1,p\ge2\). Given nonnegative integers \(h_1,\dots,h_p\) with \(n=\sum_j h_j>0\), attach \(p\) internally disjoint paths of lengths \(K(h_j+1)\) to a hub \(X\). On shaft \(j\), attach a single pendant tooth at the sites \(K,2K,\dots,h_jK\) from \(X\). Attach a second hub \(Y\) to \(X\) and give \(Y\) exactly \(n\) pendant leaves. Write \(H\) for this tree and \(E=(K+2)n+pK+1\) for its edge count.

**Theorem.** Let \(\mathcal S\) be any compact subset of the simplex of shaft proportions which contains no simplex vertex (thus every point of \(\mathcal S\) has at least two positive coordinates; the others may vanish). There are \(\eta>0\) and \(m_0\) depending on \(p,K,\mathcal S\) such that, for every odd \(m\ge m_0\), if \((h_1/n,\ldots,h_p/n)\in\mathcal S\) and \(m\le E\le(1+\eta)m\), then \(H\) does not dominate the \(m\)-edge path. Here nondomination means \(t(H,W)^{1/E}<t(P_{m+1},W)^{1/m}\) on some finite host graph \(W\). In particular every two-shaft profile with both limiting proportions positive is excluded, for every positive integer tooth spacing. This is a family-specific obstruction, not an improvement of the universal lower threshold nor a result about profiles tending to a single macroscopic shaft.

**Certificate conditions.** Assume the conclusion fails and choose a dominating sequence with \(m\to\infty\), \(E/m\to1\) and limiting proportions \(\lambda\in\mathcal S\). The exact forest LP of [Behague–Crudele–Noel–Simbaqueba, Theorem 2.15](https://arxiv.org/html/2305.16542v2) and reflection folding of [4281](../folded-boundary-layer-4281/theorem.md) give coupled folded vertex levels, differing by at most one across source edges, with total per-level occupancy at most \(2E\) in the \(m\)-scaled marginals. The degree-weighted prefix total at a nonloop cut \(i\) is \(2E(2i+1)\). In particular in spatial scale \(1/m\), with degrees divided by \(m\), the limiting degree-weighted occupancy prefix at each fixed \(0<t<1/2\) is \(4t\).

Put \(\beta=1/(K+2)\), \(\ell_j=K\beta\lambda_j\), \(\alpha=K\beta/(K+1)\), and \(C=2-4\beta+2\alpha=2K/(K+1)\). Extract subsequential weak limits of the rescaled level laws at \(Y\) and each tip; their CDFs on \([0,1/2]\) are \(F,G_j\). The pointwise degree-marginal bound gives \(P(Y\text{ at level }i)\le4E/[(n+1)m]\) at every folded level, including the last. Hence \(F\) is continuous, \(F(0)=0\), and \(F(1/2)=1\). The \(X\) CDF has the same limit because \(X,Y\) are adjacent. Coupling along the \(Y\)-tip path gives \(G_j(s)\le F(\ell_j+s)\) whenever \(\ell_j+s<1/2\), at continuity points of \(G_j\) first and then by right continuity. If \(\ell_j=0\) this same path coupling makes its weak limit exactly \(F\). Write \(I_U(t)=\int_0^t U(s)\,ds\).

The weighted cut inequality of [4297/4300](../hub-tip-localization-4297/theorem.md) does not need equal numbers of teeth or even \(K\). Each tooth has a disjoint packet, consisting of its pendant vertex and the \(K\) successive shaft sites up to its parent. The packet spans at most \(K\) edges along paths to its root, its degree sum is \(2K+2\), and the omitted terminal parts and hubs have the same charges as before. Thus the weighted averaging error from within-packet marginal changes remains \(O_{K,p}(E\,\mathrm{TV})\), by disjointness and the per-level occupancy bound. The residual charges are \(+1\) at every shaft tip and at \(Y\), and \(1-p\) at \(X\), as in 4297. With uniform weights on the first \(\lfloor tm\rfloor\) nonloop cuts, division by \(m\) sends \(O_{K,p}(1+E\,\mathrm{TV})/m\) to zero; the hub marginal average tends to \(F(t)/t\), and each normalized average prefix tends to its CDF integral divided by \(t\). Exactly as in [4303](theorem.md), this yields
\[
\sum_{j=1}^p I_{G_j}(t)+\alpha F(t)-(p-2)I_F(t)\ge Ct\qquad(0<t<1/2).
\tag{1}
\]
Let \(J=\{j:\ell_j>0\}\), \(r=|J|\ge2\), and \(\ell_*=\min_{j\in J}\ell_j>0\). Since a zero-length tip has \(G_j=F\), (1) holds with the sum over \(J\) and \(r-2\) in place of \(p-2\). Also \(\ell_*\le K/[2(K+2)]<1/2\).

**Two disjoint cones.** On each shaft \(j\in J\), for \(0<t\le\ell_*\) count the length-\(t\) segment measured from the tip and the segment of length \(\min(t,\ell_*-t)\) measured from \(X\). They are disjoint in their interiors since \(\ell_j\ge\ell_*\). At scaled distance \(x\) from the pertinent endpoint, the folded level is at most \(t\) whenever that endpoint has level at most \(t-x\). Along every shaft the original degree sum per unit unscaled length is \(d=2+2/K\): the path gives two per ordinary site and the extra degree at the tooth parent plus the tooth give two per \(K\) sites. The rigorous integrated lower bound is obtained by taking compact subintervals of those segments away from joins and their endpoints, partitioning into distance blocks with a right endpoint where the corresponding limiting CDF is continuous, using the distance implication at that endpoint (or an arbitrarily small additional margin), and then shrinking gaps and mesh. Finite terminal effects and parental-tooth offsets are bounded by \(O_K(1)\) per block. Thus the degree contributions from the two segments are at least \(d I_{G_j}(t)\) and \(d[I_F(t)-I_F((2t-\ell_*)_+)]\), respectively, in the limit. Both omit \(X,Y\) and the balancing leaves. The star at \(Y\) separately contributes \(2\beta F(t)\) by continuity of \(F\) and unit-distance coupling. Comparing to the entire degree-weighted prefix \(4t\), and dividing by \(d\), gives
\[
\sum_{j\in J} I_{G_j}(t)+r[I_F(t)-I_F((2t-\ell_*)_+)]+\alpha F(t)\le Ct.
\tag{2}
\]
Here \(2\beta/d=\alpha\) and \(4/d=C\) exactly. Subtract (1) from (2):
\[
(r-2)I_F(t)+r[I_F(t)-I_F((2t-\ell_*)_+)]\le0.
\]
For every \(s\in(0,\ell_*)\) choose \(s<t<(s+\ell_*)/2\); continuity and nonnegativity then force \(F(s)=0\). Thus \(F=0\) through \(\ell_*\).

**All positive endpoint atoms exhaust capacity.** Put \(a_j=G_j(0)\). Equation (1) for \(t\) small now gives \(\sum_{j\in J}I_{G_j}(t)\ge Ct\), so \(\sum_{j\in J}a_j\ge C>0\). Let \(J_+=\{j\in J:a_j>0\}\) and \(b=\min_{j\in J_+}\ell_j\). For any \(0<t<\min(b,1/2)\) count only the length-\(t\) tip cone on each shaft in \(J_+\), plus the separate balancing star. By the same block argument these disjoint contributions force
\[
4t\ \ge\ d\sum_{j\in J_+} I_{G_j}(t)+2\beta F(t)
\ \ge\ d\,t\sum_{j\in J_+} a_j+2\beta F(t)
\ \ge\ 4t+2\beta F(t).
\]
Hence \(F(t)=0\) throughout this interval. If \(b\ge1/2\), continuity contradicts \(F(1/2)=1\). If \(b<1/2\), take \(j\in J_+\) with \(\ell_j=b\); continuity and the distance bound give \(0<a_j\le F(b)=0\), again a contradiction.

Compactness of \(\mathcal S\) gives the stated uniform finite ratio window by the initial subsequence argument. The exact forest LP converse makes this finite-host nondomination. The two separate ingredients are the initial hub-free interval from the two disjoint cones, and matching the full available degree capacity exactly with the aggregate endpoint atoms. No new universal ratio bound or external priority claim.


A second internal audit checked the uneven packet charges including K=1, microscopic shaft cancellation, disjoint limit cones, and exact capacity of the positive tip atoms. The exact forest LP and its finite-host converse were checked against the primary paper. No external review is claimed.