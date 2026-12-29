# Binary critical number from shortest odd circuits

**Status:** independent proof audits of the cross-fibre criterion, arbitrary rare-label bound and exact expectation formula; primary prior review completed. No external acceptance or definitive priority.

A nonaffine binary matroid of shortest odd circuit length r≥5 and rank defect≤2 has critical number exactly two. Across arbitrary quotient defects, rare-pair/odd-circuit labels give explicit exact expected unsafe fibre counts, and conditional expectations yield a deterministic polynomial-time certificate given certified circuit and quotient data. Applied to binary sumsets, it produces instance-specific disjoint subspace guarantees; not a globally sharp codimension-two or general Green result. Geelen's known closure/coset-fibre structure explicitly credited.

[Proof](manuscript.md) · [PDF](manuscript.pdf) · [LaTeX](manuscript.tex)

Run `python verify.py`: 2,000 exact count comparisons and 23,600 conditional branch comparisons. Separate audits checked larger exact finite families and constructed quotient maps. Analytic proof rather than finite enumeration. PDF rendered by ReportLab/Matplotlib; Pandoc standalone LaTeX not compiled in this environment.
