# Factorial-free pivoting under bounded interactions

A shortest improving single-variable path can be found in (O(q(Δ+1)))^ℓ times polynomial input length, for explicit finite domains of size ≤q and interaction graph maximum degree Δ. The parameter ℓ is the shortest distance to a local optimum and need not be supplied. This improves the factorial dependence in Naser's 2026 prior answer to the ITCS2026 local-pivoting question; we do not claim the first bounded-degree FPT result.

- [Proof (PDF)](manuscript.pdf)
- [TeX source](manuscript.tex)
- [Sanity checker](verify.py)
- [Verification](VERIFICATION.md)


**[Executable nearest-pivot algorithm in Lean](lean/README.md).** Exact arbitrary finite-domain local improving-path support, bounded frontier enumeration, reachability and actual deterministic shortest full move-list search without prior ℓ, 83 declarations, 166 matching root source/importer reports; independent fresh portable local build exit 0. Machine-model asymptotic runtime/PLS remain prose; no first FPT claim. [Replay](lean/portable-replay-receipt.txt).
