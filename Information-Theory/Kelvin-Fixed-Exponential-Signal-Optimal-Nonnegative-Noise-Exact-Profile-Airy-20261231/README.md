# Optimal nonnegative additive noise for a fixed exponential signal

This paper links the Dirichlet ball p-eigenfunction crossover profile to an exact scalar information-theoretic extremum.

Let E be a fixed unit exponential random variable, and choose an independent nonnegative Q with mean at most m. The unique optimizer minimizing mutual information I(E;E+Q) is determined by the crossover profile for every m>0. A relative-entropy excess identity proves global optimality, not just stationarity.

The minimum is strictly decreasing, strictly convex and continuously differentiable in m. At large m it is asymptotic to 8|a₁|³/(27m²), with a₁ the largest negative zero of Airy Ai. The optimally rescaled noise approaches the squared positive Airy ground state, and the PDE normalization constant has the first correction 1+log Λ_c ~ 2^(1/3)|a₁| c^(-2/3).

This is **not** a minimax channel-capacity result: Verdú's 1996 exponential saddle theorem uses an optimized mixed signal, whereas the signal here is fixed pure exponential. The shared relative-entropy comparison method is credited, as are classical entropy-power/Fisher and Airy spectral results.

See paper.tex for proofs. No claim for other signal laws, dependent noise or differential privacy. External priority and review remain provisional.

Profile predecessor: [joint dimension–exponent phase diagram, immutable 7c95d79a](https://github.com/blakestone-x/math/commit/7c95d79a18d259673bff64c2e65eaf516fa92670).

