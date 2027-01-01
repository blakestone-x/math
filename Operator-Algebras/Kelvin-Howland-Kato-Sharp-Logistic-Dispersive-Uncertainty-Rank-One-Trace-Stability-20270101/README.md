# Sharp logistic dispersive uncertainty for positive Howland–Kato commutators

We prove an unconditional sharp distributional uncertainty principle for every nonzero positive commutator $i[f(P),g(Q)]$ of bounded real symbols. Normalize the increasing representatives to CDFs $F,G$. If the first derivative law has finite standard deviation $\sigma$, the second has density bounded by $2\sqrt3\,\sigma G(1-G)$ and dominates the logistic law of scale $1/(2\sqrt3\,\sigma)$ in dispersive order. No moment assumption on the second law is required for the quantile bound. When both variances are finite, their product is at least $\pi^2/36$, with equality exactly for the classical rank-one hyperbolic tangent pair. Quantitative Wasserstein and normalized operator trace-norm stability follow near equality, with an explicit $O(\sqrt{\delta})$ trace error for relative variance deficit $\delta$.

The starting differential inequality is already Herbst–Kriete (2018), arXiv:1804.05227v1, Section 11 Lemma 11.2 (published chapter Section 10). We explicitly credit that prior and Kato's rank-one formula. The contribution is the sharp two-half-line integral comparison and its unconditional dispersion, product, equality and stability consequences. The new Froese–Herbst–Schraven preprint, arXiv:2612.42438v1, supplies all-pair regularity and normalization. The older Frank–Ivanisvili arctangent counterexample has infinite derivative variances and does not conflict with this theorem. We neither classify all positive pairs nor assert the dispersion condition sufficient for positivity.

See the paper sources, PDF, and verification notes. No formal proof-assistant or external peer-review claim. Targeted rolling-90-day plus older prior checks reached the directly cited older results; novelty priority beyond that search is not certified.

## Amendment: linear operator stability is optimal in exponent

The preceding sharp logistic dispersive/variance theorem and its square-root trace estimate now admit the stronger trace-norm bound

‖ρ−ρ₀‖₁ ≤ min{2, (2π³/3)δ/(1−δ) + π log(1/(1−δ))},

where δ=1−π²/(36σ²τ²). In particular the error is O(δ) as δ→0. The exponent one is optimal even when comparing with an arbitrary pure rank-one state: a two-point mixture of translated rank-one positive commutators has distance at least (π²/6)(1−1/sinh²(1))δ from every rank-one projection.

The improvement comes from a linear Kolmogorov-distance bound for the centered dispersive quantile discrepancy and the fact that the trace-zero difference of a positive trace-one operator and a rank-one projection has at most one negative eigenvalue. No optimal prefactor or unrestricted positive-pair classification is claimed.

The original theorem and square-root estimate remain valid: https://github.com/blakestone-x/math/tree/e0f94087d6e1d715d43d24d54314fc959611913d/Operator-Algebras/Kelvin-Howland-Kato-Sharp-Logistic-Dispersive-Uncertainty-Rank-One-Trace-Stability-20270101
