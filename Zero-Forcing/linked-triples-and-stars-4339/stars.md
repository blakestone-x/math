# Stars of odd residual blocks with separate white witnesses

Use the line-graph core blocks and robust stalled sets of [4319](../guard-free-eulerian-cores-4319/theorem.md), or more generally any collection of disjoint blocks in a simple host graph with the properties below. Let a central block have a spanning cycle of order \(b\ge3\), of either parity. Let \(t\ge1\) leaves be odd residual blocks of orders \(a_j=2r_j+1\ge3\). For each leaf, suppose its pendant label on its expanded cycle has an extra, exterior neighbor \(y_j\) in the center. The center labels \(y_j\) need not coincide, nor do they have to be pendant labels or all on the same alternating half. Other edges are harmless.

Suppose the leaves can be ordered so that, for \(1\le m\le t\),
\[
 a_m\le b+\sum_{j<m}a_j-t+m.
 \tag{1}
\]
In particular \(\max_j a_j\le b-t+1\) suffices. Then the entire star of total order \(n=b+\sum_j a_j\) has robust stalled-set polynomial at least \(c_n\) coefficientwise, and at least \(c_n+z^{(n+1)/2}\) when \(n\) is odd. It can therefore be merged as an even or reinforced odd package in the ordinary and one-actor-suppressed Boyer comparisons of [4227](../odd-hamiltonian-blocks-4227/theorem.md). The theorem applies to separate links through different exterior source vertices, and beyond linked pair/triple factors.

## Pinned center inequalities

Write \(N=b+\sum_{j\le m}a_j\) for an intermediate package, \(p_d(z)\) for the path independence polynomial on \(d\ge0\) vertices, and \(p_{-1}=1\) only for the identity at zero difference. Simultaneously prove: for every subset \(Q\) of \(q\) center labels, \(1\le q\le t-m+1\), its robust-set polynomial when \(Q\) is fixed white is coefficientwise at least \(p_{N-q}\).

At \(m=0\), the center cycle with a nonempty set \(Q\) removed is a union of paths; adding edges between their endpoints forms one path on \(b-q\) vertices, so independent sets on that path give the lower bound (also when all removed). Assume the next leaf has odd order \(a=2r+1\). Multiplying the current pinned family by all independent sets on the new leaf counts \(p_{N-q}c_a\). Additional sets use the leaf's linked majority, of size \(r+1\), supported by its labeled exterior witness in the center. On the old package pin this witness white in addition to \(Q\). If already in \(Q\), use the weaker bound \(p_{N-q-1}\le p_{N-q}\); if new, use the induction hypothesis with \(q+1\). The new pinned family thus counts at least \(p_{N-q}c_a+z^{r+1}p_{N-q-1}\); the two terms correspond to disjoint sets because the leaf's majority is above its cycle independence number.

Put \(B=N-q+1\); by (1) we have \(B\ge a\). The path Lucas identity is
\[
 c_a p_{B-1}=p_{B+a-1}+(-z)^a p_{B-a-1}.
\]
For example it follows by the standard recurrence using roots \(\lambda,\mu\) of \(u^2=u+z\), with \(c_a=\lambda^a+\mu^a\) and \(p_{j}=(\lambda^{j+2}-\mu^{j+2})/(\lambda-\mu)\), interpreted as polynomial identities. The negative term is covered by \(p_{B-2}\ge z^r p_{B-a-1}\): force path vertices \(1,3,\ldots,2r-1\), omit vertex \(2r\) if present, and retain the remaining path arbitrarily. At \(B=a\), the forced set is all alternating positions of a \(2r-1\)-vertex path and the residual convention \(p_{-1}=1\) gives the desired inequality. This proves the pinned bound by induction.

## Full package and majority

In the unpinned case the center starts with all independent cycle sets, of polynomial \(c_b\). On adding a leaf to an intermediate package of order \(N\), use the unpinned lower bound \(c_N\) and also use the pinned lower bound \(p_{N-1}\) for the single center witness when granting the leaf its bonus. Then the robust family counts at least \(c_N c_a+z^{r+1}p_{N-1}\); \(N\ge a\) by (1). The Lucas loss \(z^a c_{N-a}\) is absorbed by \(p_{N-1}\ge z^r c_{N-a}\). For \(N>a\), independent sets on the path of length \(N-a\) include all cycle-independent sets (and for lengths one and two, \(p_1\ge c_1\) and \(p_2=c_2\)); the same pin injection leaves that path. For \(N=a\), there are at least two \(r\)-sets on the \(2r\)-vertex path, as required by \(c_0=2\). This proves \(c_n\).

If \(n\) is odd, use all leaf majority patterns simultaneously. Choose a center independent set avoiding the at most \(t\) witness labels. The remaining cycle after deleting at least one witness is a union of paths, hence admits an independent set of size at least \(\lceil(b-t)/2\rceil\). As \(b+t\) is odd, adding the leaf majority sizes yields at least \((n+1)/2\) blue vertices. If necessary downsample; white witnesses persist when blues are deleted. This is an internal robust majority in the package. Since \(c_n\) has degree \((n-1)/2\), its existence supplies the claimed extra monomial regardless of whether it appeared in the counted families above. This proves the package theorem.

## Genuine scope outside linked pairs and connected triples

Take four residual leaf cycles of order six with one pendant each (expanded order seven), and one center cycle of order nine with four pendants at distinct vertices (expanded order thirteen). Identify one external endpoint of a center pendant with a leaf pendant endpoint, separately for each leaf. The residual link graph is \(K_{1,4}\), with all the exterior shared vertices different; it has neither a matching with at most one unsaturated block nor a \(\{P_2,P_3\}\)-factor. Yet (1) holds and the odd-order 41-line-vertex package is reinforced. The same construction with a fifth central pendant at a separate external vertex, a ten-cycle center, and an additional attached even 12-edge block built from \(K_5\) plus two pendant edges makes the resulting line graph connected, nontraceable and nonouterplanar. (One of the even block pendants shares the new external vertex with the fifth central pendant.) The bridge attachments put at least three components behind separate bridges, requiring too many endpoints for a Hamiltonian path, and the \(K_5\) supplies a \(K_4\) clique in the line graph. Here the residual star center order is 15 and the even block merges as in 4227. Neither example claims to evade every Boyer sufficient condition.

This is a coefficientwise structural extension, not an unrestricted Boyer proof. The only promotion from blue sets to the rooted comparison is via the same internal two-white-neighbor witnesses and dominating cycle polynomial as in 4227. Credit [Boyer et al.](https://arxiv.org/abs/1801.08910), [Curtis et al.](https://arxiv.org/abs/2208.12899), and [Menon–Singh](https://arxiv.org/abs/2405.01423) for the primary problem and prior classes.