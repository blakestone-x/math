# Signed component cuts exclude five collapsed interfaces in the ten-square Cox class (2618)

## Statement and precise scope

Use the closed signed Cox geometry of [2587](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/README.md) and [2606](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md). There are ten prescribed labeled oriented face walks, each of signed Green area \(1/10\), in the closed unit square. Interfaces have constant curvature or are straight, with common face pressures, real turns, virtual \(120^\circ\) triple incidence, and virtual normal arrival at each weakly ordered wall tip. These hypotheses still apply to the named endpoints and directions of collapsed edges. Let \(L=\sum_{e=0}^{18}\ell_e\) count each interior interface length once, and no wall length.

**Theorem.** At \(L\le106/25\), at least fifteen of the nineteen named interior interfaces have positive length.

Public 2606 already excludes six or more zero lengths at this budget; this packet excludes **exactly five**. Allow the signed data to have overlapping or crossing curves and coalesced vertices; embeddedness after collapse is not assumed. This assertion neither gives a global minimizer of the ten-cell square problem nor identifies any optimizing topology. An arbitrary real root of a residual system without the stated geometry is not within scope.

Use signs \(\pm\) and 0 for the omitted sign at the \(A\)'s. The four reference counterclockwise face walks are
\[
\begin{aligned}
 I_+&=(A_{-0},A_{+0},B_{++},D_{++},D_{-+},B_{-+}),\\
 J_+&=(A_{+0},B_{+-},S_{+-},S_{++},B_{++}),\\
 H_+&=(D_{++},T_{++},T_{-+},D_{-+}),\\
 K_{++}&=(B_{++},S_{++},W_{++},T_{++},D_{++}).
\end{aligned}
\]
Obtain the other copies by the axis reflections, reversing the traversal after a single reflection so signed areas stay positive. \(S,T\) denote vertical-side and horizontal-side tips, \(W\) corners, and \(A,B,D\) triple names. The interface indices are \(A_{-0}A_{+0}\) first; then for signs \(++,+-,-+,--\) the four edges \(AB,BD,BS,DT\) at those indices in that order; then the two \(DD\)'s for height \(+,-\). The complete oriented wall subedge list is one counterclockwise square traversal, including intervals of length zero between coincident tips. There is no wall multiplicity.

## 1. Local signed isoperimetry without a Jordan hypothesis

A closed rectifiable walk of length \(\ell\) and signed area \(A=\frac12\int (x\,dy-y\,dx)\) satisfies \(4\pi|A|\le\ell^2\), also with self-intersection or retracing. For \(\ell>0\), parametrize by arclength and subtract the two coordinate means; Cauchy–Schwarz followed by the mean-zero periodic Wirtinger inequality bounds \(|A|\le \|\gamma\|_2\|\gamma'\|_2/2\le\ell\|\gamma'\|_2^2/(4\pi)=\ell^2/(4\pi)\). A constant walk has zero area.

If a rectifiable path joins two points on **the same wall**, close it back along that wall and call its signed enclosed area \(A\). Reflect the path in the wall and reverse the reflected path to make a closed two-copy walk. With an origin on the wall, the wall closing segment has zero Green integral, and reflection plus reversal keeps the signed integral of the path. Thus the two-copy walk has area \(2A\), length \(2\ell\), and
\[
 |A|\le\ell^2/(2\pi).
\]
If a path joins two **adjacent walls**, close by the two wall segments through their common corner. Using that corner as origin, these segments have zero Green integral. Let \(R_1,R_2\) be reflections in the starting and ending walls. Adjoin the reverse of \(R_2P\), then \(R_2R_1P\), then the reverse of \(R_1P\) to \(P\). The four copies are a closed walk because the wall reflections commute and fix their respective endpoints. Each piece has the same signed Green integral and length as the original path; there is no requirement that their images be disjoint. Hence \(4A,4\ell\) satisfy signed isoperimetry, giving \(|A|\le\ell^2/\pi\). These statements also hold at corner endpoints, with zero-length wall segments and constant paths.

## 2. Abstract cut components recover their own labeled area

For a nonempty proper label subset \(Z\), sum the corresponding oriented face walks as chains. Between two selected labels the common interface cancels as an oriented parametrized curve, leaving the selected wall subedges once and the interface cut \(C_Z\). The chain is closed and its signed area is exactly \(|Z|/10\) by linearity. These statements are equalities of chains and line integrals, not a geometric union area identity. Unrelated geometrically coincident edges are not identified or canceled. Retain zero-length edges with their abstract endpoints for all combinatorics; they contribute zero length and Green integral.

At each nominal triple either zero or two of the three interfaces are in the binary cut. A cut component in the **abstract graph** is therefore an oriented path between two named wall tips or a cycle. The two occurrences at an interior cut vertex are oppositely incident since the chain is closed there; only wall tips can be endpoints. This is unchanged if physical vertices merge or curves cross. If a path has opposite-wall endpoints, its length is at least one by the distance between those wall lines, even if some edges on it are constant.

If the selected wall support is empty, one wall, or two adjacent walls, set \(f=4,2,1\) respectively. Close each cut path within the support: by the segment on its common wall, or via the common corner of adjacent walls. Abstract wall-tip incidence guarantees that the named walls of its endpoints are among the selected support, regardless of physical coalescence. Any cut cycles remain closed. The difference between the original selected wall chain and the inserted closing chains (both taken with their correct orientations) is a closed chain supported on a union of at most two adjacent sides, or is empty. Its integral is zero. Indeed subdivide those sides at the finitely many endpoints into a graph with no cycles; after all equal geometric vertices are identified, a closed chain on that graph has zero net multiplicity on each subsegment, by successive removal of leaves. Degenerate subdivisions have zero integral. Consequently the sum of the signed areas of the individually closed components is \(|Z|/10\). The estimates in §1 and \(\sum_i\ell_i^2\le(\sum_i\ell_i)^2\) now imply the necessary floor
\[
 \sum_{e\in C_Z}\ell_e\ \ge\sqrt{f\pi |Z|/10} . \tag{1}
\]
When the support is empty there can only be cycles; when it is one side, cycles also satisfy the weaker same-wall coefficient. Likewise cycles and same-wall paths obey the weak adjacent-wall coefficient when relevant. No replacement is used for support of two opposite, three, or four sides. Independently, the general signed wall bound of [2599 v3](https://github.com/blakestone-x/math/blob/265818666028b388ebe713c6e9c32ae335ab0211/Square-Partitions/ten-square-signed-wall-chain-cut-2599/README.md) always gives
\[
 \sum_{e\in C_Z}\ell_e\ \ge
 \min\bigl(1,\sqrt{\pi\min(|Z|,10-|Z|)/10}\bigr). \tag{2}
\]
The full wall once convention needed for (2) is verified on the abstract face words and survives zero wall intervals.

The verifier enumerates the 511 different binary cuts, modulo complementary choices, by requiring that the retained label subset contain the fixed first label. For any cut it uses (1) for each legally supported side and (2); for a connected opposite-wall path it also uses the length-one bound. There are 103 connected cuts. **For every component \(C\) of any cut, the verifier checks that \(C\) is itself the whole binary interface cut of some nonempty proper label subset.** This is a finite graph assertion about masks before any zeros are deleted. In particular the sharper signed area of that separate label subset can be used for \(C\), with its orientation inherited from the separately summed face walks, independent of the orientation inherited from the larger cut. Length bounds do not depend on reversing an entire component. The component bounds sum with no multiplicity because these abstract components are edge-disjoint. We apply the stronger of this component sum and the full-cut bound. This exact graph test avoids any appeal to a physical simple crosscut or a geometric inside/outside choice.

## 3. Complete five-zero board and simpler sparse inequalities

The unchanged discrete predicates are those proved for general support masks in [2587's cap proof](https://github.com/blakestone-x/math/blob/717ae36667fb34ce0a8b3968aa1d138ce9aee23a/Square-Partitions/ten-square-seven-zero-three-turn-2587/cap-proof.md) and used at size six in [2606 §1](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md). The verifier rebuilds the five-zero board from all \(\binom{19}{5}=11628\) masks, not from the old six-zero board. In particular it checks the positive area support floor of each face, the \(J\)-cell coincident-arm obstruction, the excluded four-corner merge of a three-arc \(I\), the lone-\(BD\) requirement for a one-arc corner and absence of adjacent lone-\(BD\) corners, and the nonvanishing proper dual cuts. It collapses zero components abstractly and transports virtual tangent phases in units of \(\pi/6\): a collapsed edge has zero turn, so its two outgoing phases differ by \(\pi\). It tests cycle consistency, walls and the wall-normal anchors, positive edges with zero chord, and outward rays from a forced wall component. Repeated tangent directions are not rejected. The public turn ceiling \(|\tau|\le2\pi/3\) makes a positive length with zero chord impossible. This leaves 1,984 masks.

The same public lone-\(BD\) cap restriction first leaves 1,386 masks. Then if both \(H\)'s have two arcs and another named face must span opposite walls, that face's full length is at least two by its closed walk, both \(H\)'s have full length greater than \(4/3\), and the other seven full lengths are greater than \(28/25\) by their signed areas and §1. Since the total full length is \(4+2L\), this would give \(L>319/75>106/25\), eliminating those masks. Exactly 1,352 remain; reflection closure is checked, and the minimum numeric representative under the two axis flips gives exactly 350 orbits.

In addition to (1)–(2), the checker uses only the following **already public** sparse interface-length floors (wall excluded), all from [2606 §1](https://github.com/blakestone-x/math/blob/918734e6fd54049270f73a8079699caf9a64ec7f/Square-Partitions/ten-square-six-zero-four-turn-2606/README.md):
- \(H\) with two surviving arms: \(1\) if \(DD\) vanishes, \(5/6\) if a \(DT\) vanishes.
- \(J\) with two surviving arms: \(95/100\) for its two \(AB\)'s, \(93/100\) for \(AB,BS\) at opposite indices, \(115/100\) at the same index.
- \(I\) with three surviving arcs: \(7/5\) for balanced triple merge counts \((2,2,2)\), and \(153/100\) for cusp counts of multiset \(\{1,2,3\}\). The cyclic distances between successive surviving sides give those counts.

All strict public floors may be used weakly. None of the later turn-coordinate contractors, private paired-cap estimates, or interval orbit covers are needed. In particular the same proof also applies to the final near-budget mask.

## 4. Integer certificates and exact replay

For each retained zero mask, project each original cut's edge list to its positive support. The bounds on the unprojected components still apply to their projected length sums, because the removed edges have length zero. If several projected lists coincide, take the maximum of the justified floors. Add the sparse-face inequalities above. Every bound thus has the form
\[
 \sum_{e\in D_i}\ell_e\ge b_i .
\]
Every \(b_i\) is stored or computed rounded **down** on grid \(10^{10}\) using a stated rational lower bound for \(\pi\) (checked by Machin's identity and alternating arctangent brackets), integer square roots, and rational addition. The packet's integer weights \(w_i>0\) are normalized by \(\tau=\max_e\sum_{i:e\in D_i}w_i\); after normalization all edge loads are at most one. Since all lengths are nonnegative,
\[
 \tau L\ \ge\sum_i w_i\sum_{e\in D_i}\ell_e
 \ \ge\sum_i w_i b_i\ > \frac{106}{25}\tau .
\]
The last strict inequality is checked by integer cross multiplication for every representative. The weights are proof data, not a claimed exact linear-program optimum. No LP, floating point, numerical optimization output, or software package beyond Python's standard library is needed at replay.

For illustration, mask 18000 is one of the certificates with raw weights all one and maximum load two. Its six projected list masks, in certificate order, are \(78118,204800,295052,2337,297099,135168\). Their unrounded applicable floors are \(2,1,1+\sqrt{\pi/10},2\sqrt{\pi/10},2,5/6\); the first and fifth use two components with opposite-wall endpoints, and the last is the two-arc \(H\) floor. The resulting ideal lower expression is \(41/12+(3/2)\sqrt{\pi/10}\), before the integer outward rounding. The frozen replay verifies that even after rounding, the weakest certificate among all 350 exceeds \(425741534/100000000>106/25\).

Run \(\texttt{sha256sum -c SHA256SUMS}\) and \(\texttt{python3 -IB verify.py}\) from the packet directory; compare \(\texttt{replay.txt}\). Alternatively \(\texttt{python3 -IB verify.py --stdin < certificates.json}\) reads the identical data via standard input. The JSON also carries a strictly positive rational vector of 19 lengths whose total is \(3832339/1000000\) and that satisfies every generated all-positive **necessary length inequality**. This is a regression control on the incidence and inequalities, not a stationary solution or geometric realization. It is not used to exclude any zero mask.

The only mathematical packet dependencies are publicly pinned 2587, 2599 v3, and 2606. In particular this result is not a claim about unresolved arbitrary signed-chain support graphs or about optimality among arbitrary equal-area square partitions.
