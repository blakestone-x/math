# Universal Exact Matching: all-brick spectra and two-anchor colourings

This paper gives an affirmative hardness resolution (NP-complete and W[1]-hard in the requested count) of the uncoloured Universal Exact Matching question posed by Gajjala, Ray and Thilikos, *W-state graphs: Structure and Algorithms*, arXiv:2605.04855v1, Section 5, final paragraph. It is not the ordinary Exact Matching problem with given colours and an existential matching.

The theorem describes the attainable constant red counts on every simple brick as {0,…,α(G)} ∪ {m−α(G),…,m}, with 2m vertices. For the two-universal-vertex guard where deleting the anchors and any two others leaves a perfect matching, it also classifies all valid binary colourings as incidences of independent sets or their complements and characterizes constant real edge weights by vertex potentials. Hardness holds even on simple bricks with any prescribed fixed relative minimum degree less than one. The classical perfect-matching affine hull (Edmonds; Edmonds–Pulleyblank–Lovász) and the source's recognition observation are explicitly credited. A preceding theorem of Bérczi–Csaplár–Yamaguchi, arXiv:2604.20009v1, Theorem 1.6, already gives the real-weight node-induced implication for every matching-covered graph with at most one brick; this additional antecedent is credited in PRIOR-ART.md. Novelty is asserted provisionally only for the binary spectrum, binary incidence/complement structure and prescribed-count complexity. No claim is made that the full colouring classification holds on all bricks or that every graph has the brick spectrum.

- `paper.tex`: immutable, dual internally audited 18,051-byte source, SHA-256 3d78ce4b21c967d41d79cfa7176f38bd820df3be7b52a61ddfd0e6b1ff509bd2.
- `paper.pdf`: rebuilt PDF from that exact source; no source modifications.
- `AUDIT-1.md`, `AUDIT-2.md`: independent internal mathematical and primary-source audits of the exact source.
- `PRIOR-ART.md`: scope and source credit; priority remains provisional.
- `check.js`, `REPLAY.json`: fresh supplementary exact enumeration after recovery. This is not the lost original executable/checker; its different counts are expected. Run `node check.js` and compare the output with REPLAY.json. The proof is analytical and independent of the finite check.
- Build: `pdflatex -interaction=nonstopmode -halt-on-error paper.tex` twice in an initialized TeX environment; check `sha256sum -c SHA256SUMS`.

No human expert review, Lean verification, or exhaustive priority certificate has been obtained.
