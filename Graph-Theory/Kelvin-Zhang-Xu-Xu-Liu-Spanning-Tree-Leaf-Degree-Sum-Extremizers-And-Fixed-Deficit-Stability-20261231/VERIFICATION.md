# Verification

## Independent proof checks

- Two independent cold reviewers reconstructed the exact equality and arbitrary-deficit stability proofs. Both returned FULL PASS.
- Checks included source Definition 2.4 and Lemma 2.5, the transfer of Claims 3.1–3.4 with the changed deficit, exact stopping inequalities and order constants, minimum leaf count, complete-core and no-quotient-leaf cases, summed degree deficiencies, edit bounds, and preservation of induced-star-freeness on completion.
- The quotient may have no leaves, so the correct bound is u ≤ k+1, not u ≤ k. The final manuscript uses the correct bound.
- The proof is analytic; no numerical search or experimental evidence is required or asserted.

## Primary sources and overlap

- Source version [arXiv:2612.48043v1](https://arxiv.org/html/2612.48043v1), Theorem 1.2, Definition 2.4, Lemma 2.5, Claims 3.1–3.4 and final degree counting (equations 23–25). No use of the source's final theorem to assume the extended threshold.
- Kyaw [DOI 10.1016/j.disc.2011.06.025](https://doi.org/10.1016/j.disc.2011.06.025), Theorem 2 and Figures 1–2 contain the (p=4) sharp example families and triple-clique shared center.
- Ozeki–Tsugaki [DOI 10.37236/11698](https://doi.org/10.37236/11698), [primary PDF](https://www.combinatorics.org/ojs/index.php/eljc/article/download/v30i4p29/pdf/), contains the earlier general clique-core examples.
- Sun–Chen–Kimura–Ozeki–Tsugaki [Discrete Math. 348, 114411 (2025)](https://www.sciencedirect.com/science/article/pii/S0012365X25000196) covers (p=5).
- Searches of current repository/index at the source gate and recent 90-day plus older literature found no exact duplicate of the general classification or arbitrary-fixed-deficit result. This is a bounded search, not a claim of absolute external priority.

## Build

The coordinator built and visually inspected the final PDF from paper.tex. With a normal TeX installation, run pdflatex paper.tex twice.
