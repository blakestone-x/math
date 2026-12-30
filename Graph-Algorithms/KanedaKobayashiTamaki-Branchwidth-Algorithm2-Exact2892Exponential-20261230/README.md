# Exact graph branchwidth in O(2.892^n)
[Paper](manuscript.pdf) · [TeX](manuscript.tex) · [Verification](VERIFICATION.md) · [Exact diagnostic](verify.py)

A sharp improvement of the alternative Algorithm 2 of Kaneda–Kobayashi–Tamaki (IPEC 2026.24), resolving their explicit Section 4.3 runtime conjecture below 3.265^n. The proven deterministic bound is O*((3^24·7^5)^(n/34)), hence O(2.892^n).

Uses source block and root-derivation theorems, with a sqrt(7)^n small-block stage, a Hall/complement-size subset-convolution root test, and a maximal matching/vertex cover split to improve the overall base. Graph branchwidth value only; no general hypergraph result, measured practical speedup or polynomial-space claim.

Dual independent internal mathematical reviews and exact 72 graph-width / 640 root-order checks. No external peer review or full Lean formalization. Source framework and classical fast subset convolution credited.
