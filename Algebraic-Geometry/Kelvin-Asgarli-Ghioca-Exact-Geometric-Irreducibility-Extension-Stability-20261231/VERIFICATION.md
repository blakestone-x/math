# Verification and provenance

## Proof scope
Analytic proof; no computational assumption. The source maximum vector dimension and base-field tests are prior. The genericity lemma works in every characteristic, with explicit q threshold; the capacity failure construction works even without genericity. The closed extension criterion is for source-size point systems in general evaluation position, the adjusted odd-degree quadrics are source point constructions, and the universal upper bound is for all good spaces of dimension N_d−N_{d−1}. Its sharpness is proven only when the least prime divisor of m exceeds n, for sufficiently large q and nonexceptional parameters.

## Independent review
Two independent cold mathematical reviews passed the full core capacity criterion, closed gcd threshold, adjusted odd-degree quadrics and universal bound/sharpness. Their exact receipts are preserved by the research coordinator:
- Formal: kelvin-audit-asgarli-ghioca-generic-galois-orbit-all-extension-capacity-formal-independent-20261231.md.
- Fresh: kelvin-audit-asgarli-ghioca-generic-galois-orbit-point-evaluation-capacity-sharp-extension-stability-fresh-independent-20261231.md.

The exact 19,043-byte author TeX passed two further independent nonauthor fidelity reviews. The coordinator directly checked the primary source, reconstructed the capacity criterion and determinant-pencil upper bound, and compiled and visually inspected the six-page PDF. Final editorial corrections clarify ambient projective dimension and the earlier reference title.

## Exact corroboration
Run `python3 checker.py`. The dependency-free integer DP enumerates degree-block compositions, truncating the absolute factor count at two, and checks all divisors of m for 2≤n≤12, 2≤d≤16. Coordinator exact Python replay, independent JavaScript replay by the author and independent fresh audit matched:
```
PASS 5832 divisor profiles; 592 reducible; 5240 stable; 29 base-bad profiles
```
The script also checks 4232 adjusted-odd-degree quadratic profiles for 2≤n≤1000, corroborated by the author with an independent direct two-block calculation. These finite checks are corroboration only.

## Primary and earlier sources
- Asgarli–Ghioca arXiv:2612.47648v1, direct HTML https://arxiv.org/html/2612.47648v1 : Theorem 1 lines50–55; Proposition 2 lines86–100; Proposition 4 lines141–145; Lemma 5 exact base tests lines158–166; Remark 6 plane cubic/quartic point-evaluation impossibilities lines167–170. The base construction has full degree m from the degree-(d−1) injective evaluation. No duplication of source dimensional maxima.
- Asgarli–Ghioca–Reichstein arXiv:2310.10361, point evaluation and Galois orbit expected dimension over fields with more than two elements, and maximal systems irreducible over the base field.
- Asgarli–Love–Yip arXiv:2501.01906v2 (Apr9 2026), expected dimension for arbitrary separable extension; direct author/title/abstract check.
- Asgarli–Ghioca arXiv:2407.18104, earlier plane cubic question.
- Menichetti finite semifield determinant norm/prime dimension results, and later Sheekey exposition (https://maths.ucd.ie/~jsheekey/thesis.pdf, Chapter4), exclude a separate novelty claim for large-field prime-dimensional quadratic classification.

Rolling 90-day and earlier targeted searches using geometric irreducibility, base extension, Frobenius orbit, point evaluation, and capacity did not locate an identical all-extension criterion or global longevity statement. The initial exact current-repository source gate was negative at commit 9d58f8065037e8f85c29771c93cf8c9c67aea3a4; neighboring Fathom smooth Bertini multibase and quadratic smoothness results are distinct. Priority checks remain provisional; no external referee acceptance is claimed.
