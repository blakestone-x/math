# Generalized Pólya queues: exact rare-service moment and stability phase

**Status:** complete scoped mean and all-positive-moment asymptotics and rare backlog tail; two independent hard mathematical audits of each. [Actual finite reflection, fluid and integral core Lean-verified](Lean/RareQueue/README.md). Stochastic conditional Poisson and regularly varying limits remain prose. External review and priority provisional.

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Audit](AUDIT.md)

Independent generalized Pólya arrivals and potential services are conditioned Gamma Cox clocks; for regularly varying faster service S than arrival A, r=A/S→0, the queue tends to zero in probability but can have diverging mean or higher moments due to rare low-service gamma rates. Exact rare term C_p A^p r^s and, when s>1, microscopic term D r with remainder little-o of their sum; all moment-stability thresholds and rare scaled-backlog tail law follow. Source same-parameter Setup III yields the golden-ratio conjugate threshold for mean stability. Includes specified conditional overloaded/equal-index phases; no arbitrary service discipline or general correlated clocks. Peña–Barraza–Gambini arXiv:2612.43156v1 (IEEE2023 original), Fendick–Whitt queue and Cox representation antecedents credited; not first ordinary Pólya queue theorem.

Seven pages visually checked. SHA-256 source 1eedceb524e2e86225b2ff842824600a4568325e37ae2e40c4f3b970703aa927; PDF ab6e1bd8dead0575e33b5620557c2d0b821bac5ce4d2528b64a7d01708d74522.
