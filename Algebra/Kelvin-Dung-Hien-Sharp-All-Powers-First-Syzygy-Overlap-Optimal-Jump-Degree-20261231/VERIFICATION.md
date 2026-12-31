# Verification

Internal independent mathematical reviews: roots, discrete referee, and cold referee independently reconstructed the proper-lcm graph, two lifted linear paths, effective integral budget, per-column obstruction and sharpness. The earlier author r+2 bound was strengthened by the flagship author to 2r; the stronger theorem supersedes the earlier statement. No duplicate count.

Exact diagnostics (finite, not proofs):
- Preliminary author checker: 5,380,830 coordinate array pairs and 255,085,443 direct/effective comparisons, actual V8 pass. It checks the earlier weaker local failure bound, not the all-column theorem itself.
- Independent discrete checker: 597,861 coordinate array pairs (r=2,…,6; entries 0,…,2), 20,719,962 ordered direct-vs-effective comparisons, 597,861 budget bounds and 842,442 unit-column noncoverage cases, actual V8 pass. This checks the improved coordinate budget; the universal theorem follows from the analytic proof.

Source checks: exact v1 Theorem 2.2, construction of the cycle-labeled ideals in Section 2, Proposition 4.1, proof and Theorem 4.4 in Section 4. The arbitrary-variable optimum is a new lower bound paired with prior attainment; restricted square normal-closure attainment is explicitly credited to the source. Linear resolutions of integral closures in the cycle construction are not confused with normality. The original all-regularity four-variable question remains open outside the restricted theorem. No external acceptance or Lean proof claimed.

