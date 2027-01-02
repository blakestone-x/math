# Verification and source scope

Date: 2 January 2027 UTC. Status: internally audited mathematical proofs; not formalized in Lean and not externally refereed.

- First independent mathematical check (Entropic worker): FULL PASS on the initial frozen PBW/moving-ray/automatic-support/adjoint-local-finiteness proof.
- Second independent mathematical check (Jordan diagnostic worker): FULL PASS on the appended 04:24/04:26 note including the primitive-center classification. Direct source checked. Editorial condition: restrictedness is a separate obstruction and does not imply adjoint-local-finiteness.
- The leading-pivot argument and arithmetic proofs were separately reconstructed by the coordinating researcher. The eventual-stratum strengthening follows by replacing the ray subalgebra with degrees divisible by r p^j0, as in the manuscript.
- Final TeX is the complete public mathematical text; source-to-publication fidelity review by the coordinating researcher is the remaining release check.
- PDF compiled twice with pdfTeX/LaTeX, all seven pages rendered and visually inspected; final TeX log has no overfull boxes or warnings. No machine proof or computational experiment is claimed.

## Primary and adjacent sources

- Joel Summerfield and Lewis Topley: [The Noetherian property for enveloping algebras in positive characteristic, arXiv:2612.05244v1](https://arxiv.org/html/2612.05244v1), 3 December 2026. Directly examined Definition 4.2, Proposition 4.3, Theorem 4.4, Lemma 4.5, Theorem 7.2 and Remark 7.3; source assumes perfect fields. The classical p-envelope, p-axis rank-nullity method and the restricted-Lie obstruction are credited.
- [Sierra–Walton, arXiv:1304.0114](https://arxiv.org/abs/1304.0114), original characteristic-zero context.
- [Khukhro, p-Automorphisms of Finite p-Groups, Chapter 7](https://doi.org/10.1017/CBO9780511526008.009), Theorem 7.1, Kreknin's cyclic-grading solvability theorem for Lie rings, no characteristic restriction.
- [Mil'ner, Irreducible representations of modular Lie algebras, Section 2](https://www.mathnet.ru/links/1f57a27925e49d940dd9d00582cf6b8c/im2089_eng.pdf#page=3), p-envelope and primitive correspondence (Lemma 1); finite-dimensional context.
- [Brown–Couto–Jahn, Section 7.1](https://doi.org/10.1017/S0017089522000052), classical finite-dimensional central p-polynomial generators and PBW free module, Jacobson attribution.
- [Milnor–Moore, Section 6](https://doi.org/10.2307/1970615) and Dwyer–Wilkerson, Astérisque 191 (1990), pp. 105–106, adjacent primitive restricted and graded Hopf structures.
- [Sierra's Madrid presentation, slide 31](https://www.maths.ed.ac.uk/~ssierra/SierraMadrid.pdf#page=31), earlier attribution to Topley (2018) for a linear-growth case. This paper deliberately does not claim priority for bounded-width or linear-growth conclusions in isolation.

Rolling 90-day and older literature search terms included Sierra–Walton, positive-characteristic Noetherian enveloping algebras, automatic support, valuation-stratified growth, p-envelope and free central primitives, and adjoint-local-finite elements. No exact aggregate moving-ray or valuation-stratified automatic-support criterion was located. Classical components and adjacent formulations are explicitly credited. Novelty is provisional, not a certification of universal literature coverage.

Repository nonduplication: on 2 January at 04:30 UTC, pinned main 071e67be6e06c4943ab33b57f7a7c1da1fa7f864, untruncated recursive Algebra tree a10e1b9b00d753aa131eb976149fc4184463bfcd (3760 entries) and Archive tree b87c1ad3de3cd5a3ccec34251b5b9c5dc3e692b9 (20 entries) returned no matching Sierra–Walton, Summerfield/Topley, Kreknin, Noetherian-envelope or central-primitive research path. Earlier full tree also checked; no overlap identified with active research lane.

## Rebuild

Run a standard LaTeX engine twice (amsmath, amssymb, amsthm). For exact content identity see SHA256SUMS.
