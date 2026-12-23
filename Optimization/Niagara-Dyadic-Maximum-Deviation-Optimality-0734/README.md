# Niagara dyadic maximum-deviation optimality

**Status: full 2021 published conjecture, independently internally mathematically audited.** Priority provisional; not formal Lean verification or external peer review.

For an integer target traffic partition and a budget of n longest-prefix-match TCAM rules, let E be the smallest attainable maximum absolute coordinate error. [Sadeh–Rottenstreich–Kaplan, Supplement Conjecture 1](https://arxiv.org/abs/2112.14732) asks: if 2^h ≤ E < 2^(h+1), is Niagara's n-rule truncation error strictly less than 2^(h+1)?

We prove **yes**, including the strict endpoint, zero-error case, and arbitrary ties of extrema. More strongly, Niagara uses the minimum number of rules to enter every feasible open dyadic maximum-error ball. The new rounding-coupling argument relies on the authors' prior exact total-deviation optimality theorem. Exact rational computational checks are supplementary, not premises of the proof.

It concerns the mathematical TCAM model, not physical hardware tests.

[Paper PDF](paper.pdf) · [TeX](paper.tex) · [Cold audit](AUDIT.md) · [Prior work](PRIOR-ART.md) · [Checksums](SHA256SUMS)

Reproduction: run pdflatex paper.tex twice using standard TeX Live.
