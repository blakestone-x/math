# The Y–strip transition for equal thirds of a rectangle

- [Ten-page review manuscript](rectangle-thirds.pdf)
- [LaTeX source](rectangle-thirds.tex) and [BibTeX references](references.bib)
- [Independently audited theorem, proof and exact guards](../three-equal-areas-all-rectangles-1593/theorem.md)

The manuscript consolidates batch 1593, with the two optimal shapes, a diagram of the transition, the prescribed-area bound, and stability. It does not assert that the general unequal-area rectangle problem is solved. It is an AI-assisted research draft for review, not a peer-reviewed paper or a claim of historical priority.

To build with TeX Live and standard LaTeX packages (including TikZ, mathpazo and microtype), run:

```sh
pdflatex -halt-on-error rectangle-thirds
bibtex rectangle-thirds
pdflatex -halt-on-error rectangle-thirds
pdflatex -halt-on-error rectangle-thirds
```

A cold rebuild matched the released PDF's extracted layout text. The separately audited proof and exact guard replay are linked above.
