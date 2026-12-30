# Verification

Vertex-radius theorem: two independent analytic audits checked the strengthened previous second variation, vertex derivative bounds, per-face cross-product and norm derivatives, exact Taylor remainder 67.5r³, and deficit 9r²/800. No numerical simulation is part of this proof.

Face-radius theorem: two independent analytic audits checked the exact signed endpoint and vertex-budget reduction, anchor parameters and stationarity, Hessian identities, equality geometry, and all certificate arithmetic. One independently simplified the exact scalar derivatives and block determinant symbolically. Both independently replayed the finite checker under Node; the canonical source is 6303 bytes, SHA-256 c07b7e6618b0467ce71da268cfb56c72534ac3acb6a4de588e271d5cb15ba4f0. A replay with one trailing newline gave the same output, and canonical bytes were then separately replayed.

| Radius | Nodes | Accepted leaves | Largest upper bound on negative minor |
|---|---:|---:|---:|
| 1/100 | 67 | 34 | -0.000006738155794966804 |
| 1/75 | 197 | 99 | -0.000057075447627646516 |

Both complete binary-tree identities and all terminal bounds passed. These are certified outward interval boxes, not sampled points. The results are internal proof and code audits, not external peer review or formal proof-assistant verification.

Root independently replayed published checker bytes; the output is included in `checker.log`. Manuscript compiled twice and all pages rendered and inspected. Internal checks do not constitute external peer review.
