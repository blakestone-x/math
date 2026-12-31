# Verification

## Independent mathematical review
- Reviewer 1 (near-term): FULL PASS, December 31, 2026. Reconstructed the local multiplication-colon exact sequence, difference of Hilbert–Samuel polynomials, dimension and generic-length associativity, global jet dimension count, effective Cartier degree, weighted descent, and rational/real nef approximation. Confirmed singular points, reducible ambient varieties, arbitrary characteristic, zero weights and empty admissible sets. Independently checked the source and finite prior searches.
- Reviewer 2 (prior recovery): FULL PASS, December 31, 2026. Independently reconstructed the same proof and scope, including the real nef limit and fixed-linear-weight normalization distinction. Independently checked the source and the recent and older literature distinction.
- The optional generalization to primary ideals and applications to fiber generation are omitted from this manuscript.

## Source and prior-art scope
The direct primary source is [Roé–Ross, arXiv:0804.1662v1](https://arxiv.org/pdf/0804.1662), p. 2, Remark 1.4, lines 52–61, with the definition on p. 1 and scheme-cycle equivalence in Remark 1.7. [Bauer et al., arXiv:0810.0728v2](https://arxiv.org/pdf/0810.0728v2), discussion following Proposition 2.1.6, repeats the single-point and multipoint questions. The source already credits Demailly for the comparison from dimension one and standard arguments at the top two dimensions. These are not asserted as new. The result compares all dimensions and fixed configurations. The stronger weighted version uses weights given by powers of a common radius vector, not the same linear weights in each dimension.

Searches included exact question/source variants, higher-dimensional Seshadri monotonicity, recent (rolling 90-day) and older literature and AI-math/proof-registry variants. The October 2026 OpenAI ordinary multipoint maximality work is distinct; maximality of all cycle constants in its restricted regime already follows from the classical dimension-one comparison. Classical Hilbert polynomials, Hilbert–Samuel multiplicities and Cartier intersections are established ingredients. Bini–Ugaglia's related Hilbert-count non-nefness approach is credited. No exact earlier solution to the full intermediate dimension comparison was located in this finite search; absolute priority is not established.

The project repository was checked at immutable commit 3c9325ec8f8c5a7ea2e3dcc277919520b0d346fa: both research index files and release index, and complete relevant Algebraic-Geometry, Geometry and Algebra path trees. No matching source or topic found.

## Reproduction
The proof is analytical; no numerical or formal proof certificate is claimed. The included LaTeX is standalone. Local build was attempted but the environment lacks the pdflatex format; a successful PDF build should be separately recorded if available. No result depends on compilation.

Root check: the exact manuscript compiled twice with pdfLaTeX, four pages, without warnings; rendered pages inspected. Both primary question statements independently checked. No Lean formalization or external review claimed.
