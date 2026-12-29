# Sharp Helly witness number five for dimension-two chiral reconstructions

The first question of Werman [arXiv:2612.43391v1 §6](https://arxiv.org/abs/2612.43391) has exact N(2)=5 in its generic d=2, d+2-point image setting: whenever the source's full image family has precisely one shared Radon partition and has no common chiral reconstruction, a subfamily of at most five already fails. Five explicit integer-coordinate images attain the bound, every proper subfamily reconstructible. Four endpoint types and the shared-Radon singleton criterion provide the exact proof. This addresses the first question in dimension two, not the general-d Helly number or the already separately treated third question. Two independent internal hard audits; rolling last-90-day and live registry prior screening provisionally clear.

[PDF manuscript](manuscript.pdf) · [LaTeX source](manuscript.tex)

**Status:** internally audited mathematical proof; not external peer review or absolute priority determination.

[Lean verification of Werman’s sharp five-image finite witness and upper-five combinatorial theorem](Lean-Finite-Helly-Five/README.md). 37 actual declarations and 74 axiom reports (56 standard triplet, 18 propext-only), five mathematical modules and a separate importer in two fresh pinned independent builds. Formalizes literal five-image order/genericity, Radon sign-change/common-partition tables, exact cross ratios and mirror handedness, real exceptional-set adjacent/opposite compatibility, four-type Helly-two, finite lower witness with every proper subfamily feasible, and arbitrary finite upper-five witness selection under the source criterion. The source projective-geometric reconstruction criterion and Radon equivalence remain prose; not the full geometric theorem in Lean.
