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
