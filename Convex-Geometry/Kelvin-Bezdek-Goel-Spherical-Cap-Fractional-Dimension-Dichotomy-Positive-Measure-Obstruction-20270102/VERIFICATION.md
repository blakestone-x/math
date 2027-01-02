# Verification and prior-art record

## Proof checks

Two independent internal mathematical checks (cold reviewer and director) passed the frozen general analytic argument. The final manuscript uses the shorter independently reconstructed shifted angular cutoff proof as its main proof, retains the separate endpoint moment argument, and gives the complete finite discretization.

Specific checks:
- Angular wedge inequalities are precisely two great hemispheres; sum of inward unit normals is 2 sin(δ) times a unit vector, so the inradius is ≤δ. Central wedges attain δ.
- Angular projection is continuous on every fixed proper cap; radial stochastic monotonicity is pointwise from a shared tangent coordinate.
- The transformed rim density is the ordinary unit-sphere coordinate density under t=arctan(tan(a)u). Its endpoints vanish for all d≥4 and any fixed a<π/2. The cutoff P(|Z|≤b)>b/a therefore occurs.
- Continuous cover weights integrate pointwise to at least one; fractional cost has strict slack. Finite representative-cell enlargement preserves all walls and points deterministically and keeps strict cost. Rational upward rounding yields a finite integral multiple cover, not a one-fold counterexample.
- Independent moment proof: endpoint slope bound, density exponent, and Gamma integral give A_k=O(k^{−(d−1)/2})=o(1/k). The positive angular density has strict cost less than a.
- Positive-measure obstruction follows by integration for any positive Borel measure, not just rotationally invariant ones.
- Known low-dimensional cases faithfully use Goel's S³ measure and cone-cylinder projection lift to S²; hemisphere uses Bezdek–Schneider volume–inradius inequality. These are not claimed as new solutions.
- Thin-cap wedge theorem lower bound uses the maximum angular rim density when tan²(a)≤(d−3)/2, upper bound uses central thin wedge averaging and finite discretization. Angular half-width is expressly distinguished from actual clipped convex inradius.

These are complete analytic arguments; no numerical experiment, external peer review or Lean verification of our new result is claimed.

## Direct primary sources and novelty

Goel latest expanded version 2612.00531v3 (December 7 2026), directly read full PDF: Theorems 1.1–1.4, Section 3.2 cylinder lift, Section 6 higher-dimensional obstruction, Part II/III analytic partial results. The source has no matching word "fractional" or "positive measure"; its specific negative projection-integrand defect is discussed. Focused version 2612.00530v3 also credited. Related Hexagon 2612.09548 equatorial zone-inradius theorem is distinct.

Bezdek–Schneider 2010 and Bezdek–Lángi survey are prior large-cap and open-problem sources. Euclidean fractional plank prior is especially important: Akopyan–Karasev–Petrov JSG 2019 Section 8.1, Theorem 8.1 and following tightness proof directly inspected, using normalized rim projection density and central plank averages. The thin-cap spherical half-width theorem is its curved counterpart, and no novelty is claimed for fractional linear-programming framework or Euclidean method. Aharoni et al. 2002 fractional planks also credited.

Rolling 90-day and older queries for fractional spherical cap/plank/inradius, weighted convex wedge and geometric covering dual measures located no matching all-proper-radius strict dimension dichotomy or spherical thin-cap formula. Official OpenAI current mathematics reports, Hexagon registry and isitsolved current index were screened; no corresponding result found. Priority is provisional, not an absolute originality certificate.

## Canonical repository check

Main c6f6b47bb9325c79c942e9154f444b26882858b9, checked at 2027-01-02 ~05:08 UTC. Direct recursive untruncated scans:
- Analysis 4,266 entries
- Combinatorics 3,555
- Convex-Geometry 179
- Discrete-Geometry 376
- Geometry 7,501
- Metric-Geometry 225

Distinct Bezdek ball-body intrinsic-volume and soft-packing projects, Bezdek–Litvak Euclidean multiple affine plank project (README directly inspected), and Kelvin-All-Scale random congruent cap coverage (README directly inspected) are unrelated. No matching spherical cap fractional inradius or Goel 2612.00530/00531 project. Live root index, coordination and backlog also checked.

No claim is made that this resolves the original integral spherical cap conjecture in d≥4. The proof precisely rules out the positive additive measure strategy and establishes the fractional gap. The exact high-dimensional unrestricted fractional cost is not asserted.


Final exact TeX received independent fidelity PASS; compiled twice, no unresolved references or overflow, PDF visually reviewed (7 pages). The manifest records the delivered files.
