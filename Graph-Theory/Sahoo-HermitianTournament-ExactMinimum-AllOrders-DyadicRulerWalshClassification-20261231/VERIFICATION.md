# Technical verification

31 December 2026.

## Mathematical proof

The source problem is Sahoo, arXiv:2612.48747v1, Section 6, which explicitly leaves the minimum for general order divisible by four unresolved while treating odd order, twice odd order, n=4 and n=8. The manuscript proves a complete all-order exact answer at a=b=1 and generalizes to a>=b>0.

Three separate cold mathematical checks reconstructed the full frozen proof (14,786 bytes), including the Walsh recursion, parity divisibility and forced ruler increments, strict comparison of the truncated Jacobi compressions, n=4,8,16 exceptional comparisons, and the complete equality classification. The source and historical/current priority check were performed separately. The paper credits the prior special cases and distinguishes the older ordinary skew-spectral minimization questions. The result is a largest-eigenvalue theorem, not a claim about absolute spectral radius.

## Exact and diagnostic computations

Run `python check.py` with NumPy. The checker verifies the finite template/action identities exactly through m=64, the source polynomials at n=4 and 8, 22,528 exact rational sufficient comparison inequalities for n<=4096, and exact blow-up actions for sample orders through 192. It also computes the numerical extremal eigenvalues exhaustively for orders two through six. The independent root replay passed all checks. The numerical checks illustrate the theorem; the proof does not rely on floating-point eigenvalue computations or a finite search.

See [check.log](check.log) for the full reproducible output.

## Literature screen

The direct source statement and exact prior special cases were checked. Recent and historical searches, plus the public WRS (14,045-entry) and AIRR (5,021-entry) indices and the existing research repository, returned no matching general Hermitian minimum/equality theorem. Earlier ordinary skew spectral results are distinct. Novelty is limited to the stated all-order problem and theorem range.

## Build

The six-page PDF was built twice without warnings from the provided LaTeX source using pdfLaTeX.
