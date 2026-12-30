# Verification

Two independent nonauthor analytic reviews passed all three theorems and the bounded-block-order dynamic-programming argument.

One independently reconstructed the exact Schur converse and leaf-bag ownership proof, the hereditary class reduction, and the theta parity and fractional matching arguments. The second analytically checked all of these and retrieved the full Schubr edition 2 primary PDF, confirming that Lemma 5 is exactly the earlier rank-one sufficiency mechanism and that the global rank≤2 characterization is prior. The manuscript credits both. Neither review asserts external peer review.

## Exact finite diagnostics

Run checker.js with Node.js. Author enumeration:
- 33,868 labeled simple graphs of orders 0–6, including the empty graph.
- 17,546 qualified mixed-block graphs, 10,024 positive.
- 17,546 exact block ownership comparisons, 35,050 articulation recursion evaluations.
- Zero discrepancies between direct edge/odd-cycle covers, base-case articulation recurrence and explicit vertex ownership.

Run independent-checker.py with Python 3. Independent enumeration:
- 33,867 labeled simple graphs of orders 1–6.
- 17,545 qualified, 10,023 positive.
- Zero discrepancies between bipartite-double-cover Hall test (fractional perfect matching) and the articulation recurrence.

The overlapping finite domains are not added into a larger independent fixture count; the one-count differences arise solely from the empty graph. Neither program enumerates real matrix witnesses; the analytical Schur proof establishes that equivalence. No Lean formalization claimed. The full v1 primary and rolling recent/older prior scope checked; external priority remains provisional.