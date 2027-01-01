# Verification and scope

Frozen mathematical source: 12,594-byte A–C proof, independently reviewed by root (full pass); additional independent review pending at the time of staging.

Exact diagnostic: Python 3 execution exit 0, 1,380 signed fixtures, 166 binary multiplicity outcomes, 161 both binary, 210 zero-denominator cases. The direct coefficient method and signed lattice enumeration agree, both first and second moments agree, exact least failure search agrees with direct enumeration, and binary cutoff passes if and only if all tested further coefficients are binary. These diagnostics do not implement Barvinok's algorithm or prove its runtime; they test the reduction, not the classical dependency.

Prior check: source latest v1 directly read, source equation (1.3) and Theorem 1.1 credited; full 20,256-byte earlier same-source TeX directly read at d7f85cf00526b0d3bdfa680eb6c8b70ab8510074. Current direct category trees Number-Theory, Combinatorics, Algebra, Archive, and Algebraic-Combinatorics checked. WRS public text index 14,457 versions searched exact source ID/title/author and relevant method terms, no same new scope found; this does not establish absolute priority. Direct BGW arXiv:1608.08520v2, Theorem 1.15 Property 2, and original Barvinok counting theorem credited. Prior paper's arbitrary-height numerical-R complexity and single-variable eventual classification are not claimed again.

Local initial LaTeX attempt failed because the default TeX format creation directory is read-only; root may compile using a writable isolated format. No compilation success claimed here.

- Root full mathematical PASS, second independent pure math PASS with separate 585-fixture exact consistency check, same exact 18,022-byte manuscript final fidelity PASS. Root replayed checker.py (1,380 signed fixtures; 166 binary multiplicity, 161 both binary, 210 zero-denominator), byte-identical to checker-output.txt. This is not a Barvinok implementation or complexity benchmark. Six-page PDF twice compiled and all pages rendered. Pre-release e350fa34044847aced6f6954c9d1edb132c14117 new paths unrelated.
