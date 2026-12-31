# Verification

Two independent analytical reviews passed the all-field argument on 31 December 2026. They independently checked determinant, reciprocal border normalization, Schur complements, invertibility of the two triple-column matrices, zero-entry impossibility, pigeonhole argument, all six reciprocal off-diagonal entries and all characteristic/denominator branches.

An independent exhaustive finite checker enumerates normalized factors via top blocks J+uv^T and deduplicates them over each field:
- F2: 50 distinct normalized factors, 2,500 ordered pairs, zero solutions.
- F3: 339 factors, 114,921 ordered pairs, zero solutions.
- F4: 1,324 factors, 1,752,976 ordered pairs, exactly two ordered solutions.

GF(4) is represented by the polynomial x²+x+1. The checker counts normalized ordered factors only. The theorem is analytic and does not depend on finite scans. No real numerical optimization or formal proof-assistant certificate is claimed.

Direct primary source Rivin arXiv:2508.14901v1 §4.1 Theorem 4 and §4.2 Theorem 6 are credited as valid; §4.3 states numerical evidence, not a proved real theorem. Our maximum-density matrix is not the source's displayed Example 5. The generic complex rank-two Hadamard result is prior Friedenberg–Oneto–Williams arXiv:1701.03191 Table 1, Proposition 4.21 and Remark 4.22. Recent and older prior-art searches and canonical repository comparisons did not locate the precise field criterion; no absolute priority is asserted.
Integration root: refreshed primary and recent/older overlap checks; manuscript compiled twice and all rendered pages inspected. Root exact JS replay q2 2,500 ordered pairs/zero solutions; q3 114,921/zero; q4 1,752,976/two, PASS.
