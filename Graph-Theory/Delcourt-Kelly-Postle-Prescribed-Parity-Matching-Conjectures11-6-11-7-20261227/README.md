# Random graphs with prescribed parity: perfect matching of mismatch vertices

**Status:** two independent mathematical/source audits PASS. [Delcourt–Kelly–Postle Conjectures 11.6–11.7](https://arxiv.org/pdf/2402.17857), printed p46, seek ordinary perfect matchings in the induced mismatch graph. For every deterministic even-weight parity prescription, the intended superlogarithmic density theorem holds except an exact near-complete obstruction; if the prescription equals the complete-graph degree parity, the failure probability is μe^-μ+o(1), μ=binom(n,2)(1−p). Literal no-upper-bound conjecture is thus false along a near-complete critical sequence. The fixed-p odd-degree case in [Glock–Kühn–Osthus Lemma3.7](https://arxiv.org/pdf/1503.00494v2) is prior and credited. No assertion of simultaneous/adversarial prescription selection or a technical induced matching. Priority provisional, no external review or accepted erratum.

[Proof](paper.md) · [Audit A](audit-a.md) · [Audit B](audit-b.md).

## Sharp sparse threshold

[Sparse-threshold companion](sparse-threshold.md) gives the exact probability of a perfect matching on the prescribed mismatch set for every p=o(1) with np→∞: exp[−(n/2)exp(−np/2)]+o(1), including the finite critical limit and lower-density isolation obstruction. The Fourier parity conditioning is relative uniformity on the appropriate balanced bipartite edge set, so it transfers the ordinary matching threshold to the parity-conditioned induced graph. Earlier ordinary random-graph threshold credited. [Cold audit A](sparse-audit-a.md), [cold audit B](sparse-audit-b.md) both PASS. Together the two manuscripts cover the diverging-mean regimes, with the stated near-complete exceptional window.


[Actual finite near-complete obstruction Lean](Formal/README.md) independently replayed: 20 standard-only checks; exact graph mismatch/cardinality and finite perfect matching construction. Stochastic results are not formalized.
