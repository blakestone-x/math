# Pinwheel Covering remains PSPACE-complete arbitrarily close to the sharp density guarantee

The known universal covering sufficiency threshold τ=Σ_{h≥0}1/(2^h+1)≈1.264 means every instance with density at least τ is feasible. We prove for every fixed ε>0 there is an explicit fixed rational density interval strictly within (τ−ε,τ) on which perpetual explicit-binary Pinwheel Covering is PSPACE-complete. Thus even just below the sharp universal threshold, deciding feasibility retains PSPACE complexity.

[Proof](proof.md) · [Two cold audits](audit.md) · [Full PSPACE-completeness theorem](../Fotakis-Et-Al-Pinwheel-Covering-PSPACE-Complete-20261229/README.md)

Builds on the preceding PSPACE-hardness reduction and prior Kawamura–Kobayashi/Mishra sharp threshold and alternating insertion compression. No novelty claim on the dyadic transformation or threshold itself; new result is the complexity corollary. Uses exact rational interval membership, no complexity assertion for exact comparison with irrational τ. No hardness on every intermediate interval claimed. Internal audits not external peer review.
