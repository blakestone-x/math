# Verification record

## Analytical reviews

All three theorem scopes passed two independent nonauthor mathematical reviews: all-parameter k=2 and n−2 convex order; all-window width-two exact polynomial; and full bivariate supermodular order. Proof review covered direct corner rules and boundaries, the smaller-trapezoid injection, Jensen hinge normalization and strictness, polynomial divisibility, complementary windows, singleton first returns and half-period orbit, exact special-orbit deficiency sums, and lower/upper orthant telescoping.

This is an analytical proof, not a computational proof or Lean formalization. Prior common marginals, full-cycle homomesy and equivariant rowmotion orbit correspondence are credited to the sources listed in the paper.

## Exact diagnostics

All counts refer to actual completed execution, not inferred test coverage.

- **Author direct antichain-recursion checker:** n=4…22, 770 parameter/window cases for all 2≤a≤b and 1≤k≤floor(n/2), 9,344,442 antichain starts across both posets, 11,201 strictly positive quotient coefficients. No negative coefficients and no zero nontrivial window quotient. Separate width-two n=4…100 sweep, 2,498 window cases and 333,292 starts, verified every coefficient of the exact polynomial identity. The width-two test overlaps the broader scan at small n.
- **Independent literal minimal-complement checker:** 66 parameter fixtures, 64,706 starts, 131 k=2/n−2 cases, 984 width-two window cases, and 1,131 positive quotient coefficients; no failures. This computes the minimal complement directly, independently of the author's corner formula implementation.
- **Independent bivariate CDF checker:** 46 fixtures, 40,926 starts, 899 threshold cells and 261 strict differences, with no failures. Fixtures and starts overlap other checks; the counts are not added as disjoint observations.

The executable JavaScript checks use exact integer counts. The broader finite scan supports but does not prove arbitrary higher-width longer-window comparisons. The width-two formula and all-parameter consecutive-pair ordering are established analytically.

## Source and priority

The question was directly checked on MathOverflow 521121, December 30, 2026, with no answer displayed at inspection. Lee's own numerical verification through n=16 and explicit orbitwise obstruction are credited. Earlier Propp–Roby homomesy and Dao et al. equivariant orbit correspondence are credited. He's November 30, 2026 WRS-P000359-v1 preprint, Theorems 1–2, is used for the trapezoid full-period sum and common down-degree distribution. Targeted recent and older prior searches found no exact preceding proof of these scoped convex/supermodular comparisons or width-two formula; this does not establish priority.

No submission, external review, acceptance or researcher contact is claimed. Typesetting source prepared; compilation is not claimed in this record.


Root repeated all three JS invocations: author 570+200=770 cases / 2,347,644+6,996,798=9,344,442 starts / 6,893+4,308=11,201 positive coefficients; separate width2 2,498 cases/333,292 starts; prior 66 fixtures/64,706 starts and CDF46 fixtures/40,926 starts, exact matching outputs. Overlap not added. Root compiled reviewed six-page PDF twice without warnings or overflow and inspected all page renders.
