# Finite induced obstructions for bounded proper thinness of cographs

**Status:** exact source passed two independent internal mathematical audits. This is a fully credited consequence of classical WQO, not a new WQO theorem or external peer review.

Open Problem 7.2 in Rivero–Brandwein–Bonomo-Braberman arXiv:2611.23576v1 asks about finiteness and explicit description of minimal induced obstructions for fixed proper thinness in trivially perfect graphs. The finiteness clause follows from Damaschke's 1990 cograph WQO and heredity, for all hereditary subclasses of cographs. Existence of a linear-time fixed-k nonuniform recognition algorithm given the fixed list follows by cotree DP. No explicit list, computable list-size bound, uniform algorithm, or variable-k optimization is claimed.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior art](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

Build with `pdflatex -jobname=paper -interaction=nonstopmode -halt-on-error build-wrapper.tex` twice. The wrapper supplies a missing standard negated-precedence glyph and layout setting without changing audited source.
