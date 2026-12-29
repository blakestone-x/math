# Verification and literature scope

Frozen 2026-12-29. Two independent analytic audits reconstructed the weighted spanning-tree projection, Schur complement, anchor construction, orientation-extension factors, and paired minimum-counterexample restrictions. A separate exact rational audit checked 180 multigraph cores, 754 deletions, 787 leverage traces, 736 eligible determinants, 4,950 local factors, 5,145 paired scalar cases, and 11,466 paired multigraph cases. Further exact checks covered 74,682 anchor cores, 800,437 deletion checks and 100,488 local factors. These are diagnostics accompanying the analytic arguments, not exhaustive proofs of the conjecture.

Audit correction: for a path of length three and initial bundle multiplicity two, the first bundle increment has factor 343/300, rather than the uniform coarse density estimate. The final proof handles that exception explicitly. An earlier attempt to eliminate every double-series class used an incorrect orientation coefficient; it is NOT a result here. The final double-series expression uses 9A+5A′, and only the stated necessary restrictions are retained. See Sections 2 and 6.

## Prior-art gates

Initial and pre-publication search window **2026-09-30 to 2026-12-29**, with older references and alternate terms screened. Searches included Merino–Welsh, mixed series/parallel replacements, path/bundle, compressed core, independent set/vertex-cover deletion, Schur complement, leverage, weighted spanning-tree marginals, bounded shore, and minimum counterexample; arXiv, Luminary editions, Davis research log, scholarly indexes and canonical repository checked. Final search repeated December 29. Relevant sources:

- [Chen, Jin and Ma, October 20](https://arxiv.org/abs/2610.27706): paired reductions and matroid counterexamples.
- [Váli, November 11](https://arxiv.org/abs/2611.15008): sparse/dense actual-graph thresholds, not compressed-core density.
- [Chen, December 19](https://arxiv.org/abs/2612.32558): minimum degree ≥3 and quantitative degree-two loss.
- [da Fonseca and Goyal, December 23](https://arxiv.org/abs/2612.39953): all bridgeless simple graphs and full 2-subdivisions, weighted parallel-excess bound for multigraphs.
- [Schubr, December 25, LO-2026-0388 v6](https://doi.org/10.5281/zenodo.25643221): mixed long-replacement product inequalities and exact series/parallel counting; earlier short-bundle claim withdrawn/revised. [LO-2026-0646 v4](https://doi.org/10.5281/zenodo.25639039): matroids with larger series/parallel classes. Both editions were screened by the literature worker; direct final archive page retrieval was unavailable, so cited edition DOI and earlier accessible editions were retained.
- [Davis, current paired-core research](https://itsdavis.com/solved-conjectures/docs/merino-welsh-research/): necessary weighted pair marginals and cut restrictions, credited.
- [Ok, 2016](https://orbit.dtu.dk/en/publications/aspects-of-the-tutte-polynomial/), Chapter 5, establishes bounded pathwidth ≤3; Noble–Royle proved series-parallel cases. These overlap restricted subclasses and are not claimed as discoveries.

No exact earlier statement of the arbitrary-size-two mixed-core leverage deletion or linear independent-complement reduction was found in available sources. This is not a certified novelty claim. The unrestricted mixed multigraph inequality remains outside our result.

## Build

`pdflatex -interaction=nonstopmode -halt-on-error manuscript.tex` twice. Compiled and visually inspected all 13 pages; no unresolved references in second build. PDF Git blob: `5dd9aaa3a96e32861e1e6584209a19aac956280d`. The proof is internally audited, not Lean-formalized.
