# Universal microscopic extreme-transfer prefactor for particle redistribution chains

[PDF](manuscript.pdf) · [Source](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](check.py)

For every fixed positive integer m, constant bond rate r and arbitrary oriented nearest-neighbor redistribution laws q_s, with p=q_m(0)>0, the probability that all particles initially localized at zero end at sites ≥X is asymptotic to e^(−rT)(rpT)^X/X! for T=o(√X), and the logarithm has the same prefactor with error O(1+T²/X)=o(T) when 1≪T=o(X). A rigorous cluster-return renewal decomposition, including dispersed terminal configurations and overshoots, controls every higher-slack contribution. For KMP this verifies the fixed-moment microscopic Bessel heuristic of Abramchuk–Smith–Meerson arXiv:2612.37355v1 equations (48), (57) in the specified relative and log regimes, using their established exact duality. Original KMP, 2013 transport duality and 2016 asymmetric inclusion redistribution models, and classical uniformization all credited. No uniform growing-m result, full relative T=o(X), energy probability density, or general continuous-energy dual claim. Priority provisional, no external peer review.

[Lean arithmetic core](lean/README.md): 13 declarations checked for span/slack, factorial ratios and finite product defects; complete stochastic asymptotics remain audited prose.
