# A finite signed kernel for extremal line-graph signature at fixed cyclomatic number

**Status:** exact theorem, two independent internal mathematical audits passed; not externally peer reviewed or Lean formalized. Priority provisional.

For a connected simple graph, let c = m - n + 1 be its cyclomatic number, and s(L(G)) be the number of positive minus negative adjacency eigenvalues of its line graph. The paper proves that for every c ≥ 2, the extremal value is attained by a simple graph on at most 31(c - 1) vertices and is computable exactly in 2^{O(c log c)} bit operations using integer matrices of order at most 5(c - 1). Arbitrary pendant forests are dominated by an attachment with at most one leaf per core vertex. This answers Paone and Paone's July 2026 fixed-parameter algorithm question (Section 9, item 8).

The conjectured formula f(c) = floor((c + 1)/2) remains open. No claim is made to compute each individual original graph's signature from the compressed representative. Previously known results and the incomplete archival search are credited in the paper and detailed prior-art note.

- [Paper (PDF)](paper.pdf)
- [Exact TeX source](paper.tex)
- [Independent mathematical audit](audit.md)
- [Second mathematical audit](audit-second.md)
- [Prior-art comparison](prior-art.md)
- [SHA-256 manifest](SHA256SUMS)

## Reproduction
Run `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in a standard TeX Live distribution containing AMS mathematics and hyperref packages. Use `sha256sum -c SHA256SUMS` to check the exact deposited files. The algorithm in the paper is specified by signed kernel enumeration and rational symmetric elimination; no computational result or certificate is a dependency of its proof.

Source exact SHA-256: `39be935e7f88b15503deea8e85181926fa4abc9030ceee3135dd6fe65b298bb6`.
