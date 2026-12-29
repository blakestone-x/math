# Spatial bike-sharing stationary convergence and aged-transit law

**Status:** Complete source-specific stationary convergence proof; two independent internal mathematical audits. Prior-derived application with additional geometric and age-law verification, not a new general equivalence-of-ensembles theorem. Not externally peer-reviewed or fully Lean-formalized.

[Manuscript PDF](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Audit](AUDIT.md)

This addresses the first of Mohamed arXiv:2612.42917v1 §9's two questions: finite-system stationary convergence. Under the source assumptions, we obtain the dock empirical law, arbitrary fixed tagged-dock total variation convergence, and full route destination/age empirical limit. The direct proof uses the stationary product network form, aggregate route Poisson local limit and stationary time reversal of labelled bikes.

The general Fricker–Tibi theorem (arXiv:1507.07792, Theorem 4.2) already handles bounded capacities without requiring a uniform service-rate bound; we explicitly credit it and give a source-specific verification and alternative argument. This does not claim new general ensemble equivalence or resolve the source's separate global attraction question in this document. No deployment or real-world performance claim.

Current primary, historical/24-month/90-day equivalent-term, own and live WRS checks on December 29, 2026 found no exact matching source-specific geometry/age law. Priority provisional. Compile twice using pdfLaTeX. Source SHA-256 82caaffc2189e2b0001d0b26af104578af06858c9297ca7722b24474d3c2e551; PDF 429de0dd47632b4711e932f62ac78fdc5992e5b0cc32f94650a2096da9a34974. Six pages individually visually inspected.

## Global attraction of the continuum stationary point

[Companion theorem and audit](Global-Attractivity/README.md). The separate second source question is now addressed under the source assumptions by an ordered transport and overlap argument; no uniform mixing-rate claim.
