# Exact strict above-window susceptibility log-deficit

Corollary of frozen JMM parent exact20827 B and full simultaneous BKT exact6592 B. Same source arXiv:2512.18937v1 Remark2.11, not an additional named problem count. The full susceptibility rate, not just divergence, follows without a uniqueness assumption.

For β_n→β_c, κ_n=sqrt(4β_c(β_n−β_c)), liminf κ_n log n>π, let χ_n=n^{-1}Σ_C|C|². Then
 κ_n log(n/χ_n) → π in probability,
equivalently χ_n=n exp[−(π+o_P(1))/κ_n]. In particular χ_n diverges and if κ_n log n→√A∈(π,∞], then log χ_n/log n→1−π/√A, with infinite endpoint exponent1.

Proof. From the established exact simultaneous giant log rate, χ_n≥|L_n|²/n gives
 limsup κ_n log(n/χ_n)≤π in probability. For the reverse, fix η>0 sufficiently small, ℓ=(1−η)π/κ_n, m=ceil(n exp(−ℓ)). The old-touching union has size U≤sqrt(nm)ℓ^C whp by the subcritical young path-resolvent Markov bound of parent Section6 with moving cutoff. The squared sizes of all full components touching an old vertex sum to at most U², irrespective of their number or uniqueness. Every other full component lies within the graph induced on young labels, and its squared-size sum is bounded by the young-induced graph squared-size sum. The latter has expectation O(nℓ²), hence divided by n is ≤ℓ⁴ whp by Markov. Therefore
 χ_n ≤ m ℓ^{2C}+ℓ⁴ ≤ n exp(−ℓ)ℓ^{C'}
whp, using m≥n^{d_0} for some d_0>0 from strict slack, so the young-only term is negligible and rounding harmless. Multiply log(n/χ_n)≥ℓ−C' logℓ by κ_n; κ_n logℓ→0, giving liminf in probability≥(1−η)π. Then let η↓0. No giant uniqueness, no multiplicative asymptotic or expectation-rate claim. Boundary liminf κ_n log n=π is not covered. The source fixed-β infinite-order prior and moving proof priority scope remain as in parent.

**Verification:** Independently reconstructed by Geometry and Hyper during the dual reviews of the parent sharp rate; both confirmed the old-component squared union bound, young induced square sum estimate and squeeze. See [Geometry sharp-rate audit](Audit-Geometry-SharpRate.md) and [Hyper audit](Audit-Hypercube.md). No external review or priority claim.
