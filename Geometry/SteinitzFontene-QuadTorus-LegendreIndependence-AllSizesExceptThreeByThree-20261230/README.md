# Legendre independence on quadrilateral tori

**Exact answer to item 19, part 1** of [*Forgotten open questions II*, Hexagon2612.08091v1](https://hexagonmath.org/pdf/2612.08091v1), motivated by Steinitz (1922) and Fontené (1904). For all p,q≥3 except the known 3×3 generic closure exception, there is an embedded p×q quadrilateral torus with strictly convex planar faces, distinct adjacent face planes, and full pq-row rank of the vertex-coordinate planarity Jacobian. This replaces the collection's finite numerical evidence by an all-orders theorem.

The proof constructs an exact rational 3×4 base family using perspective triangular rings, certifies a nonzero Jacobian minor (determinant 641 modulo 1009), and performs inductive rank-preserving band insertion. An implicit-function argument breaks all newly flat seams, enabling insertion in either direction while maintaining nonoverlap, strict convexity and full rank.

- [Standalone PDF](manuscript.pdf)
- [LaTeX source](manuscript.tex)
- [Exact base checker](verify.py), runnable with standard Python 3 (`python verify.py`)
- [Checker output](verify.log)
- [Verification and scope](VERIFICATION.md)

The known Fontené 3×3 closure and Steinitz's differential criterion are credited. The theorem establishes existence and a nonempty relatively Zariski-open full-rank locus, not density on every irreducible component or the arbitrary higher-genus classification in part 2. AI-assisted proof development; independent internal audits and exact finite arithmetic, not external review or full formal verification.
