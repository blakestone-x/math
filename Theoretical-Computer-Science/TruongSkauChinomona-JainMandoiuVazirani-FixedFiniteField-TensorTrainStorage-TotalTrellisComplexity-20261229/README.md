# Fixed-field tensor-train storage and total trellis complexity

Exact code-indicator TT storage from an implicit linear generator matrix, total states and total labeled edges of a minimal trellis: all three coordinate-ordering threshold problems are NP-complete for every fixed finite field, including binary, and admit no deterministic polynomial-time 2^{D^{1−ε}} approximation for any fixed ε∈(0,1) unless P=NP (D is mode/coordinate count).

The proof addresses the fixed mode-size gap of Truong–Skau–Chinomona arXiv:2612.41468v1 §3.7 and the fixed-field total-count question of Jain–Mandoiu–Vazirani (IEEE TIT, 1998). Kashyap's 2008 max-state-width hardness and graphic construction are credited; no first generic trellis complexity claim. Main new mechanism: deterministic half-block spanning inner code of O_q(t log t) length and rank amplification valid under arbitrary interleaving.

- paper.pdf, paper.tex: complete standalone proof.
- VERIFICATION.md: dual hard audit and provisional priority receipts.
- No claim about dense explicit tensors, sparse/approximate TT storage, quadratic forms, randomized approximation or merged parallel branches. This is not a full Lean-verified theorem.


- [Lean core](lean/README.md): 12 actual declarations for arbitrary interleaving, rank loss, and binary weight obstruction; separately imported and checked. The full complexity reduction remains audited prose.

- [Lean exact tensor rank scaling supplement](lean-tensor-scaling/README.md): ten additional checked declarations, full-block rank and per-group deficit; trace/code and cost complexity remain prose.
