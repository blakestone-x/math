# Technical verification

- Primary source: Lin–de Wolf arXiv:2506.01903v1, Definition 1 and §7 Conjecture 1; actual PDF checked. Open Quantum Problems C24 explicitly lists the pure-state residual.
- Priority gate: actual Rødgaard December 15 manuscript, Kuprel December 25 Lean proof, own December 29 mixed-state packet (commit 4b246b3), and current/historical pure-state-specific literature and repository checks. The earlier own paper explicitly excludes pure states.
- Independent mathematical review: exact 11,669-byte base proof and 6,930-byte packed-edge/leading-coefficient extension. Root, prior and combinatorics reviewers reconstructed the pure-vector cancellation, Clifford averaging, exact pointwise bias, full-word fallback, matching packing, common dilation and universal simultaneous lower, and asymptotic compression.
- check.py uses exact integer/Fraction arithmetic for finite parity checks, disjoint parallel-edge packings, and parameter examples. These are diagnostics, not a substitute for the proof.
- Two-pass PDF compilation and page rendering completed.
