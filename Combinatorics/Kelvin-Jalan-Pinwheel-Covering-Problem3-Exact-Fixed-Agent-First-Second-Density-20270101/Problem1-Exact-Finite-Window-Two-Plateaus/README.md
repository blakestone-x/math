# Jalan Problem 1: exact finite-window density, two plateaus

For every integer N≥32, write L=2^floor(log₂N), ℓ=log₂L, and S_ℓ=sum_{j=0}^{ℓ−1}1/(2^j+1). The largest density Δ(N) of a roster unable to cover N consecutive slots is exactly

- S_ℓ for L≤N<3L/2, uniquely attained by the ruler F_ℓ;
- S_{ℓ−1}+2/(L+1) for 3L/2≤N<2L, uniquely attained by F_{ℓ−1} and two agents of period L+1.

For every positive N, the source's stability inequality Δ(N)≤α*−Φ(N) is attained **if and only if N is a power of two**, with a quantitative strict gap bound in all other cases. This answers the second part of [Jalan, arXiv:2612.45509v1, Problem 1](https://arxiv.org/html/2612.45509v1) completely and determines Δ(N) and its maximizing roster at all N≥32. An exact finite optimization reduction applies to all remaining small N; the entire small-window table is not evaluated here.

The companion builds on the [published fixed-agent Problem 3 theorem](https://github.com/blakestone-x/math/blob/a90ae8afe7362554bc91087f7caca8b1bfdc7129/Combinatorics/Kelvin-Jalan-Pinwheel-Covering-Problem3-Exact-Fixed-Agent-First-Second-Density-20270101/paper.tex), the source's classical compression and doubling tools, and AFTD's prior exact uniform density guarantee for rosters with periods at least three. The only residual finite cases needed for the all-large-window formula have window lengths at most seven; the supplied standalone exact certificate checks 632 sorted tuples with 178 failing. All prior results are credited. No claim about new critical-horizon growth, packing, external review, or absolute priority.

Read paper.pdf and run python3 checker.py for the exact finite diagnostic.
