# When reoptimization is close to optimal in a fixed-budget knapsack

[Read the 18-page review manuscript](knapsack.pdf) · [LaTeX](knapsack.tex) · [Bibliography](references.bib)

The manuscript joins two independently reviewed arguments. Its focus is the gap between two **expected online values** at a fixed initial budget, not a sample-path guarantee. In Part I the online gap stays bounded under explicit regularity near the moving threshold. A separate offline bound holds on the entire Arlotto–Xie 2020 typical class. Part II shows that the online gap can instead grow like $\log n$ on a subsequence within that same 2020 class, and like $\sqrt{\log n}$ even for densities asymptotic to a power. This limits a universal extension of (41), not a conjecture about an unspecified “large class.” The examples do not meet the narrower 2026 inverse-elasticity condition.

## Pinned text and diagnostic records

- [Part I, batch 1774](https://github.com/blakestone-x/math/tree/67b946e367d990eb3e4ad7edbc4bce047acf1213/Online-Subsequence-Selection/fixed-budget-knapsack-logarithmic-boundary-1774). SHA-256 of `theorem.md`: `b54e277153d5a2f193cde202fbc69167338854181e5f818aa66dd9f5b3305459`.
- [Part II, batch 1780](https://github.com/blakestone-x/math/tree/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780). SHA-256 of `theorem.md`: `8162a39bd276fd8d4dd7529b6e4bb84a0ff0e91e3b841d339fabd62caf9780c6`. SHA-256 of the separate [scope note](https://github.com/blakestone-x/math/blob/8b9ddefb2628ac2ecd43e1bd8cd50c159eb74a2d/Online-Subsequence-Selection/fixed-budget-knapsack-typical-law-counterexamples-1780/scope.md): `8e824bb6c79eca0721361ea0b6f07628f6ae8088b542ff2624fa1e0f9dfd129d`.

The numbered proof text and abstracts retain the reviewed mathematics. The conversion matched 287 and 359 mathematical groups respectively, including 31 and 45 displays, plus 19 inline groups in the scope note. For LaTeX, alignment, equation-tag placement and line breaks were adjusted; no mathematical tokens in the displayed formulas were changed. Added material consists of the overview, a table of the three examples from Part I, an illustrative drawing of Example A, links and bibliography. The parts have separate section and equation numbering.

In each pinned source directory run `python3 -IB verify.py`, compare with `replay.txt`, then run `python3 -IB independent.py` and see `independent-audit.md`. These are finite checks. Neither the scripts nor agreement among AI reviewers constitute a formal proof or external peer review. No priority claim is made.

## Rebuilding the PDF

Use a standard TeX Live installation with pdfLaTeX, BibTeX, Latin Modern, AMS, microtype, TikZ, booktabs, fancyhdr and hyperref. In this directory:

```sh
pdflatex -interaction=nonstopmode -halt-on-error knapsack.tex
bibtex knapsack
pdflatex -interaction=nonstopmode -halt-on-error knapsack.tex
pdflatex -interaction=nonstopmode -halt-on-error knapsack.tex
```

The illustration is embedded directly in the source. No network access, external images or shell escape are required. PDF timestamps, pagination and font metrics may vary by TeX installation.
## Separate sequel

[Batch 1786: a local CDF criterion](https://github.com/blakestone-x/math/blob/ad09b65294d557aa9681069308d357af08d70e7e/Online-Subsequence-Selection/fixed-budget-knapsack-cdf-energy-criterion-1786/theorem.md) gives two-sided bounds for the online gap under its own power-comparability and nondegeneracy assumptions. It is not a premise or part of this paired manuscript.
