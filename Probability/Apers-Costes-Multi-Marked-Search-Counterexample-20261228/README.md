# Multiple-marked random-walk search: exact lower tradeoff

**Status:** internally independently audited counterexample answering Apers–Costes §7 (2026). Priority provisional. Classical setup/current-state-check/update oracle, not unrestricted label testing or quantum.

Even a positive reversible chain with uniform stationary measure and known exact marked mass and hitting time admits no uniform constant-success adaptive algorithm with simultaneous O(1) setups, O(HT) updates and O(1/π(M)) checks. A hidden full block and sparse singleton marks split the resource scales sharply. A deterministic-cap null-run coupling and truncation extend the bound to arbitrary adaptive randomized algorithms with expected budgets.

[Full proof](Proof.md) · [Audit A](Audit-A.md) · [Audit B](Audit-B.md) · [Original question](https://arxiv.org/abs/2609.18833)

[Actual finite Lean BlockSearch kernel](Formal-BlockSearch/), 49 independently replayed declarations. Adaptive proof remains prose.
