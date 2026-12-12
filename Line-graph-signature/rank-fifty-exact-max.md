# Exact line-graph adjacency signature maximum at cyclomatic number 50

**Theorem.** Among finite connected simple graphs of cyclomatic number 50, the maximum adjacency signature of the line graph is **25**. This proves the rank-50 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the full conjecture.

The proof supplies a 24-edge acyclic matching in every simple connected bridgeless degree-two/three unit graph of represented rank \(1+O/2+R=50\). The [structural reduction](rank50-reduction.md) uses the previously established lower-rank constructive unit bounds in the bridge, cycle, long-chain, nonsimple-seed, and small-ring cases. It gives \(s(L(G))\le50-1-24=25\) in the remaining bridge-free reduction for arbitrary original order. An even/even bridge split is also bounded at 25 by the established scalar bounds.

The simple cubic seeds have \(R=49-O/2\), with even ordinary order O from 26 through 98. Order 26 is the all-girth base after the portable small-ring transfers: its three unmarked links do not allow a sterile triangle, and at higher order any sterile triangle absorbs two ordinaries at fixed represented rank. The reduced high-girth cases are:

| Ordinary order | Proof |
|---|---|
| 26–32 | [A fully marked branch by counting unmarked endpoints](rank50-reduction.md) |
| 34, 36 | [Marked paths and cotree parity](rank50-o34-o36/README.md) |
| 38, 40 | [Zero-excess integer ledger and cotree repair](rank50-o38-o40/README.md) |
| 42, 44 | [Cactus bound and two-rank transfer](rank50-o42-o44.md) |
| 46, 48 | [Zero-excess ledger and local shore repairs](rank50-o46-o48/README.md) |
| 50, 52 | [Zero-excess ledger and perfect ordinary rank-26 repair](rank50-o50-o52/README.md) |
| 54–64 | [Literal factor repairs and high-order ledger](rank50-o54-o64/README.md) |
| 66–98 | [Uniform sixteen-mark theorem](sixteen-mark-bound/README.md) |

The [universal marked-cycle transfer](universal-marked-cycle-transfer.md) separately covers positive reached excess at every ordinary order via the rank-48 constructive input. These cases together prove the constructive and scalar upper bounds.

The [lower witness](rank50-witness/README.md) has 225 vertices and 274 edges; two independent exact calculations give inertia $(149,1,124)$, so its signature is 25.
