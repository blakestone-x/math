# Riis pattern races: live research map

Primary source: [Which coins admit cyclic races? §14, Seven questions about one coin](https://arxiv.org/html/2612.33153v1#S14). This map separates source results, verified internal research and still open questions. Last updated December 23, 2026 UTC.

| Question | Current mathematical status | Proofs |
|---|---|---|
| 1. Arithmetic coins | **Complete:** strict cycles iff k=7 or k≥15, and exactly the two exceptional p7 triples. Earlier positives and exclusions credited to Riis and Bansal. | [Classification](../Riis-All-Arithmetic-Coins-Classification-0017/README.md) |
| 2. Bias requiring unequal lengths | **Complete:** p7 and p=1/16, both exclude every equal-length triangle. Riis's unequal-length witnesses credited. | [p7](../Riis-Seventh-Arithmetic-Coin-Full-Classification-0003/README.md) · [p=1/16](../Riis-One-Sixteenth-Full-Q2-0119/README.md) |
| 3. Initial interval and equality of bias sets | **Partial:** every bias through 0.1054198 admits a triangle; the first gap cited in the source is closed. Exact endpoint, initial equal-length interval and equality of bias sets remain open. | [First gap proof](../Riis-First-Cycling-Bias-Gap-Closed-0131/README.md) |
| 4. Minimum common length | **All explicit subquestions addressed:** N7=36 exactly; positive linear lower bound is false, and superpolylogarithmic sublinear gains improve the coefficient-three upper bound. Exact general growth remains open. | [Sublinear](../Riis-Common-Length-Sublinear-Thresholds-2121/README.md) · [Stronger](../Riis-Multilayer-Common-Length-Superpolylogarithmic-Gains-2125/README.md) · [Exact N7=36](../Riis-Seven-Profile-Exact-Minimum-36-0141/README.md) |
| 5. Tournament universality | **Partial:** regular-five challenge solved, all odd cyclic tournaments, 55/56 six-player and 414/456 seven-player types via a strict-limit model. Full universality remains open. | [Regular-five](../Riis-Regular-Five-and-Minimum-Five-Cycle-2106/README.md) · [Strict limit](../Riis-One-One-Tournaments-Strict-Limit-Order7-0033/README.md) |
| 6. Counts and margins | **Partial:** arbitrary-border n^5 log n scale refuted by superpolylogarithmically larger lower bound; polynomial margins established at all sufficiently large common lengths for any fixed cycle size. Exact growth and optimal margins remain open. | [Counts](../Riis-Arbitrary-Border-Cycle-Count-2208/README.md) · [Margins](../Riis-Polynomial-Margins-All-Fixed-Cycle-Sizes-2206/README.md) |
| 7. Isolated triangle-free bias | **Open:** all rational unfair biases have a finite decision procedure; no isolated bias established or excluded in general. | [General rational decision theorem](../Riis-All-Rational-Global-Effective-Decision-0103/README.md) |

**Verification:** Proof packages are internally independently audited as stated; external peer review and priority remain provisional. Formalized components are stated separately and do not imply complete Lean proofs of all classifications.

