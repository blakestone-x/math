# Telephone Broadcast on all split graphs is polynomial-time solvable

An exact constructive polynomial-time algorithm for every connected split graph and every specified single originator, including the case where the originator belongs to the independent set.

This answers the single-originator split-graph question attributed to Jansen–Müller (1995), explicitly retained in [Ivanova–Haugland–Tvedt (2023)](https://doi.org/10.1111/itor.13304) and [Egami et al., MFCS 2025, §7](https://doi.org/10.4230/LIPIcs.MFCS.2025.42). It also resolves the split-graph approximation-scheme question in [Bringolf et al., 2026, §7](https://arxiv.org/html/2510.20026v2).

The proof combines leaf-load balancing with the reduced-cost structure of the optimum min-cost-flow face. In the clique-originator case, it gives an exact logarithmic formula in terms of the minimum exponential-cost star matching. For an independent-set originator, a chronological count dynamic program resolves the deadline choices consistent with the source's restricted neighborhood.

[Paper (PDF)](manuscript.pdf) · [TeX source](manuscript.tex) · [Exact diagnostic](verify.py) · [Diagnostic log](checker.log) · [Verification notes](VERIFICATION.md)
