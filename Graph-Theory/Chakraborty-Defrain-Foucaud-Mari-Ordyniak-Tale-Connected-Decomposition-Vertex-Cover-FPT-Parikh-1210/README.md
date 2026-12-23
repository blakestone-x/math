# Fixed-parameter algorithms for connected tree and path decompositions

**Status:** complete internally audited mathematical proof; no external peer review or formal proof claim. Priority remains provisional.

We answer both vertex-cover-parameter questions in Section 8 of [Chakraborty et al., arXiv:2612.31179v1](https://arxiv.org/abs/2612.31179v1) affirmatively: bag-connected and weak-connected treewidth are computable in fixed-parameter time parameterized by vertex-cover number. The same holds for both corresponding pathwidth variants, and an optimal decomposition can be constructed. This does not answer the optimum-width-only approximation question.

The proof uses a finite grammar of bounded bag templates, identity matches, edge-coverage flags, effective Parikh semilinearity and fixed-dimensional integer programming. It is constructive, with a second grammar to recover a bounded-size derivation.

- [Manuscript PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Primary literature and novelty gate](PRIOR-ART.md)
- Independent internal mathematical audits and exact SHA-256 checksums included.

Reproduce the PDF using standard TeX Live: run `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice. Verify all included files with `sha256sum -c SHA256SUMS`. The proof is theoretical; no Lean verification or computational performance benchmark is claimed.
