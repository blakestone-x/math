# Verification record

**Scope:** fixed pure unit-exponential signal E; independent nonnegative noise Q with finite mean. Exact all-budget optimizer and large-mean asymptotics, plus the crossover normalization consequence. The underlying normalized PDE profile is the predecessor independently published at immutable [7c95d79a](https://github.com/blakestone-x/math/commit/7c95d79a18d259673bff64c2e65eaf516fa92670). Two independent internal analytic reviewers issued FULL PASS on both the variational proof and Airy asymptotics. No external peer review or Lean formalization claim.

## Exact variational result
- Reconstructed normalization and exponential convolution identity, finite entropy reduction including singular competitors, relative-entropy excess identity, and strict equality via nested conditional exponential-kernel supports.
- Verified continuity and bijectivity of optimizer means across the penalty parameter, envelope differentiability, budget saturation and strictly convex differentiable constrained value.
- Explicitly verified distinction from classical exponential signal/noise saddle point.
- Independent verdicts: FULL PASS.

## Airy asymptotic
- Reconstructed exact I(E;Q+E)=D(q||r) with truncated-log integration by parts.
- Verified rescaling, exact exponential differential relation, zero extension, KL dual lower bound, tightness and distributional Fisher-information representation via Riesz and mollification.
- Verified classical half-line Dirichlet ground-state energy and uniqueness, explicit admissible exponential-tail recovery family, relative-entropy Taylor/dominance, and convergence of scaled optimizers.
- Verified all constants including K=2^(1/3)|a₁|, mean asymptotic and V(m)~8|a₁|³/(27m²).
- Independent verdicts: FULL PASS.

## Attribution and limits
Direct primary source inspected: Sergio Verdú, The Exponential Distribution in Information Theory, Problems of Information Transmission 32:1 (1996), 86–95, original Russian full text pp102–104 §3 Theorem 1: [MathNet](https://www.mathnet.ru/eng/ppi324). That theorem optimizes the signal as a mixed atom-plus-exponential law and establishes worst exponential noise at its saddle, with KL difference methodology. The current problem instead fixes pure exponential signal and minimizes only independent nonnegative noise; shared comparison methodology credited. Diggavi–Cover covariance-constrained worst-noise and standard Shannon–Stam entropy-power, Fisher information, and classical Airy linear-potential spectrum are credited. Targeted recent/older searches did not retrieve the same fixed-signal exact optimizer/large-mean law; priority remains provisional.

No claim for other signal distributions, dependent noise, channel-capacity minimax, differential privacy, cryptographic security or higher-order rates along arbitrary finite d,p joint paths. The paper is analytic; no numerical test or formal checker is asserted. Two pdflatex passes resolve cross references and citations; build status to be recorded separately.

