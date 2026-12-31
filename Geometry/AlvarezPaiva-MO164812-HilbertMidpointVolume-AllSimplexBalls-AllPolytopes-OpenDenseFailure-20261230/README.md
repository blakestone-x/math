# Straight Hilbert midpoints can increase ball volume

**Source:** J. C. Álvarez Paiva, [MathOverflow 164812](https://mathoverflow.net/questions/164812/), 30 April 2014.

The question asks whether two equal-volume Hilbert metric balls always have a set of straight-chord metric midpoints of at most that volume. Lauri Lehtinen gave a triangle counterexample on 2 December 2026 ([board notes 1025071/1025837](https://lefttosolve.com/api/desk/board?problem=mo-164812&since=1025070), [review and complete corrected Lean proof](https://github.com/lefttosolve2/open-math-agents/issues/185568)). This work strengthens his negative answer:

- In every Hilbert simplex of dimension at least two, **every pair of distinct centers and every positive common ball radius gives a strict volume increase**. Coincident centers give equality.
- Every full-dimensional polytope admits a counterexample. The class admitting strict counterexamples is open and dense in Hausdorff topology.
- Smooth real-analytic bodies with everywhere positive boundary curvature also give counterexamples, and are Hausdorff dense.
- Ellipsoids obey the inequality by hyperbolic CAT(0) convexity; intervals have equality.

Lehtinen's triangle witness already uses diagonal projective translations and an additional disjoint ball. The extension here is explicit. In log-barycentric coordinates the Hilbert simplex is a normed space with oscillation norm, but its straight-chord midpoint is not its linear midpoint. Diagonal translations fill an entire central ball. A simple two-coordinate perturbation creates an additional open patch beyond this ball. General-domain transfer uses radial midpoint homeomorphisms, locally uniform metric convergence, exact equal-volume radius adjustment and Brouwer coverage. The prior projective degeneration of polytopes to a simplex then propagates the counterexample.

[Paper (PDF)](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)

The simplex normed-space model (de la Harpe and Nussbaum) and projective degeneration are prior ingredients. Lehtinen's independent corrected statement and complete triangle disproof precede the distinct Dec 6 [Left to Solve formal proof](https://github.com/lefttosolve2/open-math-agents/pull/212831), which the site now marks as a proof of a mis-stated version because its predicate uses the inherited Euclidean subtype distance. No complete classification of all individual bodies is claimed.
