# Verification

**Status:** Complete mathematical manuscript with two separate nonauthor analytic reviews of the core theorems and sparse-range companion. All passed. No external peer-review or proof-assistant certification is claimed.

The independent proof reviews checked the strict all-(p) injection removing the pendant-tree obstruction, the marked kernel admissibility rule (including loops and direct parallel-edge restrictions), finite realization threshold and exact polynomial comparisons, the corank-three coefficient bounds and equality family, and the sparse first-order minimization with all feasible orders including corank-two theta and the cubic boundary.

## Exact finite diagnostics (core corank three only)

Two separate implementations agree:
- Author: direct counting of admissible unions of two or three deleted physical edges and the induced adjacency-pair count.
- Independent checker: recursion through actual shock sets under the at-most-three-deleted-edge bound, with residual-connectivity caching.

Both tested all labelled graphs of orders four through seven with (m=n+2):

| Order | Labelled graphs | Connected | Equality |
|---:|---:|---:|---:|
| 4 | 1 | 1 | 1 |
| 5 | 120 | 120 | 30 |
| 6 | 6,435 | 6,165 | 180 |
| 7 | 293,930 | 258,125 | 1,260 |
| Total | 300,486 | 264,411 | 1,471 |

No violations of the coefficientwise comparison or equality pattern. Independent recursive checker: 16,435,147 union-limited shock-set tests and 11,915,338 cached connectivity masks. A further reviewer separately reconstructed the union-count method and reran orders four through six (6,556 graphs, 6,286 connected, 211 equality, no violations). These are overlapping graph fixtures, not additive counts.

Files: `author-checker.js` and `independent-checker.js` (run with Node.js; see each script's entry point). Finite diagnostics support the exact proof; they are not used to extrapolate the theorem. The sparse all-corank theorem is analytic and has no numerical dependency.

## Source and priority

Direct primary Pablo Romero, arXiv:2612.20479v1, Sections 2–5. Lemma 5 and the Section 4 reliability polynomial are prior; Theorem 8 covers path and cycle, and Lemmas 9–10/Theorem 11 cover theta graphs at corank two. Section 5 states the almost-regularity conjecture. Previous independent-edge reliability results by Romero and Romero–Safe and dependent-failure work by Barrera–Cancela–Moreno are acknowledged. The elementary fixed-corank kernel idea itself is not claimed as new.

Recent ninety-day and older source/title, related terminology, and proof registry checks found no matching adjacent-pair-shock results at the checked dates. Exact canonical archive comparison was also performed. This search is provisional and does not establish absolute historical priority. The manuscript is limited to the stated four claims; no unreviewed dense or near-complete graph companion is included.
