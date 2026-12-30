# Verification

Two independent analytical reviews passed on December 30, 2026. Both directly checked Nevo's Theorem 1.4 and Section 5.1 and the closed-sphere capping / antistar proof; the second independently transcribed Yang's original facets and maps and implemented a Boolean-bitmask replay. This is an internally audited result, not a report of external review or acceptance.

Exact replay:

| Retain, suppress | Tetrahedra | Boundary triangles |
|---|---:|---:|
| (1,5) | 76 | 44 |
| (10,11) | 68 | 42 |
| (2,4) | 64 | 40 |
| (13,14) | 58 | 38 |
| (8,15) | 56 | 36 |
| (8,13) | 52 | 34 |
| (1,8) | 49 | 32 |

At every step both implementations verify the edge lies on the boundary, the link identity holds in the ball, its boundary and the capped closed sphere, and the full contracted face sets equal the asserted images of the ball, boundary and capped sphere. The independent checker also verifies the apex antistar. The input ball topology is Yang's prior theorem; the contraction proof invokes Nevo only for a closed PL manifold and Newman's antistar theorem.

Final f-vector including empty face: (1,18,82,114,49). Signed certificate: 23 positive and 24 negative unit weights, total −1. All 784 facet-top intervals checked, including each empty-bottom interval; histogram 0:616, 1:164, 2:4. The independent replay performed 36,848 exact signed-support/interval tests. No optimization or rounding is required for either replay. The proof derives failure of fractional partitionability by a finite signed summation, rather than trusting an optimizer's infeasibility diagnostic.

```
python3 checker.py
node independent-checker.js
```

Both commands executed successfully. Manuscript compiled twice with PDFTeX and both pages visually inspected. No minimality or sphere counterexample claim.
