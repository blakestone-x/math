# Near-extremal simplicial three-manifold degrees: a bounded exceptional core

Let K be a connected closed oriented combinatorial three-manifold on 5s vertices, s≥2, mapped simplicially to the boundary of a four-simplex. At balanced order put D_s=s(2s−1). If the degree is D_s−q with 0≤q<ceil((3s−1)/2), then:

- All five colour classes have size s.
- At most 20q exceptional vertices contain every missing cross-colour edge, monochromatic edge, negative tetrahedron and degenerate tetrahedron.
- These exceptional vertices occupy at most q monochromatic components per class, because each component contributes an integer signed degree and its total local deficit is divisible by four.
- The total degenerate tetrahedron count is bounded in terms of q alone, independently of s.

For a proper colouring exactly one below the bound, the exceptional set is one vertex of each colour. Either the missing edges form a pentagon and every tetrahedron is positive, or two negative tetrahedra meet along a triangle and a single legal 2–3 bistellar move produces an all-positive map attaining the bound. This is a structural dichotomy, not an existence theorem at arbitrary s. The ten-vertex K5 and K6 examples of the source Laughing Bear–Wang are earlier examples, not new constructions.

The elementary balanced colour-class bound is not claimed as new (Wang's September 2026 preprint explicitly reports such bounds; full text unavailable in the search). The new contribution is the near-extremal bounded exceptional core, component integer deficit, and proper second-level dichotomy. No general higher-degree attainment or asymptotic formula is claimed.

- paper.tex / paper.pdf: full analytic proof.
- VERIFICATION.md: source checks, scope and independent reviews.

The argument is analytic, not dependent on finite sphere enumeration. Related prior exact small-degree companion: [immutable work on degrees 7–9](https://github.com/blakestone-x/math/tree/d54dac2a78e033bd1379699270f66b93940270f2/Topology/Kelvin-Laughing-Bear-Wang-Exact-Simplicial-Three-Sphere-Mapping-Degree-Seven-Eight-Nine-20270101).

## New companion

The [conditional companion](simple-branch-README.md) gives a divisibility law for simple-branch vertex links, a prime-case Heegaard structure, and a distinct sufficient stacked-ball transfer, with no general existence or implication claim. [PDF](simple-branch-companion.pdf) · [TeX](simple-branch-companion.tex) · [verification](simple-branch-VERIFICATION.md).

## Simplicial factorization rigidity

[New conditional result](factorization-README.md) forces any simplicial intermediate of a saturated all-positive five-color map to be saturated, constrains its class sizes and forces local index at least four for any nontrivial factorization. Iterated chain bounds follow. [PDF](factorization-paper.pdf) · [TeX](factorization-paper.tex) · [verification](factorization-VERIFICATION.md). No existence or arbitrary continuous factorization claim.

## Continuous factorization at prime local index

[The continuous companion](continuous-factorization-README.md) proves any continuous factorization through a closed oriented intermediate three-manifold is automatically an open-discrete factorization. An unbranched intermediate vertex forces trivial second factor for all s; at prime 2s−1 the only residual first factor is an ordinary cover, classified on S³ by free color-preserving automorphism subgroups. [PDF](continuous-factorization-paper.pdf) · [TeX](continuous-factorization-paper.tex) · [verification](continuous-factorization-VERIFICATION.md). No general saturation existence or composite-index rigidity claim.
