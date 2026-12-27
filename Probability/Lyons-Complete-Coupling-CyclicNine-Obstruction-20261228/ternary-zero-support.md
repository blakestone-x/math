# Ternary complete coupling: direct zero-minor support obstruction

Two independent mathematical/source and exact-checker audits passed ([A](ternary-zero-audit-a.md), [B](ternary-zero-audit-b.md)); priority provisional.

Companion and independent exact audit of Lyons-Determinantal-CompleteCoupling-ElementaryAbelianTernary-Exact-AllRanks-ThreeOrbit-Finite-Obstruction-Companion-20261228.md (8,462 bytes). Same source and program: Russell Lyons, Determinantal probability measures, Publ. Math. IHES 98 (2003), section 11 pp. 205–206, author PDF pp. 41–42, arXiv math/0204325. The earlier companion established the complete ternary dichotomy by three symmetry orbits; the following independent stronger support obstruction does not require symmetrization or testing any nonzero rank-three/four target masses.

**Theorem.** For every permutation of F3², either its two-mode assignment violates a zero Fourier minor, or at least four distinct rank-four input sets are mapped to zero Fourier minors. Consequently no complete coupling exists on F3², even using arbitrary probability weights. By finite abelian quotient inheritance, F3^d has a complete coupling iff d≤1, and every group with quotient F3² lacks one. For any random permutation law, the maximum total-variation error of its subset image laws from their required DPP laws, already over ranks 2 and 4, is at least 2/135. If all pair laws are exact, the rank-four maximum error is at least 2/63.

## Proof and exact finite certificate

Encode a+3b in 0,...,8. Write F[y,j]=ω^(y·j)/3, ω a primitive third root of unity. Every pair-admissible permutation obeys (i−j)·(p(i)−p(j))≠0 over F3 for all distinct inputs. Indeed determinant squared is zero if that dot product vanishes, otherwise 1/27. Normalize p(0)=0 by an output translation, preserving pair conditions and every zero-minor test because translation multiplies each Fourier column by a unit scalar. Each normalized permutation has nine translates.

For each of the 126 four-element sets J and each of the 126 four-element sets X, calculate the unnormalized determinant in the integer group ring Z[ω]/(ω³−1), whose three coefficients A,B,C are obtained from signed determinant expansion. It vanishes in the actual field Q(ω) iff A=B=C since the minimal polynomial is 1+ω+ω². No trigonometric or floating arithmetic is needed. The checker uses subset DP: initialize d[empty]=(1,0,0), let r=|M|, append an unused column c to row r, multiply coefficient polynomial by ω^(X_r·J_c) and sign (−1)^{number of already used columns greater than c}, then accumulate in d[M∪{c}]. The final three coefficients are exactly the Leibniz determinant grouped by exponent mod 3; every term represented once and with correct inversion parity.

Independently enumerate normalized permutations by assigning images in order from 0 to 8. At each extension retain each unused image satisfying every pair condition against earlier assignments. This visits every valid permutation exactly once: pair tests involve only known images and a violation cannot later be repaired. For each full permutation count distinct J with its image X yielding A=B=C. The exact executed integer results are:

| normalized pair-admissible permutations | number of zero-minor rank-four images |
|---:|---:|
| 54 | 4 |
| 12 | 18 |
| 6 | 36 |

Total 72 normalized, 648 unnormalized, zero with no rank-four violation. The independent checker is Lyons-Complete-Coupling-TernaryRankTwo-Independent-Geometry-ZeroMinor-Checker-20261228.js, 1,679 bytes, SHA-256 652576d9fa5b3456ff3aee5b1762b7ade7c5082716d868b50107bfa1aea921ed. It independently reconstructs the full zero-minor table and prefix support, not the earlier orbit table. Output {"normalizedPairSupport":72,"normalizedFullSupport":0,"hist":{"4":54,"18":12,"36":6}}. A second independent exploratory run without output normalization counted directly 486,108,54 with 4,18,36 violations.

For a random permutation, let B be number of pair inputs mapped to a forbidden pair, Z number of four-set inputs mapped to a forbidden four-set. Pointwise B+Z/4≥1. If each subset image law differs in total variation by at most ε from its determinantal law, the probabilities assigned to its entire zero-minor event are at most ε (since required measure zero). Thus EB≤36ε, EZ≤126ε, yielding ε≥1/(36+126/4)=2/135. With exact pair laws B=0 almost surely, EZ≥4, giving ε≥4/126=2/63. These are guaranteed lower bounds, not asserted optimal.

All pair laws can in fact be simultaneously exact: the earlier companion's affine-covariant permutation action proves this, and our independent unnormalized enumeration checked uniform admissible law against all 1,296 input-pair/output-pair masses (zero or 1/27) with no discrepancy. Thus the zero-support contradiction genuinely needs rank four, not just pairs.

## Source, earlier orbit proof, and priority

The earlier frozen 8,462-byte manuscript uses the same pair support and 72 normalized permutations, divides them by transformations p'(i)=s Aᵀp(Ai+t)+u into orbits of sizes 54,486,108; each complete coupling can be averaged because the determinant exponent changes only by row/column phases and complex conjugation. Its H={0,1,2} rank-three probability 1/27 forces the middle orbit, then S={0,1,3,4} rank-four expected 1/81 differs from 10/486. These are correct: tensor determinant is (ω−1)^4, norm squared 81, and H minor is Fourier3 with norm squared 27. The present proof goes further, ruling out every individual support-compatible permutation via zero minors alone, and giving explicit approximate-coupling lower bounds. Quotient inheritance uses the exact determinant lift identity with equal fiber sizes, as independently audited in the order-eight companion. Source cyclic tests through order seven are prior; neither ternary obstruction given there. Earlier source and same-session companion explicitly credited; provisional priority only. No new named problem count and no external validation claim.
