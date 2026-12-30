# Verification and attribution

Proofs: independent author-side reconstruction, coordinator cold review, and independent priority/referee cold review on the frozen odd and even theorems. Exact scopes are the even-uniform weighted sampler (not mixed even ranks), the simple unweighted odd-uniform minimax on Steiner-admitting orders, and the stated odd-uniform lower bounds. The general heavy-subgraph sampling transfer is source prior.

Primary source: Aksoy, Friedman, Veldt, Young, arXiv:2610.17581v1, Sections 3.1, 3.2 and 4.1, Theorem 3.1, Theorems 4.1–4.2, Proposition 9. Direct full-text source confirms CUT+EDGE for general hypergraphs and mixed-rank barriers. Chakrabarty–Liao arXiv:2607.01216v1 Theorem 8 is prior for the parity trades and its even-rank reconstruction is credited. Keevash arXiv:1401.3665v4 Theorem 1.4 is prior for Steiner existence. The earlier deterministic parity extraction is cited immutably.

Priority screening: exact source ID/name and topic checked against current direct WRS index (14,045 entries), own papers, and targeted historical/current queries. No matching fixed odd-uniform minimax or CUT-only near-linear exact weighted even-uniform sampler located. Rank-two cut sampling, general CUT+EDGE sampling, parity-trade construction, even-rank reconstruction, and heavy-subgraph concentration are explicitly credited.

Reproduce the deterministic diagnostic with Node.js:
```
node verify.js
```
The checker enumerates binary Steiner systems and their cut profiles, complete octahedral trade cut identities, simple uniform gadget degrees, integer-weight rainbow difference masses and split identities, and exact all-coloring output probability numerators. It is a supplementary finite diagnostic, not a substitute for the general proofs.
