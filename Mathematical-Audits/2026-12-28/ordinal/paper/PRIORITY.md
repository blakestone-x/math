# Priority and adversarial review

**28 December 2026 · Screening record for the four-label manuscript**

## Assessment

The strongest candidate contribution is the **exact exchangeable maximum for the specified ordinal bisection procedure**. The argument also identifies the smallest number of labels that allows the nesting defect, demonstrates undercoverage in a fully independent example, and bounds the worst i.i.d. excess uniformly in the number of bisection steps. These statements have narrow hypotheses. They concern the leftmost rule, a particular bracket and a safe initial upper endpoint.

No matching statement or correction was located in the sources screened. This is a qualified literature assessment. Unindexed reports, other versions, private corrections and simultaneous work could change it. A search cannot certify priority. No empirical performance claim or allegation about the authors is intended.

## Primary sources and differences

| Source | Overlap and distinction |
|---|---|
| Zhang et al., [AAAI 2026, pp. 28665–28666](https://ojs.aaai.org/index.php/AAAI/article/download/40098/44059#page=4) and [preprint, Appendix A.2, Eq. (8)](https://arxiv.org/pdf/2511.16845#page=10) | The fixed-mass optimum, the stronger nesting statement, and the bisection coverage claim are distinct. Equal distance implies equal scores in Definition 1. The window retains the earliest right endpoint among shortest intervals. Equation (8) identifies that output with a maximum-mass interval at the chosen width. The four-label row in §1 separates them. |
| [xrty/OCP, pinned calibration](https://github.com/xrty/OCP/blob/676fbca8aeb7a2ede586d821eaddc687a4fa78fc/IMDB/ocp.py#L14-L28) and [interval selection](https://github.com/xrty/OCP/blob/676fbca8aeb7a2ede586d821eaddc687a4fa78fc/IMDB/ocp.py#L68-L99) | The implementation searches in the favorable direction, uses the ceiling rank and stores successful thresholds. All three features are retained in the analysis. The guarantee still fails. The paper labels are one-based and the upstream arrays are zero-based. |
| Zhang, Wang, Shi and Yan, [Beyond Unimodality](https://arxiv.org/abs/2612.20524), v1, 13 December 2026, [§§4.2 and 5.2, Appendix A](https://borowiecki.dev/pdf/2612.20524#page=5) | The closest overlap. Proposition 1 has two intervals and unique optimizers. The paper gives first inclusion, cumulative closure and split calibration. It explicitly distinguishes leftmost and highest-mass shortest choices. The one-interval equivalence requires compatible ties. We did not find a radial, one-interval refutation of the earlier lemma, a corresponding bisection coverage example or an exact risk formula there. The present counterexamples do not refute the later entry-score guarantee. |
| [Gupta, Kuchibhotla and Ramdas](https://arxiv.org/abs/1910.10562), [Sesia and Romano, Eq. (11)](https://arxiv.org/pdf/2105.08747#page=5), [Lu et al., Algorithm 1](https://arxiv.org/pdf/2207.02238#page=6), [Dey et al., Lemma 1](https://papers.nips.cc/paper/2023/file/029f699912bf3db747fe110948cc6169-Paper-Conference.pdf#page=5) | Nested-set conformal ranks, grid first inclusion, neighboring expansion and contiguous high-mass sets under unimodality have precedents. The repair applies established ideas with explicit tie, equality and endpoint conventions. |
| [Angelopoulos et al., Proposition 1](https://arxiv.org/pdf/2208.02814#page=5) and [Angelopoulos, 2026](https://arxiv.org/abs/2602.20151) | Severe failures and stability analyses for general nonmonotone losses are known. The finite-depth maximum here uses the constrained ordinal paths, an exact reference search and a matching construction. |
| [Aldirawi, Li and Guo, Theorem 1 and Proposition 1](https://arxiv.org/pdf/2604.01502) | General finite-grid nonmonotone risk control already has a sharp rate involving grid size. The present upper bound uses three one-dimensional empirical CDFs and does not grow with depth. The lower bound lives inside the same four-label family, with an almost surely covering endpoint. |
| [Earlier five-label audit in this repository](https://github.com/blakestone-x/math/tree/a3b150038657733c35d3f1aab087909cb6b741bd/Mathematical-Audits/2026-12-28/ordinal) | The failure at a 90% target, separate i.i.d. failure and fixed-depth rate were already reported here. This manuscript supersedes those examples for the four-label problem and defines a sharp maximum. The original files remain available for comparison. |

## How the search was bounded

We checked the proceedings, preprint and appendix, inspected the pinned source and compared the later LMO-CPS text. We used web and arXiv full-text search with combinations of the paper titles, authors, min-CPS, radial monotonicity, coverage, correction, erratum, counterexample, nonnested, bisection, exchangeability and nonmonotone conformal risk control. We also looked for related corrections in the public project. No systematic citation-index census was available. The literature screen is dated to this revision.

## What the six internal reviews changed

1. **Independent replay.** Reconstructed the earlier counts. Checked the revised seven-type formula against the enumerator. Clarified the special residual case when only one full group fits.
2. **Priority.** Identified the December preprint and general finite-grid bounds. Narrowed the originality claims.
3. **Correction.** Checked first-entry calibration, merge optimality and when a fallback may be wider than the pointwise optimum.
4. **Independent-sampling proof.** Found the need to justify every lower successful probe. Changing the first row to cover the entire initial miss range made the prefix argument exact.
5. **Exchangeable proof.** Challenged the count of critical probes, the all-right search, small depths and large error budgets. The final construction covers every positive depth and every allowed rank.
6. **Counterexample search and constants.** Checked probability ordering, the conditional multinomial comparison and signs in the Gaussian bounds. The final certificate uses rational arithmetic.

These were AI-assisted internal checks. No external reviewer or journal is implied. The finite tests check consequences of the proofs. They cannot establish an unbounded theorem.

## Open questions

The sharp i.i.d. constant remains unknown. So do the analogous finite-depth maxima for more labels and other brackets. A practical comparison on independent benchmark data would require its own protocol. No such comparison is part of the current evidence.
