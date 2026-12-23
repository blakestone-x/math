# Independent pattern races: arithmetic classification, Riis Q2, and rational decision

**Integrated publication manuscript.** This package consolidates three existing audited results into one paper and includes the precise supplementary dependency manifest.

- **Riis Question 1:** for the unique p_k satisfying p_k=(1−p_k)^k, strict cyclic triples exist iff k=7 or k≥15. At k=7 the two previously exhibited profile triples are the only ones, with lengths (12,18,24) and (13,19,25); there is no simple cycle through more than three distinct profiles.
- **Riis Question 2:** both p_7 and p=1/16 require unequal word lengths for strict triangles. Riis's original unequal-length examples are credited. The new p=1/16 contribution is the full equal-length exclusion, including the finite residual proof.
- **Effective rational-bias theorem:** for every fixed rational unfair bias, comparisons between distinct profiles eventually follow increasing mean order if either word is sufficiently long. An effective finite algorithm decides triangle existence with or without equality restrictions on lengths or letter counts. The bound is not generally practical and no classification of all real biases is claimed.

Primary source: [Søren Riis, *Which coins admit cyclic races?*, arXiv:2612.33153v1, §§10–11 and 14](https://arxiv.org/abs/2612.33153v1). The source proves the positive arithmetic cases, strict ordering at k=2,3,5 (cubic exclusion credited by Riis to Arihant Bansal), fair-coin exclusion, known p_7 and p=1/16 examples, and restricted exceptional classification. Its proposed quartic exclusion is explicitly credited. This work completes the remaining stated cases; it does not claim priority for prior examples, renewal methods, or original source definitions.

## Main manuscript

- [Integrated paper PDF](Riis-Q1-Q2-Rational-Decision-Integrated-Publication-Review-0128.pdf)
- [Independent integrated cold audit](Riis-Q1-Q2-Rational-Decision-Integrated-Publication-Cold-Audit-0128.md)

- [Master LaTeX](Riis-Q1-Q2-Rational-Decision-Integrated-Publication-Review-0128.tex)
- [Rational-bias proof module](riis-rational-proof.tex)
- [One-sixteenth finite proof module](riis-p16-finite-proof.tex)
- [Exact supplementary proof manifest](Riis-Integrated-Supplement-Manifest-0129.md)
- [Complete file identity list](RIIS-SUPPLEMENT-FILES-0129.tsv)

All three TeX files belong in the same directory. Compile the master twice. The arithmetic case-specific proofs and four supporting p=1/16 proofs (plus the nested one-residual dependency) are included through the exact supplementary manifest. These are necessary components of the complete result, not merely example data. The manifest gives a one-command archive of the exact repository snapshot containing all prior supporting proofs, programs and outputs, with source credits preserved.

## Verification

This is an editorial integration of previously internally audited research. The final p=1/16 checker regenerated 5,343 overlaps, 70,640 recursive nodes, 36 residual pairs, 1,980 common-parent extensions, and 594 strict corrected-rank inequalities, with a complete independent replay and supplementary independent checks. All required arithmetic finite computations were executed by the authoring lane and independently mathematically/code-logic audited; expensive entire censuses were not all independently rerun. See the exact per-packet receipts rather than assuming the same verification level for every step.

OpenAI generative-language tools materially assisted the proofs, exact program development, drafting and internal review. These are not external peer review or complete Lean formalization. Literature priority remains provisional. No external submission is asserted.

