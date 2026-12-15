# Connected retained eight-paths in the closed selector band [9,9.5] (3290)

**Theorem.** Let \(S\) have 25 or 26 distinct planar sites, with second-largest realized distance one and diameter \(D_0>1\). Suppose the original diameter graph has one edge-bearing component, a tree, whose path after suppressing only original true leaves strictly intermediate in their diameter fans has exactly eight vertices. Suppose an original diameter-isolate \(Y\) is unit from both original extreme diameter mates of a retained internal pivot \(U\). Write \(q=UY\). If \(9\le1/q\le19/2\), two distinct distances each occur on at most \(|S|\) original unordered pairs. Cuts, original omissions, and pins are allowed.

### Original ranks and choice of anchor

Suppose failure. The diameter is rare, and every smaller length occurs at least \(n+1\) times. There are at least seven original diameter pairs. Thirteen lengths require \(7+12(n+1)>\binom n2\) pairs at either order. Eleven or fewer are excluded by the actual selected eight-path lemma of [3103][base]. Thus there are precisely twelve **realized** ranks. The original failure gives the third-rank deficit bound of [2199][forest] and the successive rank inequalities used in [3103][base] and [3185][twelve].

If any actual selector displacement is above the original minimum \(m\), [3226][cut] with cuts and [3228][nocut] without cuts already exclude failure. These are global analytic implications with no band hypothesis. Hence the exact anchor in the theorem is common-minimum, \(q=m\). Reversing or reflecting the path does not change this anchor or its scale. Modulo reversal its internal position is 1, 2, or 3. All three source rows are retained for this branch.

### Local necessary tests

With \(L,R\) the original retained neighbors of \(U\), scale lengths by \(1/q\). Put \(M=1/q,\ D=D_0/q,\ X=LR/q,\ f=\sqrt{M^2-X^2/4},\ H=f+1\). The frame is \(U=(0,0),Y=(1,0),L=(H,X/2),R=(H,-X/2)\) and \(D^2-M^2=1+2f\). For a true site \((a,\pm z)\) with distances \(r,s\) to \(U,Y\) respectively, the signed radial identities of [3103 §§1–5][base] are
\[
0<r-s\le1,\quad 2a=1+(r-s)(r+s),\quad
4z^2=((r+s)^2-1)(1-(r-s)^2),\quad
\ell^2,g^2=D^2+r^2-2Ha\mp Xz,
\]
where \(\ell\le g\) are the two distances to \(L,R\). A radial record and a sign determine at most one site. The true sites therefore inject into the signed slot enclosure, without imposing symmetry; a zero transverse coordinate needs only one sign. There are at least 23 radial sites outside \(U,Y\) and 21 signed slots outside \(U,Y,L,R\). Their pairwise distance-rank compatibility is a clique necessity. Degree peeling and coloring cannot discard a true clique of the required size. The six true turns and the original positive wrap cost at most \(\pi\); the new turn test adds outward lower estimates \(2x+x^3/3\) for \(2\arcsin x\) and a lower wrap estimate, and rejects only above an upper bound for \(\pi\).

The inherited exact chord order, per-shape role tests, prefix capacities and geometric intervals are from [3103][base] and its twelve-rank transfer in [3185][twelve] and [3194's local chart][baseline]. We do **not** use 3194's extra-component angular estimate. The transfer to order 26 uses the same minimum populations on the full original site set, as in [3192 §1][monotone], with no site deletion. The unchanged predicates agree with the audited [3270][adj] source. The new predicates, including the actual extra selector and pin from [3218][pin], are justified in [predicate-delta.md](predicate-delta.md).

### Exact exhaustive cover

For increasing scaled labels \(l_i\), the word is \(e_i=\min\{j:l_j\ge l_i-1\}\). It has \(e_0=0\), is weakly increasing, satisfies \(e_i\le\min(i,10)\), and by the two-site maximum per radial record requires \(\sum_i(i-e_i)\ge12\). The prefix filter uses the exact rational floor \(9\). Word enumeration and marked displacement and span ranks give the initial enclosing boxes. With LO10=90 and HI10=95 the native code clips the scaled unit range outward on the \(2^{16}\) grid, including both endpoints, and fixes the chosen marked rank at one. Its two closed bisection children include the split boundary; square-root enclosures are corrected by integer comparisons. An unresolved leaf is reported and fails the shard.

The independent qualifier independently enumerates the flat word/rank stream, checks every root identity, binary-tree accounting, shard summary and contiguous coverage. In 320 successful shards there were **149,226 words, 25,380 retained words, 737,594 roots, maximum depth 31, and zero open leaves**. Independently generated input words, root identities, leaf totals, uncompressed range digests and the canonical root stream agree with the author freeze. See [replay.md](replay.md). Thus the exact common-minimum anchor in the closed band is impossible.

For a nonminimum displacement rank, the checker records one path leaf at the root without a split; this is justified solely by [3226][cut] and [3228][nocut]. No change of anchor or extra band argument is used. The adjoining [3270][adj] covers the closed band [9.5,10], so their union is [9,10]. This packet makes no assertion below 9, above 9.5 (apart from that cited join), or about the complete connected P8 case.

[forest]: https://github.com/blakestone-x/math/blob/4df776da700270b0108db5d22b6b0566b7bccdf4/Erdos-132-convex-lattice/only-low-deficit-diameter-forests-2199/theorem.md
[base]: https://github.com/blakestone-x/math/blob/410e8658dd1a345a186b3604a8040128b1267856/Erdos-132-convex-lattice/eleven-label-eight-path-obstruction-3103/theorem.md
[twelve]: https://github.com/blakestone-x/math/blob/162d2e61a3bfafa53eee13eb4e0fbe031f0a0827/Erdos-132-convex-lattice/selected-eight-twelve-high-scale-3185/theorem.md
[monotone]: https://github.com/blakestone-x/math/blob/273d843e0c18a95e4f6db9ab5955dead7cc7123b/Erdos-132-convex-lattice/order26-connected-monotone-transfer-3192/theorem.md
[baseline]: https://github.com/blakestone-x/math/blob/4744fd44cfe3f0d00b843439ed2b039df4e3a297/Erdos-132-convex-lattice/disconnected-actual-selected-eight-orders25-and26-3194/verify.cpp
[cut]: https://github.com/blakestone-x/math/blob/fd4d3e2229b5661b16af97ae4a07f771adb3bce5/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-cut-3226/theorem.md
[nocut]: https://github.com/blakestone-x/math/blob/0a887a1c58af9cec8fd09229eb8fde22a58a8583/Erdos-132-convex-lattice/connected-eight-nonminimum-selected-no-cut-3228/theorem.md
[pin]: https://github.com/blakestone-x/math/blob/f98711ebc03ea2d8f44dbcfc181c17bb4e34bdd3/Erdos-132-convex-lattice/connected-eight-common-minimum-pinfree-3218/theorem.md
[adj]: https://github.com/blakestone-x/math/blob/6197673589a5bb687d0d126e087521cde80cd3aa/Erdos-132-convex-lattice/connected-eight-closed-selector-band-95-100-3270/theorem.md
