# When does the smallest-fit bound miss by only a constant?

[Read the nine-page paper](width.pdf) · [LaTeX](width.tex) · [BibTeX](references.bib)

In a unit-capacity knapsack, how much does a budget enforced **in expectation** overstate what a decision maker can pack after seeing every offer? Theorem 1 gives a necessary and sufficient condition for that difference to stay bounded as the number of offers grows. It measures a drop in the inverse size-weighted distribution over a fluctuation interval. Figure 1 shows which ends of that interval count when the distribution has atoms.

- Page 2 gives the criterion, including quantitative bounds for maxima on blocks of horizons.
- Page 3 gives an equivalent test under a one-sided decay assumption. It works through uniform sizes and a family supported on the points `j^(-α)` with tail probabilities `j^(-αd)`, where boundedness holds exactly for `α ≤ 2`.
- Pages 4–8 prove the result for independent copies of a fixed packet of offers. A packet is almost surely finite, its total reward is bounded and the offers may be combined freely. Dependence inside a packet is allowed.
- Page 9 links both independent finite checks and explains what they do not prove.

The comparison is **offline**. For the uniform law the expected-budget deficit tends to 2/3, but the value of hindsight over the optimal online policy grows logarithmically. The paper cites [Gnedin, equation (25)](https://arxiv.org/pdf/2007.07850#page=11) and [the fixed-capacity expansion, equation (7)](https://github.com/blakestone-x/math/blob/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774/theorem.md) for that distinction. No online bound follows from Theorem 1 alone.

## Proof and reproducibility

This is a self-contained exposition of the [bounded-deficit criterion](https://github.com/blakestone-x/math/blob/5a2265a1cda08f019fb394219bf983ffdb1117e8/Online-Subsequence-Selection/knapsack-offline-bounded-deficit-criterion-1826/theorem.md). The [independent internal review](https://github.com/blakestone-x/math/blob/5a2265a1cda08f019fb394219bf983ffdb1117e8/Online-Subsequence-Selection/knapsack-offline-bounded-deficit-criterion-1826/audit.md) includes a separate exact calculation of the fractional optimum. From the [pinned proof directory](https://github.com/blakestone-x/math/tree/5a2265a1cda08f019fb394219bf983ffdb1117e8/Online-Subsequence-Selection/knapsack-offline-bounded-deficit-criterion-1826), run with assertions enabled:

```sh
python3 -IB verify.py | cmp - replay.txt
python3 -IB exact.py  | cmp - audit-replay.txt
```

These programs check finite identities. The asymptotic estimates are proved analytically. This AI-assisted draft makes no claim of external peer review, formal verification or priority.

## Rebuild

Use pdfLaTeX with Latin Modern, AMS packages, geometry, microtype, xcolor, fancyhdr, TikZ, booktabs and hyperref. Run from this manuscript directory:

```sh
pdflatex -interaction=nonstopmode -halt-on-error width.tex
bibtex width
pdflatex -interaction=nonstopmode -halt-on-error width.tex
pdflatex -interaction=nonstopmode -halt-on-error width.tex
```

The figure is drawn in LaTeX. No external data, shell escape or network is needed. PDF timestamps and font tools can change the byte digest.
