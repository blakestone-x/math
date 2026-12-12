# Rank 68, ordinary order 66: zero reached excess

**Theorem.** Let K be a simple connected bridgeless cubic graph of ordinary girth at least six on \(O=66\) ordinaries, with \(R=34\) distinct links subdivided once. In the zero reached-excess case the decorated graph has an acyclic matching of at least 33 edges. Separately, universal marked-cycle transfer handles positive reached excess using the [constructive rank-66 theorem](../rank-sixty-six-exact-max.md).

Use the [rank-66 O64/O66 local conventions](../rank66-o64-o66/README.md), the [rank-64 deep-dimer extensions](../rank64-o64-o66/README.md), and the [rank-60 O64/O66 ordinary macro repairs](https://github.com/blakestone-x/math/blob/a6e2bd2de504a3bbfd0fb84a1c2eb1c35ccdcc99/Line-graph-signature/rank60-o64-o66/README.md). If a marked link outside every ordinary two-cut meets a second marked link, the adjacent-mark transfer uses constructive rank 66 and restores a 33rd acyclic matching edge. Excluding this transfer gives the same local mark-packing bounds as in the preceding packets; the total number of marks never enters those structural bounds.

Choose a maximum matching with as many exposed ordinaries as possible and let \(S\) denote their independent set. In zero reached excess, deficiency \(d=t=|S|\) and all subdivision units are matched. The simple triangle-free matched-pair quotient is \(K-S\) with ordinary–ordinary matched links contracted. It has \(h=(100-t)/2\) vertices, and its induced forests lift to acyclic matchings. A feedback set in \(K-S\) projects at no greater cost, with both ends of a matched dimer counted as one. Its available feedback loss is
\[
 h-33=17-t/2,
\]
exactly as at rank 66. Deficiency parity and the \(3d\le R\) bound (or \(d\le1\) for the empty separator) give \(t=0,2,4,6,8,10\).

## Nonperfect matching: replay and ordinary repairs

The [integer ledger](zero-ledger.js) enumerates connected-component coordinates \((o,b,s)\) with sums \(66-t,3t,34\), where \(o\) is ordinary order, \(b\) the K-cut size, and \(s\) the number of units matched within the component. A component has ordinary rank \(r=1+(o-b)/2\), quotient order \(n=(o+s)/2\), and quotient size \(m=(2o+s-b)/2\). It uses exactly the inherited restrictions and quotient estimates (ordinary feedback tokens, proper Kelly–Liu, AMT, Shi–Xu, and the old literal factors through a90,a91). No new factors are used. It next estimates ordinary feedback using the rank-66 abstract Nebeský cut profiles. The ledger explores only integer component tuples and abstract inter-part cuts, not ambient graphs or marking assignments.

| t | Initial tuples | Before cotree refinement | After cotree refinement |
|---:|---:|---:|---:|
| 2 | 2,297 | 363 | 238 |
| 4 | 98,441 | 2,539 | 932 |
| 6 | 1,565,464 | 3,528 | 551 |
| 8 | 12,906,976 | 932 | 14 |
| 10 | 64,400,416 | 25 | 0 |
| **Total** | **78,973,594** | **7,387** | **1,735** |

All final numerical deficits are exactly one quotient pair. Of them, 1,717 have an ordinary feedback loss one above \(h-33\); the remaining eighteen need two ordinary savings. Those eighteen are the six permutations of
\[
 (14,2,s)+(22,2,12)+(28,2,22-s),\qquad s=2,4,6,
\]
and the separate deep-dimer repairs in the full 14- and 22-two-shores save both pairs.

For a one-saving row, an eligible whole 14/18/22/26-two-shore or 15/19-three-shore supplies its known deep-dimer saving if its ordinary half-rounded rank cap is active. Otherwise the checker picks a component whose cotree estimate is its active ordinary cap. If its actual cotree deficiency is smaller, parity saves one; if equal, a minimum-part maximizing partition is included in the recorded cut profiles. Its parts are all odd and individually upper-embeddable, for a profitable local refinement would improve the global optimum. Thus each part has the half-rounded rank feedback cap. The macro graph is simple and connected. Every generic selected profile either is a tree with an eligible deep part, or is a unicycle with fewer than three parts lacking the following property: the part has a prescribable port (six-ring, 12-four-shore, or 14/18/22-two-shore) and a distinct deep part exists. A simple cycle has at least three vertices, so a prescribed port on its cycle breaks the macro cycle within cap and the separate deep repair supplies the saving. The source outputs the 38 selected cotree profile lists with every repair.

The only specially selected rows are O66 t2:
\[
 (64,6,34),\qquad
 (52,2,24)+(12,4,10),\qquad
 (52,2,26)+(12,4,8).
\]
For the single component use the rank-60 \((64,6)\) ordinary macro argument, which does not depend on retained unit count. For each split the \((12,4)\) component has feedback cost at most three. The rank-60 \((52,2)\) cut-profile repairs are independent of its unit count except for the 26+26 case, where the unrestricted rank-64 deep26 repair applies. This resolves all rows.

## Perfect matching

There are 50 quotient pairs and the allowed loss is seventeen. The ordinary graph has rank 34. If its cotree deficiency is zero, ordinary feedback loss seventeen already suffices. Otherwise the [rank-60 perfect-matching proof](https://github.com/blakestone-x/math/blob/a6e2bd2de504a3bbfd0fb84a1c2eb1c35ccdcc99/Line-graph-signature/rank60-o64-o66/README.md#o66-perfect-matching) has precisely the same possible maximizing profiles of three, four or five parts and the same local mark packing. Its prescribed ports and deep dimers therefore give loss at most seventeen, independent of the 34-unit total.

**Replay.** Run node zero-ledger.js and compare stdout with the ordered concatenation of [part 1](zero-replay-1.txt), [part 2](zero-replay-2.txt), and [part 3](zero-replay-3.txt). The source asserts the exact row table and four deterministic section fingerprints; the full replay gives each repair, cut profile, and strategy record.
