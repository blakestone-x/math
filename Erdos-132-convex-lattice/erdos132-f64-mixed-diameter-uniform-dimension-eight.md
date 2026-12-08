# Uniform dimension-eight floor in the mixed-diameter seven-hue branch

**Theorem.** In the normalized split all-root residue-\(\mathbb F_{64}\) setup on 17 real planar points, suppose seven active hues affinely span over \(\mathbb F_2\), at most eight actual squared colors occur, no four real points are collinear and no seven real points are concyclic. The diameter \(D\) shares its hue \(d\) with a shorter distance \(S\). Assume all seven actual shorter colors occur at least 18 times, as required in the Erdős #132 counterexample. Then the digit sites have binary affine direction dimension at least eight.

There is no assumption on absolute ramification, on whether \(d\in C\), on how many diameter steps repeat, or on the gap valuation. The theorem is a dimension floor for this mixed-diameter all-root branch, not an exclusion of the branch in dimensions eight and higher.

Let \(A,B\) be the locally normalized squares of \(D,S\), put \(e=v(2)\), and let \(C\) be the unique nonempty odd relation of the seven hues. The [one-split full-gap theorem](erdos132-f64-mixed-diameter-one-split-full-gap.md) proves that any binary parallelogram (block) requires gap valuation \(e\) or \(e/2\). Outside these two values the digit set is binary Sidon and the dimension bound is immediate. The [half-gap dimension theorem](erdos132-f64-mixed-diameter-half-gap-all-hues.md) handles \(e/2\) without further restrictions on the hue relation. We prove the remaining case \(v(A-B)=e\).

## Full-gap blocks and one fixed mono outsider hue

If there are no blocks the conclusion is immediate. Otherwise the one-split full-gap theorem says every block is either an actual parallelogram with \(D,S\) as its diagonals, or a three-split equilateral diameter triangle together with its circumcenter (requiring \(A=3B\)). For a central parallelogram let \(H,K\) be the normalized squared side values, with hues \(h,k\). Then \(H+K=(A+B)/2\), so its odd opposite-hue parity set \(\gamma\) has fixed sum
\[
                     d+h+k=\overline{(A-B)/2}\ne0 .
\]
An odd parity set is unique for its sum: otherwise the difference of two such sets would yield a nonempty even kernel relation, contrary to the affine basis. Thus \(\gamma\) is the same for all central blocks and \(\gamma\ne C\). If there is a triangle-center block, then \(A=3B\), its parity is \(\{d\}\), and the same nonzero sum for central blocks is \(d\).

In every case there is a fixed mono hue \(\rho\in C\) that is absent from all internal block edges and belongs to each outsider's parity set \(\gamma\triangle C\), as follows.
- If \(\gamma\) has three elements then it is exactly the three distinct internal hues \(\{d,h,k\}\). Since \(\gamma\ne C\) and \(|C|\ge3\), choose \(\rho\in C\setminus\gamma\).
- If \(\gamma=\{d\}\), the central side hues are equal. Equal side hues give equal actual side colors: a central block's side lengths are strictly less than its larger diagonal \(D\), so the only possible actual side color of hue \(d\) is \(S\), and other hues are mono. Equal sides have square \((A+B)/4\), hence a fixed hue \(h\). Choose \(\rho\in C\setminus\{d,h\}\). If a triangle-center block exists then \(A=3B\), this side square equals \(B\), and both block types have only the internal hue \(d\). This also covers the case where no central block occurs.
- If \(\gamma=\{k\}\) for \(k\ne d\), one central side hue is \(d\) and the other is \(k\), so choose \(\rho\in C\setminus\{d,k\}\). There is no triangle-center block in this case.

The chosen \(\rho\) is not \(d\), so it is indeed mono. By the odd-circuit parity identity, its graph \(A_\rho\) satisfies
\[
                          (I+A_\rho)\mathbf1_T=\mathbf1
\]
over \(\mathbb F_2\) for every block \(T\), with no internal \(\rho\) edges. This common incidence condition will let us use the [audited dimension-seven Fourier argument](https://github.com/blakestone-x/math/blob/52eb950fbdc6c449230be9e5f646db44304b80c0/Erdos-132-convex-lattice/erdos132-f64-mixed-diameter-gap-incidence-fourier.md).

## Full-gap step multiplicity is at most two

There are no two diameter edges with the same step at full gap: by the pinned [diameter-step separation theorem](https://github.com/blakestone-x/math/blob/0fa95cef1114f2d59c56cff44cf757c6ca4a2eb4/Erdos-132-convex-lattice/erdos132-f64-seven-hue-diameter-step-separation.md) a duplicate would be a triangle-plus-leaf block with exactly two split pairs, which forces half gap.

If only central blocks occur, the cap-two argument is immediate. Three equal-length edges of a common step are disjoint and each pair are opposite real sides (their block diagonals have the two different lengths \(D,S\)). Orient the three equally along a fixed vector \(U\). Their midpoint projections onto \(U\) would be pairwise separated by the same positive constant \((D^2-S^2)/4\), from the difference between squares of \(M_i-M_j\pm U\), which is impossible. For three common-step edges with unequal lengths, each unequal pair must be a \(D,S\) diagonal pair sharing a midpoint. Three different lengths are impossible, and two equal-length members would acquire that same midpoint. Their own block would then have equal diagonals, contradiction.

If a triangle-center block occurs, \(D^2=3S^2\), and all central blocks are rhombi with sides \(S\), by the fixed-side argument above. Three edges of the same step and same length are still impossible: every pair of such equal edges must belong to a central block, since a triangle-center block has all opposite pairs split. So the midpoint projection proof applies again. With different lengths, a step must involve only \(D,S\), and at most one occurrence is \(D\). Fix its diameter edge real endpoints along a horizontal line. Its equal-step short partners, if any, cannot share any endpoint. The real partner placements relative to the edge midpoint are:
- For a central rhombus the short diagonal is on the perpendicular bisector, with heights \(-S/2,S/2\).
- For a triangle-center block the partner is the segment between the equilateral third vertex and the circumcenter. Their heights on the perpendicular bisector are \(S/2,3S/2\) with one common sign, since \(D=\sqrt3S\).

A central partner and either triangle partner share an endpoint, so cannot coexist at the same step. The two signs of a triangle partner would give two different equilateral diameter triangles, impossible by the pinned crossing bound of at most one diameter triangle. Thus a diameter edge has at most one partner and step multiplicity is at most two in all cases.

Every block therefore accounts for three doubled steps, no doubled step comes from multiple blocks, and different blocks meet in at most one site. Since each block has at least one diameter edge, their number \(P\) is at most the diameter multiplicity \(m_D\le10\). There are exactly \(136-3P\) nonzero pair sums.

## A fixed-mono incidence bound forces at most six blocks

The following short incidence argument only uses the fixed outsider hue, linear block intersections and the #132 frequency budget, and so applies to all the real block types above. Since \(\rho\) is mono and shorter, \(m_\rho\le 28-m_D\le28-P\). Suppose \(P\ge7\). Four blocks through one vertex would have four disjoint exclusive triples. Each pair needs at least three \(\rho\) edges between exclusive triples (each point is an outsider of the other block and cannot reach the shared center with hue \(\rho\)), giving at least 18 edges. Four sites outside the union each need at least one further edge to that union. This yields \(m_\rho\ge22\), but \(m_\rho\le21\). Hence the block membership numbers \(r_x\) are at most three at every site \(x\).

Every site lies outside at least \(P-3\ge4\) blocks, and one \(\rho\)-neighbor serves at most three such blocks. Thus every site has \(\rho\)-degree at least two. Let \(I_{\rm cov}\) count block–outsider incidences with multiplicity given by the number of offending \(\rho\) edges. It is at least \(13P\). No \(\rho\) edge lies within a block, so an edge \(xy\) contributes exactly \(r_x+r_y\). With degrees \(\deg_\rho(x)\ge2\) and \(r_x\le3\),
\[
\begin{aligned}
 I_{\rm cov}
     &=\sum_x r_x\deg_\rho(x)\\
     &\le6m_\rho -2\sum_x(3-r_x)\\
     &\le6(28-P)-2(51-4P)=66+2P .
\end{aligned}
\]
Then \(13P\le66+2P\) would give \(P\le6\), contradiction. Thus \(P\le6\) unconditionally within this full-gap frequency lane.

There are now at least \(136-18=118\) distinct nonzero pair sums, excluding binary affine direction dimensions at most six. In dimension seven, the pinned Fourier argument forces \(P\ge5\) and excludes \(P=5,6\). That proof needs only the cap-two count, pairwise block intersection at most one, the common fixed odd outsider \(\rho\) with no internal edges, and \(m_\rho\le28-P\); it does not depend on how the real blocks above are formed. For example the parity relation on their indicators is exactly the one used in its zero-sum triple-intersection graph. All these hypotheses have been checked here. This proves the full-gap floor, and therefore the claimed uniform mixed-diameter result.
