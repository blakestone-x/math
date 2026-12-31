# Verification

## Primary literature and scope

- Grabowski–Marmo, arXiv:math/9902128v3, final problem at pp. 10–11, asks the fixed-element Filippov contraction converse for finite-dimensional spaces.
- Rotkiewicz, Acta Math. Univ. Comenianae 72 (2003), 23–44, pp. 28–29 and Theorem 1, gave the negative answer in characteristic zero. His p. 25 explicitly assumes characteristic zero. The earlier result is credited, not counted as new.
- Bier's classical integral basis, and Ducey et al. arXiv:2310.09227v2, Definitions 1.1–1.2, Theorem 1.3 and related triangularization, are explicitly credited. The proof includes the elementary integral basis argument to make the modular result self-contained.

## Analytic checks

Independent analytical review has checked the alternating defect characterization, all signs in the odd-graph reduction, the finite graded witness for arbitrary mixed fixed elements, characteristic-two alternating convention, all modular dual coefficients, and the nonzero exceptional even-arity contradiction. The positive modular dual certificate uses the affine binomial identity.

## Reproducible diagnostics

The optional checker tests a second, digit-based modular functional (via Lucas' identity), and the exceptional even-arity singular sum. Actual exact execution output:
```json
{"recurrences":10025,"singularCases":25,"result":"PASS"}
```
The digit-based certificate is an alternative to the simpler analytic functional in the paper. These finite-range checks are supplementary diagnostics, not a proof. No external peer-review or proof-assistant formalization is claimed.

Root replayed exact author 285,854 orientation terms, 10,025 modular recurrences and 25 singular sums; independent 16 matrix systems + 2570 affine λ checks; independent Python 21 matrix systems, including n=7,p=3 rank1142 and inconsistent, all pass. Three independent analytical checks passed (prior, cold, root).

Standalone 4-page PDF compiled twice and visually inspected. Prior search as of December 31, including latest 90 days (October 2–December 31) and older sources, no exact matching theorem found within the claimed new scope. External peer review and absolute priority pending.
