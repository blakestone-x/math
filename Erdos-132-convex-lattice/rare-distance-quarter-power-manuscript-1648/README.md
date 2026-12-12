# A quarter-power lower bound for rare planar distances

- [12-page PDF for review](paper.pdf)
- [LaTeX wrapper](paper.tex), [proof body](body.tex), and [BibTeX references](references.bib)
- [Immutable theorem, exact diagnostics, and independent internal audit](https://github.com/blakestone-x/math/commit/7337a53a1cb39e53a73d16cc73b85f332c98db3f)

AI-assisted research draft prepared for Blake Stone's review. The manuscript consolidates the complete analytic proof of batch 1640, with its cited inputs. It does not report another theorem, determine constants or resolve the all-sizes conjecture. No external peer review or claim of priority.

Build with a standard TeX Live installation including Latin Modern, AMS, geometry, hyperref and xcolor:

```sh
pdflatex -halt-on-error paper
bibtex paper
pdflatex -halt-on-error paper
pdflatex -halt-on-error paper
```

The final 12 pages were visually checked, and a clean source rebuild matched the layout-preserved text exactly.
