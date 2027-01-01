# Verification record

## Scope and analytical reviews

The exact centralizer-subquotient necessity, scalar-monoid lifting, inverse Frobenius and characteristic-power partition splitting were independently reviewed with full mathematical passes (root and broad nonauthor referee). The proof covers arbitrary target matrices, including singular targets, finite fields of every prime power, unequal positive exponents, and common characteristic-power factors. Mutual commutation is essential to the general statement. The replacement of individually target-centralizing roots by a mutually commuting pair is asserted only when at least one exponent is prime to the characteristic. No unrestricted nonscalar criterion or nonscalar count theorem is claimed.

The scalar theorem is credited at the immutable canonical revision 516e1957e5216d48c57d11d6836218605f6bead8. The local scalar nilpotent lifting and Jordan p-power splitting are classical ingredients; no novelty claim is made for either separately.

## Exact reproducible diagnostics

Author run: Python 3.12.16; SymPy 1.14.0. All matrices over q=2, dimensions 1,2,3 and q=3, dimensions 1,2 are enumerated. In each field six selected exponents include characteristic-divisible cases. Independent exact computations form primary partitions from ranks of powers of irreducible polynomials in the matrix, solve field equations by polynomial arithmetic, generate the partition monoids, and compare their membership against directly enumerating invertible ordered matrix pairs. Both strict examples are checked.

Actual output: 22,104 target/exponent comparisons, 16,578 individual-centralizer comparisons in the prime-to-characteristic case, 1,100,484 ordered invertible-pair scans, and two strict examples. All passed. The finite diagnostic covers prime fields only; the analytic theorem covers all prime powers.

SHA-256:
- checker.py: 4cb60080e851ff267016eea1e9a87b88e3ecf0b9fa31f5f2e5749e02cf509ed6
- checker-output.txt: ee4e6ed477c30edff8e27fbc67cdc5f1bbcbe101a37f1970d6e7f91573a8f4c6

## Prior and canonical screening

Luo–Yang–Cao arXiv:2612.00639v1, still version 1 on the direct arXiv record, Theorems 1.1–1.2 and §5, has distinct unrestricted equal-exponent sufficiency and representation-count scope. Kishore–Vasiu–Zhan (2024) and Kishore–Mallick (2026) cover distinct matrix Waring sufficiency regimes. Kundu–Singh §2 and Lemma 10.1 (attributed to Miller) cover earlier canonical power splitting; arXiv:2607.07755v1 Theorems 1.2 and 2.1 cover prior scalar/matrix local-ring lifting, with Lemma 4.2 a related scalar zero criterion. He WRS-P003925-v1 provides prior weighted 2×2 universal coverage in a different scope. All are cited.

Direct current canonical main d536a9cef203089f87d793c1530531f732c13cf3: untruncated recursive Algebra 3483 entries, Linear-Algebra 509, Matrix-Theory 14, Group-Theory 576, Number-Theory 2873, Archive 20. No matching partition-monoid result: only the scalar predecessor plus unrelated Dixon group-word and Brosch polynomial Waring results. Current code-search source/related checks consistent. Rolling 90-day and older exact phrase searches for commuting matrix Waring over finite fields and centralizer mixed powers found no same exact criterion. Live WRS full-text corpus 14,457 PDF versions, 106,000 pages: commuting Waring and centralizer Waring both zero matches. Previous broad Waring search examined WRS-P003925 directly and found other matches unrelated polynomial forms. No universal priority guarantee or external referee acceptance is claimed.

The paper is analytical and does not claim Lean verification or computational efficiency.

Root independently reran the exact checker and obtained byte-identical output. Broad nonauthor final manuscript fidelity PASS on exact TeX SHA256 3d383a6818ff232a99ebc818cf7799ff50698617a4223e12bab80c6c40579701. Root compiled twice and visually inspected all five pages. PDF SHA256 90c34ccc8a3faa415a828fc2f68326cb95dfb79623e6f92ca15b54022f2013ad.
