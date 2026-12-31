# Sharp asymptotic sign transition for even Catalan-triangle residues

Miana–Newton–Romero explicitly left the signs of the even-moment residues open in their December 2026 paper [arXiv:2612.48243v1](https://arxiv.org/abs/2612.48243v1).

This companion proves an asymptotic crossover when both the moment index and pole index grow. Writing s=m+1 and J=j+1, there is a unique critical ratio c* with the **rigorously certified bracket 5.58 < c* < 5.59**:

- If s/J tends to a value below c*, residues are eventually positive.
- If s/J tends to a value above c*, their signs are eventually (−1)^s.
- At the transition, even s remains positive. For odd s an explicit order-one shift, defined from the curvatures of the two contributing saddles, resolves the signs throughout the critical window except at its exact limiting cancellation value.

The proof separates a negative-real saddle from a first logarithmic-cut integral, using a hypergeometric monodromy basis to control all later cuts. It establishes a two-term uniform asymptotic near c*, not a universal finite-index cutoff. The second even family inherits the same signs.

[Manuscript PDF](paper.pdf) · [TeX](paper.tex) • [Verification](VERIFICATION.md)

Exact BigInt/rational bracket checker included. Both independent internal audits passed. The earlier companion establishes a positive near-diagonal cone and a uniform alternating far-pole regime. External refereeing and priority remain pending; no sign is asserted at the microscopic cancellation boundary.

[Earlier companion, immutable repository edition](https://github.com/blakestone-x/math/tree/0816d496e43777027084cb603da0f0358f2a4395/Combinatorics/Kelvin-Miana-Newton-Romero-Catalan-Even-Residue-Signs-20261231).

### Eventual single-switch corollary (December 31 addendum)
Combining the audited cone and crossover estimates with the source's exact nonvanishing, every sufficiently large even moment row is wholly positive. Each sufficiently large pole column has exactly one positive-to-negative switch along odd moment indices. The first negative odd index N_J satisfies c_*J+d_*−η ≤ N_J ≤ c_*J+d_*+2+η for every fixed η>0 sufficiently small and all sufficiently large J. At most one odd index remains undecided by these criteria; eventually consecutive switching indices differ by 4 or 6, with fraction of 6 steps tending to (c_*−4)/2. No effective threshold, universal small-J classification, or microscopic sign decision claimed. This is an immediate corollary of the existing results, not a new independent breakthrough.

