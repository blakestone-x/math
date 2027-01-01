# Dense Hsiang collinearity graphs are tripartite

This companion extends the complete regular tripartite classification of [Fox–Tkachev arXiv:2612.47001v1](https://arxiv.org/html/2612.47001v1), now without assuming tripartiteness in a high-density regime.

**Main theorem:** Every regular Hsiang PSTS with source replication r>5d, d>0, is automatically tripartite.

**Consequences:**
- The entire regular deficiency-one sector has exactly two incidence types, Grid9 and H21, with unique point-gauge signs and injective binary embeddings.
- The unmarked source Table 4 candidate (n₋₁,d)=(9,2) is impossible globally, rather than only among tripartite systems.
- A graph formulation isolates the argument for K4-free edge-regular graphs under explicit degree/common-neighbor bounds.

Proof: (T),(S) force any collinearity four-clique to extend to the forbidden Desargues subsystem; edge codegrees equal r−d. Classical Andrásfai–Erdős–Sós gives locally bipartite neighborhoods; Illingworth gives a homomorphism to the complement of C7. An exact seven-fiber common-neighbor bound eliminates target distance-three edges, leaving a triangle-free target, impossible for a block triangle. Therefore the high-density collinearity graph is 3-colorable.

The old graph theorems, Desargues obstruction, source parameter table and all individual examples are credited. The contribution is the incidence-to-graph transfer and codegree refinement, with the new global exclusions and classifications. No result is asserted at r=5d or for all lower-density parameters.

## Immutable predecessors

- [Deficiency-one numerical and tripartite classification](https://github.com/blakestone-x/math/tree/fb3ab5e4c4dcdff74e5da6adc70717eaa5112b2b/Combinatorics/Kelvin-Fox-Tkachev-Hsiang-Regular-D-One-Exclusion-Dual-Pasch-Graph-Tripartite-Classification-20270101).
- [Seven regular tripartite types and gauge rigidity](https://github.com/blakestone-x/math/tree/56ee64ede1463ce353d83658830c96e19ce6fc39/Combinatorics/Kelvin-Fox-Tkachev-Hsiang-Regular-D-One-Exclusion-Dual-Pasch-Graph-Tripartite-Classification-20270101/Complete-Regular-Tripartite-Hsiang-Seven-Types-Gauge-Rigidity).

See `paper.tex`, `paper.pdf` and `VERIFICATION.md`. The proof is analytic, not an enumeration.
