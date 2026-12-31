# Verification

Two independent analytical/computational reviews passed the structural theorem and finite scope. These are internal mathematical reviews, not external peer review, formal proof-assistant verification, or an external priority guarantee.

## Analytical reviews

- First independent reconstruction: verified radical quotient parametrization, positivity of all W_q, normalized Fourier scale, redundancy of q=0, support argument both at infinity and at affine Y_0=0, zero-dimensional projective complete intersection and length 2^(n−1). Separately verified distinguished coordinates/Fourier constraints and coset products at infinity, including degenerate and h=0 cases. Original elementary-two-group scope was separately credited; the exceptional degenerate C2² quotient can also be handled using fixed sum and rth power of product.
- Second cold reconstruction: independently checked both structural proofs and raw 22,560-test certificate, then extended exact checks to C2² and C2³ (5,120 more ranks). This removes reliance on the earlier elementary-two-group actual-ratio theorem for the all-orders-through-11 corollary. Verified projective dimension/height, complete-intersection scheme multiplicity, quotient algebraicity, all coset exclusions and finite-field specialization. No all-squarefree or order-12 claim.

## Exact computations

Both author checker (row elimination, explicit cosets) and alternate independent checker (gcd-step generator pairing enumeration, distinct-character filtering, bitmask cosets and incremental column-basis elimination) run in ordinary Python 3 without dependencies. The author extended checker also reproduces the new elementary-two-group rank tests. Both were rerun locally on the exact staged versions.

| Group | prime | forms | shifts | rank tests | excluded |
|---|---:|---:|---:|---:|---:|
| C4 | 41 | 2 | 6 | 16 | 2 |
| C8 | 89 | 4 | 28 | 1584 | 180 |
| C2×C4 | 41 | 4 | 28 | 1256 | 508 |
| C9 | 109 | 6 | 48 | 5736 | 360 |
| C3² | 31 | 18 | 144 | 13968 | 4320 |
| C2² | 23 | 4 | 12 | 24 | 12 |
| C2³ | 23 | 28 | 196 | 5096 | 7252 |
| Total | | 66 | 462 | 27680 | 12634 |

Every admissible matrix has full column rank. The exact modular specialization certifies the corresponding complex rank: each finite field contains a verified primitive root of the required order, with characteristic coprime to that order; any nonzero minor there is the image of a nonzero cyclotomic integer determinant. No numerical-rank tolerance is used.

## Prior and scope

- Chapdelaine [2612.46650v1](https://arxiv.org/html/2612.46650v1): Proposition 2.1, (2.9), Remark 2.2, Section 2 final question, Theorem 1.1 and Section 3, Remark 3.5 all checked. Prime nondegenerate projective argument and finite distinguished pair credited.
- Caragea–Lee–Malikiosis–Pfander [2505.24326v2](https://arxiv.org/html/2505.24326v2), Theorems 1.3–1.5, give small multipliers and prime towers; Gu–Zhou–Wang [2608.17746v1](https://arxiv.org/html/2608.17746v1), Theorem 1.1, give 70 and 143; Wang–Zhang [2608.22119v1](https://arxiv.org/html/2608.22119v1) Theorem 1.1 and Corollary 1.2 give 10p and related towers. These are inputs to the new criterion, not results claimed here.
- [2612.27187v1](https://arxiv.org/html/2612.27187v1), a December 16, 2026 counterexample at order 210, precludes claiming the principal-minor hypothesis for all squarefree orders. The relaxed homogeneous equations can have points at infinity that need not come from the true ratio variety.
- Canonical repository overlap checked at commit 310ae0a4ac9d0dcd5a6bfadcfd460118dda5c8f8: [earlier elementary-two-group classification](https://github.com/blakestone-x/math/tree/310ae0a4ac9d0dcd5a6bfadcfd460118dda5c8f8/Algebra/Kelvin-Chapdelaine-Single-Shift-Finite-Quantum-Dilogarithm-Elementary-Two-Group-Complete-Ratio-Classification-20261231) credited, no duplication of its classification claim. Rolling 90-day and older direct-source searches found no exact prior companion with these quotient and rank criteria; this is a bounded screen, not an exhaustive priority claim.

No claim of complete arbitrary-group ratio finiteness, an exact count in the shifted-rank case, general squarefree principal nonsingularity, finiteness of the unquotiented row-solution set, or classification of full pentagon solutions. Explorations at order 12 remain unresolved and are omitted from the theorem.
