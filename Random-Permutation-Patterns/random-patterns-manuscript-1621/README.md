# Distinct classical patterns in a uniform random permutation

- [Seven-page review manuscript](patterns.pdf)
- [LaTeX source](patterns.tex) and [BibTeX references](references.bib)
- [Pinned theorem and verification packet](https://github.com/blakestone-x/math/tree/e8d8dad777eb1eac69571bc30386680cc2876619/Random-Permutation-Patterns/mean-variance-and-limit-law-1619)

An AI-assisted research draft prepared for Blake Stone's review. The paper addresses the normalized mean, variance, and limiting distribution of the number of distinct classical patterns in a uniformly random permutation. It is not a claim about greedy rows or a claim of priority. Independent internal mathematical review is included in the pinned proof packet; the draft has not undergone external peer review.

Build with TeX Live, TikZ, lmodern, and the usual AMS packages:

```sh
pdflatex -halt-on-error patterns
bibtex patterns
pdflatex -halt-on-error patterns
pdflatex -halt-on-error patterns
```

The frozen PDF was checked page by page and a cold source rebuild matched its extracted text with layout preserved.
