# Sharp multimode uncertainty relations: exact Gaussian optimum and finite-bound test

**What is new here.** For arbitrary numbers of bosonic modes, any finite family of mutually commuting linear quadrature blocks within each measurement, and arbitrary positive weights, the infimum of the weighted sum of joint Shannon differential entropies on finite-oscillator-energy states is exactly the infimum over pure Gaussian covariance matrices. The proof applies even if the optimum is only approached by squeezing, or the weighted entropy sum is unbounded below.

The accompanying geometric theorem identifies exactly when that infimum is finite: for every isotropic subspace E, the weighted sum of the ranks of the measurement matrices restricted to E and its symplectic orthogonal E^ω must be at least the weighted total number of measured coordinates. If a test fails, a concrete one-parameter pure Gaussian squeezing family diverges to minus infinity. This is a finiteness criterion, not an attainment or equality classification.

**Why it matters.** Rather than optimizing over arbitrary infinite-dimensional quantum states, the sharp uncertainty constant reduces to a finite-dimensional real symplectic covariance variational problem. The geometric test separates stable uncertainty inequalities from configurations with no finite bound.

**Proof mechanism.** Finite-excitation isotropic Gisin–Percival dynamics yields a joint-marginal entropy drift inequality by conditional Cauchy–Schwarz. Stationarity of a pure Gaussian covariance gives a frame matrix commuting with the symplectic complex structure, cancelling weighted variance drift. The vacuum limit proves optimality; a coercive extra quadrature family handles boundary regimes. For the rank criterion, passive diagonalization, Cauchy–Binet and greedy independent-column ranks yield exact squeeze slopes, and a compact-basis argument proves global finiteness rather than just fixed-ray nondivergence.

**Prior work.** P. Lian, Hexagon 2612.01035v1, established the corresponding weighted single-mode result by stochastic entropy dissipation; this manuscript explicitly builds on that mechanism. Z. He, WRS-P011761-v1, removes moment assumptions in the one-mode regular-polygon case, not the general multimode block setting. Hertz–Vanbever–Cerf arXiv:1711.04566 treat two commuting vector quadratures; De Palma–Trevisan arXiv:2105.05627 treats related entropy differences in quantum Brascamp–Lieb theory. Classical Brascamp–Lieb rank/flag methods are credited for context.

**Status.** Independent internal audits passed the analytic core and geometric criterion separately. The manuscript is a rigorous internally audited candidate, not an externally peer-reviewed or formally Lean-verified result. No experimental or hardware claim, no claim to characterize every equality state, no removal of finite-energy assumption. Priority remains provisional.


[Seven-page manuscript PDF](manuscript.pdf) · [LaTeX](manuscript.tex). Two independent hard cold audits of each theorem and director reconstruction, priority provisional. PDF SHA-256 `2cd2e131e0008aeb16e724da972948fae90d87b22f3b713c1f653e7de2302787`.


Further extension: [general Gaussian measurements, PSD quadratic costs and Holevo Gaussian ensemble hypothesis](../Holevo-General-Gaussian-Measurement-HGM-Threshold-Free-Capacity-20261229/README.md). Exact classical measurement-channel capacity, not quantum-output channel capacity.
