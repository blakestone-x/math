# Direct N17 five-deficit seven-cycle verification by the distance ratios

This is an independent, shorter replay of the already-established N17 five-deficit C7 obstruction. It starts directly from the [4,941 necessary ranked placements on 544 words](../c7-five-deficit-ranked-ledger/README.md), authenticates the complete canonical key list, and uses only the basic angular interval equations and the [universal N17 distance-ratio theorem](../n17-strict-distance-ratios.md). It does not use any of the intervening small-angle blow-up, cluster, extension-slot, frequency-profile, or angular-identity reductions. The theorem remains specific to the 17-point distance-frequency hypothesis; the seven-point core alone is not excluded under this conclusion.

## What the ratio theorem implies for incomplete core palettes

The full ordered distance levels are \(0<d_1<\cdots<d_8=1\) with \(d_{j+1}\le2d_j\). Every level in an ordered **subpalette** with index \(j\) is a full level of index at least \(j\), and hence has distance at least \(2^{j-8}\). Its virtual angle \(t=2\arcsin(d/2)\) satisfies \(t\ge d\), so the normalized lower bound \(t/\pi\ge 7\cdot 2^{j-8}/22\) is valid. The checker rounds this lower bound downward onto its integer grid.

When the optional label \(X\) occurs on the seven-cycle, its five old side levels, \(X\), the forced \(H\), and the diameter together give the full palette. A squared-distance box is then rejected whenever one consecutive level has upper endpoint \(U\) and the next has lower endpoint \(L\) with \(4U<L\).

When \(X\) does not occur, the core gives only seven distinct levels. One **unobserved** level may occur outside the core. It can be below the smallest observed distance or within one interval between consecutive observed distances, including the interval just below the diameter. Thus every consecutive observed distance ratio is at most four, and at most one can exceed two. A certified squared interval gap \(16U<L\) anywhere, or two distinct certified gaps \(4U<L\), is impossible. The verifier does not assume the unobserved level lies below \(H\); its actual position is not needed for these necessary checks. This avoids applying the full-palette test incorrectly to the incomplete palette.

## Exact angular test

The checker regenerates the words and assignments with the ranked-ledger algorithm, including every optional gap, the coordinate order/contraction conditions, and the half-integral angular hull. Its working boxes enclose the virtual angles on the exact normalized grid. For completeness, the lower bound \(a_4>\pi/5\) follows without other reductions. Put \(A=\pi/5\), so \(F(A,A)=2-2\cos A\). If all deficits were at most \(A\), then every distinct-rank adjacency has squared value strictly above the old levels by strict coordinate monotonicity. Color the connected graph of these distinct-rank adjacencies on five ranks by their at most two novel labels. Each color is a matching (strict injectivity at a fixed angle). The graph therefore has maximum degree two and no odd cycle, so is a four-edge path; its cyclic deficit walk crosses every edge at least twice, requiring at least eight steps rather than seven.

The remaining basic operations are angle-sum propagation, scalar monotonicity of \(F\) and \(2-2\cos\), and all seven rotations of exact closure, using the alternating unit-vector sum.

The trigonometric bounds use integer outward Taylor arithmetic and a Machin arctangent bracket for \(\pi\); floating estimates are only suggestions of trial endpoints, and each actual endpoint truncation is independently certified. Both halves of a bisection are closed. An unresolved row makes the proof fail, not pass. No special local cone or finite 17-point metric search is embedded.

## Replay

Run the accompanying script with Python 3 and Node.js. The input key-list SHA-256 is \(\texttt{2981988eecab2ea5d069aaab23bb9c0ebdf48894d79ccb876ac322af6b57d37c}\). The receipt separately counts full-core palettes and seven-level core palettes with one unobserved completion.

The native replay eliminates every placement: **4,826 full-palettes in 47,914 boxes** (maximum depth 16) and **115 incomplete-palettes in 979 boxes** (maximum depth 11), for **48,893 total boxes and zero remaining profiles**.
