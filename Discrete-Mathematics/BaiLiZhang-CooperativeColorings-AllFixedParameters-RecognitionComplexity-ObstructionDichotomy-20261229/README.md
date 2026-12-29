# Obstructions determine the complexity of cooperative coloring

For every fixed k>=3 and degree bound Delta>=2, on an admissible graph class (including forests, chordal, bipartite, planar and outerplanar graphs) cooperative-colorability recognition is universally affirmative or NP-complete. The existence of any finite bad legal tuple suffices for NP-completeness. A minimal legal bad-edge deletion gives forced-color terminals with spare degree; a 3-partite SAT wire uses component paths of at most three edges per color. Satisfiability-preserving padding yields the same dichotomy for spanning trees and connected outerplanar graphs at Delta>=3, and NP-completeness for triples of simple cycle factors of unrestricted cycle lengths.

- [Manuscript](manuscript.pdf), [TeX](manuscript.tex).
- Prior Bai–Li–Zhang [arXiv:2612.42088](https://arxiv.org/abs/2612.42088) provides the numerical obstruction and universal bounds at degrees 3 and 4, not claimed as new. Bai–Gao–Li–Zhang [arXiv:2611.34299](https://arxiv.org/abs/2611.34299) provides the bad C4-factor tuple and universal three-single-cycle result.
- Aharoni et al., EJC 27 (2020) P1.41, previously transfers forest obstructions to trees. This work preserves colorability in both directions. Adapted-coloring literature is cited.
- No claim of uniform C4-factor hardness, single-cycle hardness, numerical threshold for all Delta, or uniform parameter decision procedure.
- Two independent mathematical reviews passed. The finite forced-terminal / wire core has separately replayed Lean verification (8 declarations, 16 standard-or-fewer axiom reports). The full complexity reduction, class and padding arguments remain mathematical prose, not a fully formalized NP-completeness theorem.
