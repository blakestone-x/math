# Two multiedge diameter components at weak minima with a cut (3067)

**Theorem.** Let \(S\) be \(n\ge23\) distinct planar points with at most eleven realized positive distances. Normalize the two greatest to \(D>1\) and one. Assume the original diameter graph has exactly two edge-bearing components, each with at least two edges, the original minimum obeys \(m\ge w=\sqrt{D^2-1/4}-\sqrt3/2\), and an original unit pair joins two original diameter-isolates. Then two distinct realized distances occur on at most \(n\) original unordered pairs each. The palette cap is unnecessary at orders 23 and 24.

**Proof.** Suppose fewer than two distances are rare. By [2199] the original diameter graph is a forest, the diameter is therefore rare, and its original third distance \(d\) has \(d^2>1-p\) with \(p=D^2-1\). Every nondiameter distance is rich on the original set. At \(n=23,24\), twelve or more distances would contribute at least \(2+11(n+1)>\binom n2\) pairs, which proves the palette assertion. With at most ten distances use the theorem of [2356] directly. With both components stars use [2215]; hence a nonstar exists. For exactly eleven distances, [1319] gives the ratio bound of two on consecutive lengths below and through one. The nine actual low labels thus start at \(m\ge1/512\). From [2356, §3][2356], with two disjoint diameter edges in the nonstar, one in the other tree and an actual cut, \(D<2/\sqrt3\), so \(3p<1\).

Open the actual rolling diameter word at a cut. Use only the original geometric descriptions and identity (2) of [2356, §§1–2][2356], whose counting and support arguments do not use the eight-low palette. Put \(q\) for occupied jumps, \(g\ge q\) for components of the cut graph, \(j\) for noncut double supports, \(b\) for missing vacant legs, \(u\) for repeated single-step types, \(k\) for missing switches, \(f\) for missing cut arms, and \(i\) for pins. No shared seam can be selected at \(m\ge w\), including equality: the same-chain mate span is strictly less than one and the only feasible selection is at displacement strictly less than \(w\). All doubles therefore occur at vacant jump sides, at most two per vacancy. The ledger reads
\[
\mu(1)-n=j-b+q-2-(g-q)-u-k-f-i .
\]
If \(q=2\) then \(j=0\), impossible by richness. Thus \(q=1\) and \(j\le2\), so \(j=2\) and all debits vanish. The sole vacancy is full: both legs marked and both sides selected, with every internal switch marked and no repeated step types.

Read the word so the nonstar precedes this vacancy; opening at the occupied jump makes the vacancy internal, so reversing or exchanging rows causes no wrap issue. There are at least two single steps in that nonstar. Choose rows so its last three actual cells and the first after the vacancy are
\[
 (Z,T),\ (Z,R),\ (W,R)\longrightarrow(N,S).
\]
Their step alternation and the switch mark give \(WT=1\). The two chains contain \(Z,W,N\) and \(T,R,S\) in those orders, giving strict hull order \(W,N,T,R,S,Z\) after reflection. Thus \(WN,RS,WZ,ZN,RT\) are low by the cut-open chains. The quadrilateral \(W,R,S,Z\) gives strict opposite-side versus diagonal sum \(WR+ZS<WS+RZ\), hence \(ZS<1\). The two additional cross-component pairs \(TN,TS\) may be low or unit but not diameters. The four specified diameter pairs are \(ZT,ZR,WR,NS\); the two vacancy legs \(WS,NR\) are unit. These are the exact active incidences for Mode 0 of [2375, §§2–3][2375]. Neither the size of the tree after the vacancy nor the fact that it may be a star affects these checks. Compare the transfer at a nonstar end in [2385, §3][2385], whose three-component hypothesis is only for its global theorem, not for the listed local incidence verification here.

The actual noncut selection \(X\) on \(WN\) is unit to \(W,N\), and \(Y\) on \(RS\) is unit to \(R,S\). They have no other unit supports, no diameter and no cut partners. Thus all other contacts to both selections are low, including those from every one of the at least \(n-8\ge15\) original auxiliary sites. Auxiliary contacts to any other anchor may be low, unit or diameter. The actual low list, \(d^2>1-p\), separation \(m\ge w\), and \(3p<1\) are precisely the numerical hypotheses of that **local Mode 0 chart**. In particular its auxiliary tests use only low contacts to \(X,Y\), not a prohibition on cuts among auxiliary points. The global no-cut theorem of [2375] is not invoked. The recorded zero-open Mode 0 result contradicts this actual configuration and proves the theorem. ∎

No assertion is made for a single-edge component, smaller minimum, or the unrestricted order-23/24 problem. This is a transfer of the published local certificate, not a rerun or a change of that chart, nor a priority or external review claim.

Reproduce the packet by `sha256sum -c 3067.sha256` and `python3 -IB verify.py | diff -u replay.txt -`. The latter checks the dependency roster, not the geometry; the literal chart and its original replay are separately pinned.

[2199]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[1319]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/rich-planar-distance-sharp-gap-1319/theorem.md
[2215]: https://github.com/blakestone-x/math/blob/4b223997621c3016345b7326eff6cb95a9cd8826/Erdos-132-convex-lattice/two-diameter-stars-all-jumps-2215/theorem.md
[2356]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/ten-label-weak-cuts-multiedge-diameter-forests-2356/theorem.md
[2375]: https://github.com/blakestone-x/math/blob/05b50c12b67469fdc6f8647ac555fc4adced8c7a/Erdos-132-convex-lattice/eleven-label-two-diameter-components-weak-no-cuts-2375/theorem.md
[2385]: https://github.com/blakestone-x/math/blob/dca5dcb4675ce2ad3d69e13e8b474ee53bdde11a/Erdos-132-convex-lattice/eleven-label-weak-cuts-three-or-more-multiedge-trees-2385/theorem.md
