# The largest probabilistic metric dimension of trees with fixed order and metric dimension

**A sharp stochastic upper extremum in the direction of Geneson–Lu–Worley Question 8.5.** For fixed order (n) and ordinary metric dimension d ≥ 2, this paper identifies the exact maximizing tree law under the original independent uniform sampling with replacement, and every equality case.

- If n ≥ d+4, the two active major vertices have (d) and 2 singleton terminal branches. A double broom realizes this law; other inactive branches may be present. The exact maximum is (n[H_d-d/(d+1)-(d-1)/((d+1)(d+2))]).
- If (n=d+2) or (d+3), the maximizing spider has (d) unit legs and one leg (r=n-d-1). The exact maximum is (n[H_d-1+d!r!/(d+r)!]).
- The proof establishes **stochastic dominance in discrete draw counts**, not merely mean comparison after Poissonization. Edge resolution inherits the result from the known equality of vertex and edge resolving sets on trees.

This is not the minimum theorem at fixed dimension, an extremum for every prescribed terminal partition, or a mixed-metric theorem. It refines the source's global order-only extrema.

## Materials

- [Standalone proof PDF](paper.pdf) · [Editable TeX](paper.tex)
- [Independent mathematical audit](AUDIT-1.md) · [Complementary cold audit](AUDIT-2.md)
- [Prior-art scope](PRIOR-ART.md)
- [Exact supplementary finite checker](check.js) · [Replay output](replay.txt) · [SHA-256 manifest](SHA256SUMS)

The two independent mathematical audits passed the exact source, 15,578 bytes, SHA-256 `0a6d64f8dbadf8976ded1ed30199c06a8f13fd78c5f7ef817808ca59f5fab8b4`. The no-dependency Node.js checker enumerates all 975 nonpath unlabeled trees of orders 4–12 and all 2,870,416 landmark subsets, validates the terminal-branch criterion against direct distance signatures, and compares every coefficient of the resolving profile against the fixed-parameter extremal profile, including equality. An independent audit additionally enumerated 191 nonpath trees of orders 4–10 and computed exact rational means. These finite checks supplement the proof, rather than replacing it.

Run `node check.js` and `sha256sum -c SHA256SUMS` in this directory.

Original question: [Geneson–Lu–Worley, Probabilistic metric dimension of graphs](https://arxiv.org/abs/2612.35538), Question 8.5. Earlier terminal-branch characterization, known vertex/edge equivalence, balanced spiders and global order-only extrema are explicitly credited. Priority remains provisional; no external peer review or Lean verification is asserted.
