# Closed random walks on cubic graphs: exact crossover order in an explicit growing-trap family

**Status:** independently audited mathematics and primary-source scope, separate two cold audits for each exact manuscript. No external peer review or settled priority. [McKenzie–Rasmussen–Srivastava](https://arxiv.org/pdf/2007.12819) §6 and [Sauerwald–Sun–Vagnozzi](https://drops.dagstuhl.de/entities/document/10.4230/LIPIcs.ICALP.2023.103) motivate the short-time fixed-root exponent question. On this constructed family of connected simple cubic graphs, expected bridge range has sharp order max(t^(1/3), sqrt(t/D)) for t≤2^(D/10), with log(graph order) comparable to D. Lazy and admissible even nonlazy lengths. This rules out a universal power lower bound with exponent greater than 1/3, not a proof of a universal 1/3 lower bound. The matching result is restricted to this family; not a uniform expander result.

- [Upper bound construction](paper.md), [audit A](audit-a.md), [audit B](audit-b.md).
- [Exact order companion](matching.md), [audit A](matching-audit-a.md), [audit B](matching-audit-b.md).

The exact frozen proof texts retain pre-audit labels; read the linked receipts for subsequent verification. Earlier SSV irregular graphs and open-walk block estimate are credited. The latter is applied at the exact block length stated and proved in Lemma 3.3; no shorter-time claim is used. Prior search remains provisional.


[Actual cubic construction and trial-energy bounds in Lean](Formal/README.md): fresh pinned replay passed, 34 standard-only theorem checks. Full probabilistic range theorem remains in audited prose.
