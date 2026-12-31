# Verification

Author proof independently reconstructed by the root and three nonauthor cold reviewers (FULL PASS, including arbitrary fields and zero-sigma recursion). Critical proof checks: iterative pivot substitution, costs of local bad singletons, exact reverse reconstruction for equality, factorization-independent canonical pairing, scalar multi-affine dichotomy over finite fields including F2, recursive independent digit distributions and σ_r=0.

Exact checker actual output:
- 300 generator cases
- 45 independent full leaf-shift minimizations
- 900 recursive rank checks, including 173 σ=0
- 136857 exact constructive rank-decomposition entries

An independent reviewer additionally exhaustively computed exact CP rank by BFS over the full ambient tensors with every nonzero rank-one atom as a generator. 338593 ambient states across five small F2/F3 shapes, 11347 forest tensors, 190389 endpoint-distribution records, zero mismatches. Run independent-rank-bfs.js with Node; actual stdout independent-rank-bfs.out.

A third cold reviewer independently replayed full binary exact rank BFS for D=2,3,4 and verified 1344 forest profiles. Run fresh-rank-bfs.js; actual stdout fresh-rank-bfs.out.

The checker uses modular Gaussian elimination over F2, F3, F5, F7 and F11, mixed radices, dimensions 3–5 and recursion levels 1–3, including disconnected forests and singular matrices. Lower bounds are analytic proofs, not fitted CP rank estimates. No Lean formalization claimed.

Primary §7.3 Eq10 of Landsberg–Michałek explicitly gives the classical Strassen two-pair rank; no novelty claim for that special case. Contemporary and older searches found no exact forest pair-support recursive formula but do not prove absolute priority.

Coordinator independently replayed all three exact programs, outputs identical: 300 generator cases, 45 independent full leaf-shift minimizations, 900 recursive rank checks including 173 σ=0, 136,857 constructive entries; independent true CP-rank BFS with 338,593 ambient states and 11,347 forests, plus the separate 1,344 binary forest profiles. The final TeX passed exact nonauthor mathematical review, and the general ordinary CP-rank formula was reconstructed by an additional independent reviewer.
