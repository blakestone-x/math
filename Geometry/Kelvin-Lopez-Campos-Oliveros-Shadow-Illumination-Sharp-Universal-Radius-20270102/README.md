# Sharp prescribed-plane illumination of constant-width shadow boundaries

**Main result.** In dimension d≥3, with width one and m=d−1, every horizontal regular-simplex ray grid illuminates a shadow when R<(1/2)sqrt(1+m^−2); every cross-polytope ray grid illuminates it when R<(1/2)sqrt(1+m^−1). Each universal-orientation threshold is sharp at its endpoint. In 3D two perpendicular X-ray lines in the prescribed plane work for every orientation except one exact tetrahedral phase, and the normal-dot margin is bounded by 3/8−R². Three directions suffice for all R≤sqrt(5)/4, and some equally spaced horizontal triple exists for radii up to an absolute positive epsilon beyond this threshold. The epsilon is not quantified in this manuscript. The strict cutoff for *every orientation* remains sharp, unlike the existence threshold.

The source is López-Campos–Oliveros, [arXiv:2612.00866v1 §6](https://arxiv.org/abs/2612.00866v1). Zhang–Wu [arXiv:2612.18165v2](https://arxiv.org/abs/2612.18165v2) already proves unrestricted four-direction illumination of the whole three-dimensional constant-width body; this is explicitly prior and not our claim. Our result concerns prescribed planar directions, sharp universal-phase guarantees, and a small-radius partial solution to the remaining three-direction criterion. It does not resolve that criterion for arbitrary radius, nor the separate Borsuk-number conjecture.

- paper.tex: complete analytical proof and citations.
- paper.pdf: compiled manuscript, when supplied by publication workflow.
- check.py: standard-library exact rational Gram verification of endpoint finite configurations; run python check.py.

The completion step is classical (Lebesgue and later surveys); addition of the inner ball forces exact circumradius without needing a separate radius-preserving completion theorem. All mathematical results are analytical for every stated dimension; finite checks are supporting diagnostics only.

Prior scope clarification: the existence and density of a good prescribed horizontal orthogonal pair already follow from Bezdek–Lángi–Naszódi–Papez, Ball-polyhedra, Corollary 11.4 and the discussion preceding Theorem 11.6 (arXiv:1110.4329v1). The present work refines the bad orientation to its exact unique tetrahedral configuration and proves a quantitative deficit, sharp all-dimensional prescribed-grid cutoffs and the three-ray existence extension.
