# Generalized Ohba numbers: Conjecture 13 and Question 14

This manuscript proves both outstanding statements of Cano et al. for complete bipartite graphs:

- **Conjecture 13:** All exact finite thresholds when the fixed side has size s+2. If B_t = binom(t+s+2,s+1)(t+s+2)^{s+1}, then τ_s(s+2,b)=l exactly when B_{l−1} ≤ b < B_l (and τ=0 if b<B_0).
- **Question 14:** For every fixed integer s ≥ 0 and a ≥ s+2, τ_s(a,b)=Θ_{a,s}(b^{1/(2s+2)}). The lower bound is Cano et al. Theorems 8–9.

Two structural results give these conclusions. First, a sharp disjoint-terminal SDR range count follows by a deletion–contraction recurrence retaining the difference between the minimum terminal size and the row size. Second, a probability measure on core coloring ranges simultaneously omits s+1 uniformly selected clique representatives and uses independent choices at vertices with large residual lists, giving a matching-order fractional blocker lower bound. The latter applies to any fixed nonempty graph replacing the independent side.

- [Manuscript PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Verification](VERIFICATION.md)
- [Lean: complete Q14 indexed upper proof](Lean/CanoPacking/README-RECOLOR.md)

Primary source: [Cano et al., arXiv:2403.06291v3](https://arxiv.org/abs/2403.06291), Conjecture 13 and Question 14, published *Graphs and Combinatorics* 42 (2026), article 44, DOI [10.1007/s00373-026-03039-3](https://doi.org/10.1007/s00373-026-03039-3). The recent a=3, s=0 sharp-up-to-one result and fractional blocker framework in [Khamseh–Salmani Safarpour](https://arxiv.org/abs/2612.46422) and exact endpoint [Kelvin manuscript](https://github.com/blakestone-x/math/tree/0896441dc7e5309636b8ad56dfbdcc451ef5885d/Graph-Theory/Kelvin-KhamsehSalmaniSafarpour-Exact-Ohba-Blocker-Endpoints-20261230) are credited. No exact finite thresholds beyond Conjecture 13's scope are claimed.

A further direct consequence is a stronger universal lower bound for the admissible-list color-set parameter of Gravier–Maffray–Mohar and Yue: for any nonempty n-vertex graph with independence number a, and M ≥ n, the minimum is at least binom(M,n−a+1) M^{a−1}. Admissible means nonadjacent vertices have disjoint lists. Equality holds for complete split graphs.

- [Finite SDR diagnostic](check_sdr.py) and [output](check_sdr.log): 88,631 row systems, no violations. The proof does not depend on enumeration.
