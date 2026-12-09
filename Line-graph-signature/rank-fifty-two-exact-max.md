# Exact line-graph adjacency signature maximum at cyclomatic number 52

**Theorem.** Among finite connected simple graphs of cyclomatic number 52, the maximum line-graph adjacency signature is **26**. This proves the rank-52 instance of [Paone–Paone Conjecture 5.4](https://aletheia-technologies.it/research/line-graph-signature-beyond-the-2-core/reader/), not the whole conjecture.

The proof constructs 25 acyclic matching edges in every simple connected bridgeless degree-two/three unit graph of represented rank \(1+O/2+R=52\). The [structural reduction](rank52-reduction.md) handles arbitrary graph order, all bridge patterns, and nonsimple or small-ring seeds by the lower-rank inputs. The remaining lifted matching gives \(s(L(G))\le52-1-25=26\).

For a simple seed, \(R=51-O/2\) with even ordinary order 26 through 102. At order 26 the sole unmarked link rules out a sterile triangle after the portable low-girth transfers. At higher orders sterile triangles absorb at unchanged rank. The remaining high-girth rows are:

| Ordinary order | Proof |
|---|---|
| 26–46 | [Marked adjacency and the two-cut cactus](rank52-reduction.md) |
| 48, 50 | [Zero-excess cotree and ordinary feedback repairs](rank52-o48-o50/README.md) |
| 52, 54 | [Zero-excess cotree and bounded shore ledger](rank52-o52-o54/README.md) |
| 56, 58 | [Componentwise literal factor ledger](rank52-o56-o58/README.md) |
| 60–68 | [High-order literal factors 90/91](rank52-o60-o68/README.md) |
| 70–102 | [Uniform sixteen-mark bound](sixteen-mark-bound/README.md) |

The [universal marked-cycle transfer](universal-marked-cycle-transfer.md) also proves all positive-reached-excess rows. At zero excess the intermediate-order packets exhaust the remaining possibilities.

The [lower witness](rank52-witness/README.md) has 234 vertices and 285 edges. Exact rational congruence and an independently computed characteristic polynomial give inertia $(155,1,129)$, hence signature 26.
