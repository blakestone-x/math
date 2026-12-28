# Complete dimension-five alternating Tverberg geometric lower theorem in Lean

Formalizes all of the new lower bound, not just coefficient arithmetic. `TverbergD5.all_r_t` gives, for every r≥6,t≥0, actual strictly increasing real moment-curve parameters for N=(t+8)r−4, ordered six-point Vandermonde determinants positive, a deletion finset of exact cardinal t, and no common point in all r actual Mathlib `convexHull ℝ` sets of surviving alternating colors. `moment_threshold_lower` proves that any n satisfying universal moment-curve success for all deletions of at most t must obey n≥(t+8)r−3 via prefix monotonicity. Consequently the ordinary source threshold is at least r(t+8)−3 since the moment curve is a subclass of order-type homogeneous configurations.

- Cert: concrete 44 distinct rational parameters, exact positive signs and affine sum-zero, actual convex hull separation and Vandermonde orientations.
- Tolerance: actual continuous safe neighborhood and explicit 6t inserted and t removed points, ordering and colors.
- Extend: arbitrary finite strict-monotone partial real series extension.
- AllColors: explicit last-six residue embedding, deletion transfer, actual full counterexample.
- Threshold: universal success property and exact lower bound.

All five modules and three standalone importers independently replayed in a fresh pinned build: 57 declarations, 114 local/importer axiom reports (82 standard three, 20 propext+Quot.sound, 4 propext, 8 none), zero warnings/admissions. Run `bash build-complete.sh` with pinned dependency and Lean paths (script checks hashes). [Director replay log](director-build.log), [SHA256SUMS](SHA256SUMS).

The upper bound r(t+8)−2 is source Theorem 4, not formalized here. One integer gap remains, no 45-point witness or impossibility proof, no historical priority or peer-review claim. [Original proof](../Proof.md).
