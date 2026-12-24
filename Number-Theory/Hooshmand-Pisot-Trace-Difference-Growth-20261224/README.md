# Exact logarithmic growth of fixed signed sums of Pisot trace sequences

**Status:** exact source passed two independent internal mathematical and source audits, including exact finite checks. Priority remains provisional, not external peer review or Lean certification.

For fixed r,s with r+s≥1, the count of distinct r-term sums minus s-term sums of an integral Pisot trace sequence lying in [−X,X] equals (log_theta X)^{r+s}/(r!s!) with an error O((1+log X)^{r+s−1}). Repetition and finite set modifications are permitted. This gives quantitative growth for every finite Fibonacci difference iterate and a corresponding result for integer powers, addressing Hooshmand’s Conjecture II and Problem 3.24 as precisely scoped in the paper. The qualitative conclusions are within earlier bounded-weight Pisot numeration theory, which is explicitly credited; the quantitative fixed-sign counting law is the focus.

[PDF](paper.pdf) | [audited LaTeX](paper.tex) | [prior-art scope](PRIOR-ART.md) | [audit 1](AUDIT-1.md) | [audit 2](AUDIT-2.md) | [checksums](SHA256SUMS)

Build with `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment.
