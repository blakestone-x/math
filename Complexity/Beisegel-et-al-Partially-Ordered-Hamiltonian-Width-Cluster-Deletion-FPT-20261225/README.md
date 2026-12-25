# Partially ordered Hamiltonian path and cycle: combined poset width and cluster deletion FPT

An exact FPT algorithm for partially ordered Hamiltonian paths and cycles jointly parameterized by poset width and distance to a cluster graph, including the explicitly asked combined width + distance-to-clique case. A bounded set of endpoint/gap guesses gives monotone constraints on chain ideal cuts over finite ordered domains; least fixed point propagation finds feasible path orders. Known generic min/max-closed constraint machinery and cycle-to-path endpoint reduction credited.

- [Paper PDF](paper.pdf), [final source](paper.tex), [earlier audited version](audited-v2.tex)
- [Independent audit one](audit-one.md), [audit two](audit-two.md), [exact regression checker](check.js)
- 1,000 random path and 77 cycle instances checked against exhaustive enumeration.

No claim for combined width and unrestricted treewidth, or graph-only parameters. V3 prior-only SHA256 488c2dcbd8b8a4bbd635267815e95180fadcf57b780c1f702d8296908f644e2a, v2 SHA256 163ef87f79901b9dd4189dbcd96f38607bcd25db0b02c8820725d89fc13ad74e. Separate internal mathematical audits passed, priority provisional; no external review/Lean.
