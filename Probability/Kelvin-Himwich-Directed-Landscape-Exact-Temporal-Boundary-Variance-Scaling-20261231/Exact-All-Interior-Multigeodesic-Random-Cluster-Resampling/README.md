# Exact multigeodesic resampling variance at every deterministic interior time

Let C(a₀) be the random partition of finitely many passage geodesics by equality of their positions at deterministic limiting interior time a₀. For smooth observables Φ, the exact leading conditional resampling variance coefficient at width exponent 2/3 is

**D∞ E[ Σ_{C∈C(a₀)} (Σ_{i∈C} ∂ᵢΦ(F))² ].**

The cross-covariance formula follows by polarization. In particular for every product degree and every fixed endpoint configuration the resampling coefficient is strictly positive.

The proof establishes exact persistence of coalescence clusters under exterior coupling using Dauvergne's geodesic overlap topology. To cover all deterministic times, it identifies the pathwise countable global set of internal overlap endpoint times via rational geodesic approximation, then uses temporal stationarity to show it avoids each deterministic time almost surely. Same-cluster responses coincide to local scale; distinct clusters' resampling covariance vanishes by mixing; strong signed microscopic tangents give the weighted local coefficient.

This is resampling conditional on the exterior, not the separate explained-variance conjecture. No joint microscopic distribution across multiple clusters or simultaneous assertion at random branch times. Two independent analytical audits passed both cluster formula and all-deterministic-time lemma. External review pending.

- [Proof PDF](paper.pdf), [source](paper.tex), [verification](VERIFICATION.md).
- [Universal local resampling parent](https://github.com/blakestone-x/math/tree/386a8966c4636fcfb08d56a4f58453c287dfb567/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231/Universal-Local-Resampling-Exact-Infinite-Ratio-Crossover).
