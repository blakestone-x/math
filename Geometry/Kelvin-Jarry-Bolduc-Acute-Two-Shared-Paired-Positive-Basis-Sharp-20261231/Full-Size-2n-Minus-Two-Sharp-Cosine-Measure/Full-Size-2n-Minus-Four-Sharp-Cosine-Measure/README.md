# Optimal positive bases of size 2n−4

All author exact certificates and independent analytical and terminal replay checks are complete. The result is:

For every n≥8, a positive basis of 2n−4 unit directions in Rⁿ has cosine measure at most 1/√(n+8), with equality exactly for four regular planar triangles and n−8 antipodal pairs in mutually perpendicular subspaces. More generally, for any near-maximal deficit k≥t=n−k whose normalized Gale parameters satisfy 2e+r≤4, the balanced bound is sharp (all residual multiplicities allowed). The e=0,r≤4 group-baseline inequality is stronger.

The final cut branch uses five exact runnable phase/LP scripts: compact axial confinement, maximum-sum band, unique extra cutter, 27 unsafe-pair masks, and an alternate exact safe-complement mask6 checker. A centered pair-supported probability law and exact rational dual evaluation make the proof computer-assisted rather than empirical. All three compact structural reductions and all 27 mask branches have terminal exact author results (2167 distinct mask-tree nodes, 570 bare LP, 27 exact range, 500 repaired-law leaves, zero unresolved/pending). Independent analytical reviews and exact terminal replays of all 27 masks reproduce every count.

Primary [Hare–Jarry-Bolduc–Planiden](https://arxiv.org/abs/2112.08212) conjecture, [Jarry-Bolduc arXiv:2612.30920v1](https://arxiv.org/abs/2612.30920v1), Conjecture 2.6. Prior Schejter and Liu cover n=8 by the divisible equality theorem (and n=5–7 are prior by smaller covering cases). The additional unconditional n≥9 positive-basis family is the new scope. Not a general arbitrary spherical-covering theorem, and not a resolution of all positive-basis sizes.

Prior canonical and all residual structural proofs are pinned in the manuscript's bibliography. See proof manuscript and VERIFICATION for exact artifact hashes, commands and terminal counts. Internal independent reviews are not peer-review or proof-assistant formalization.

[Manuscript PDF](paper.pdf) · [LaTeX manuscript](paper.tex) · [Verification record](VERIFICATION.md) · [Machine-readable terminal results](terminal-replay.json) · [Reproduction driver](replay_all.py)
