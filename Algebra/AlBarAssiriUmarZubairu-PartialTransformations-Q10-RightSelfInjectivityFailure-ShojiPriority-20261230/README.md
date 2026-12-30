# Right self-injectivity of partial transformation monoids

[Standalone proof (PDF)](manuscript.pdf) · [LaTeX](manuscript.tex) · [Verification](VERIFICATION.md).

**Exact answer to Question 10.** With maps written on the right, the full partial transformation monoid on a set X is right self-injective if and only if |X| ≤ 1. The proof constructs a nonextendible right-act map on the rank-at-most-one right ideal; it works for finite and infinite sets. The one-point case is proved even for nonunitary acts.

Source: [Al-Bar–Assiri–Umar–Zubairu, arXiv:2612.42956v1](https://arxiv.org/abs/2612.42956), Section 5, Question 10. Important attribution: [Shoji 1983, Theorem 4.4 and Corollary 4.5](https://doi.org/10.1017/S1446788700023211) already establish left self-injectivity and the representation extension property (the source's Question 9). We do not claim those as new. The opposite-side obstruction is distinct from known absolute closure. No claim about order-preserving transformation monoids.

Two independent internal mathematical audits passed. Focused direct prior search found no exact right-side negative answer; priority remains provisional. AI-assisted, not externally peer-reviewed.


**[Full right self-injectivity iff subsingleton theorem in Lean](lean/README.md).** Actual partial maps over arbitrary sets including empty/infinite, literal right-equivariance, nonextendible rank-one right ideal, positive extension construction and arbitrary injective equivariant embedding. 23 mathematical declarations, 46 matching root source/importer reports, fresh portable local build EXIT0. No left-side claim. [Replay receipt](lean/portable-replay-receipt.txt).
