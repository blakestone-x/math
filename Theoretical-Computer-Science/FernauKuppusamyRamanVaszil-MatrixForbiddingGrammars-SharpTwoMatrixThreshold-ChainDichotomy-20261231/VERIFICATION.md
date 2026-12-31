# Technical verification and prior scope

Exact audited proof: 21,280 bytes, SHA-256 `bcb9a06edd811453fe5fe7446966eb254f12f4c440c559bf85f12eae6050b6dc`. Independently reconstructed the full target-yield interval decoration (including empty intervals), matrix prefix-count constraints, locked aggregate consumption and restoration, hierarchical inhibitors, two-counter output generator and unique shared request/dispatch protocol. All three independent mathematical checks passed for the exact freeze, and the final typeset proof preserves its steps.

Primary source: Fernau–Kuppusamy–Raman–Vaszil [arXiv:2612.48904v1](https://arxiv.org/abs/2612.48904v1), Section 2/Table 1 (model and descriptional-complexity bounds) and Section 6 (Pareto-frontier question). This current paper explicitly records degree-one prior computational completeness with the matrix length bound two and with the nonterminal bound three, separately. Earlier 2024 and 2025 full-paper bodies were not accessible during screening; comparisons with them use their bibliographic records and the current authors' actual Table 1 and discussion.

Classical antecedents explicitly credited:
- Reinhardt, [Reachability in Petri Nets with Inhibitor Arcs](https://doi.org/10.1016/j.entcs.2008.12.042) (2008), exact reachability with one inhibitor and nested inhibitors; direct primary text.
- Akshay et al., [On Petri Nets with Hierarchical Special Arcs](https://arxiv.org/abs/1707.01157) (2017), exact hierarchical ordering condition and attribution of the reachability theorem to Reinhardt and Bonnet.
- Fernau, Freund, Oswald and Reinhardt, [Refining the nonterminal complexity of graph-controlled grammars](https://users.informatik.uni-halle.de/~ahyjb/FFOR05.pdf), closely related prior one-appearance-checked-symbol obstruction and two-symbol universality. No first claim there or on two-counter machine universality.
- Fernau–Kuppusamy–Raman [2024](https://doi.org/10.1016/j.tcs.2024.114539), generalized forbidding matrix grammars; Fernau et al. [DCFS 2025](https://doi.org/10.1007/978-3-031-97100-6_7).

Current and historical exact-scope screens and own repository/WRS/AIRR checks found no matching per-matrix chain/incomparability classification or exact joint two-conditional-rule and two-conditional-matrix threshold. The novelty scope is limited to those statements in the degree-one matrix forbidding model. No claim of an optimal number of nonterminals, a lower bound excluding length one at the joint threshold, a full five-parameter Pareto classification, or a new inhibitor-net theorem.
