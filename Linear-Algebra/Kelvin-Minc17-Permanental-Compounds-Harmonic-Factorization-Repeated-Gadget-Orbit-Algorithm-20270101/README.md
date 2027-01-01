# Compressed characteristic polynomials of permanental compounds

Exact structured progress on Minc's Problem 17 (not an unrestricted solution).

* **Class-dependent diagonal shifts.** For a matrix constant on partition blocks plus a class-scalar diagonal, an explicit Boolean-harmonic decomposition factors every permanental compound characteristic polynomial into occupancy quotients, with exact integer multiplicities. The characteristic-polynomial identity holds over every commutative ring with identity; direct sum decomposition is asserted over characteristic zero only.
* **Repeated gadgets.** For rational matrices of the form `A[(i,g),(j,h)] = B[g,h] + (i==j) D[g,h]` with fixed gadget order q and arbitrary copy count N, we compute a compressed exact characteristic polynomial using local matching polynomials, count-table orbit algebra and trace resolvent residues. Complexity is polynomial in ambient N and rational input bit lengths (not in log N for succinct input); the output factors carry binary-encoded integer multiplicities and the expanded polynomial need not be polynomial length. The same extraction applies to exchangeable rational kernels with polynomial-time orbit coefficients and a fixed local weighted alphabet.
* Prior: Minc's 1986/1987 question and companion matrices; Lavi's December 28, 2026 registry documents fixed-rank and pure block-constant algorithms; Feinsilver–McSorley (2011) derive single-class Johnson spectra; classical Schur algebra orbit basis and multiplication are credited to standard prior. No novelty claim for the single-class, unshifted block case, or orbit algebra itself. Distinct new scope includes genuinely full-rank matrices with class shifts or arbitrary repeated within-gadget corrections.

`check.py` and `gadget_check.py` (Python 3 + SymPy) compare formulas against directly enumerated permanental compounds, using exact arithmetic. See VERIFICATION.md.

