# Exact hypergraph branchwidth below four exponential
[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](verify.py)

A deterministic O*((1+2√2)^n) algorithm for arbitrary explicitly listed hypergraph branchwidth, improving the O*(4^n) result of Kaneda–Kobayashi–Tamaki (IPEC 2026.24). Base approximately 3.828427; O* hides polynomial factors in the FULL explicit input size, including potentially exponential hyperedge count. Uses new normalized incident-star states, balanced ternary root, explicit containment of residual separator hyperedges, and a two-regime exact no-rainbow omission-color test.

Separate from our stronger graph-only 2.892^n result. Not a first single-exponential hypergraph algorithm, no practical benchmarking or polynomial-space claim. Dual independent internal mathematical audits of star recurrence and sharper order test; no external peer review or full Lean formalization.
