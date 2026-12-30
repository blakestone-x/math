# Verification

The common-base rank dual and rational support construction, clipping and complement-cost formulas, determinant expansion, forced-column contraction and common minor permutation-sign cancellation, fixed-dimensional interpolation over finite fields and Q, and gap/Pareto approximation were independently checked. The prior ordinary exact and multiobjective algorithms are credited, including Narayanan–Saran–Vazirani (1994), Papadimitriou–Yannakakis (2000), Chekuri–Vondrak–Zenklusen (2010), the rank-oracle lower bound of Hörsch et al. (2024), and the discussion in Akrami–Liu–Raj–Végh, Matroids Are Equitable (2026). Current exact repository/registry and historical literature searches found no matching normalized above-optimum gap result.

Run the exact diagnostic with Python 3 standard library:

    python verify.py

The expected output is provided in verification.log. The checker constructs small independent pairs of represented matroids over fields of orders 2, 3 and 5, enumerates all common bases, constructs signed integer-weight instances with exact tight rational rank duals, checks all compressed windows, verifies the fixed determinant-product scalar under forced-column contractions, and tests exact-label three-objective Pareto witness coverage (including zero gaps). These are finite diagnostics, separate from the proofs of the algorithms.

The PDF was compiled and visually inspected. No proof is based on experimental enumeration.
