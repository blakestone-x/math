# Petaluma random knots: nondegeneracy in every exact finite-type order and joint densities

This strengthens the [all-order Petaluma limit theorem](https://github.com/blakestone-x/math/tree/72d7f5cd7276ea7380df9430833a391a43707ada/Topology/Even-Zohar-Hass-Linial-Nowik-Petaluma-Conjecture5-All-Finite-Type-Limits-1040) (the companion addressing EHLN Conjecture 5).

For every real classical knot invariant of exact positive finite-type degree (m), its limit on (n^{-m}) scale has a nonzero Gaussian-chaos component of order (2m). The limiting law is nonconstant and has a Lebesgue density. All positive absolute moments converge, and its magnitude is typically of order (n^m), settling the **Petaluma part** of the final conjecture bullet in Even-Zohar's 2017 survey, Section 5.4.

For any finite family of positive exact-order connected-sum additive invariants with independent leading symbols within each degree, their normalized joint limit has a Lebesgue density. In particular this proves a joint density for the Casson and order-three invariant pair.

A key mechanism is the isolation of one perfect matching in the fixed star diagram by testing its height comparisons against disjoint centered mark functions. The symbol of the knot invariant becomes visible in the highest Gaussian chaos. For joint density, weighted polynomial combinations of the additive invariants retain exact order by a connected-sum singular-block argument.

## Files
- [Manuscript PDF](paper.pdf)
- [LaTeX source](paper.tex)
- [Independent mathematical audit](COLD-AUDIT.md)
- [Complementary mathematical audit](COMPLEMENTARY-AUDIT.md)
- [Literature and priority assessment](PRIOR-ART.md)
- [Checksum manifest](SHA256SUMS)

**Status and scope:** Analytical proof, independently internally audited, not external peer review or Lean formalization. Does not establish that the joint density is positive everywhere (the separate stronger conjecture in the survey), nor analogous typical-order results for the grid and random-jump models. Priority is provisional.

Primary source: [Models of random knots, arXiv:1711.10470](https://arxiv.org/abs/1711.10470), Sections 4.3 and 5.4.
