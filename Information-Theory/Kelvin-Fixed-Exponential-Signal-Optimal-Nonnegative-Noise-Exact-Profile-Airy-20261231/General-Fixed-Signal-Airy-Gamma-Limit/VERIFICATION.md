# Verification

## Main mathematical claims
For fixed real signal Z of finite nonzero variance with finite one-sided logarithmic second moment E[Z₋² log(2+Z₋)], nonnegative independent noise laws have the exact weak-signal Gamma limit σ² J/2, where J is Fisher information of the weak limit (infinite outside the squared-H¹ density domain). The proof applies to arbitrary varying noise laws, including discrete or singular competitors. The entropy lower bound uses a bounded centered signal test against joint/product relative entropy. Bounded-below recovery uses shifted-reference relative entropy and subtracts marginal divergence to obtain the variance rather than second moment. For signed signals the reference is a mixture of the nonnegative reference density and a δ³ Laplace component; the actual noise law remains nonnegative. The safe Taylor region and moving-support boundary remainder give the required recovery under the one-sided log moment. Both recovery arguments include density approximation and first-moment-preserving recovery.

The Airy spectral minimization then yields exact m² V_Z(m)→8σ²|a₁|³/27, corresponding penalized K=(2σ²)^(1/3)|a₁|, and weak plus first-moment convergence of every asymptotically optimal scaled noise. The finite-variance negative-tail counterexample is independent of the upper proof and shows limsup divergence along a subsequence of budgets, not full-limit divergence. The lower theorem holds for arbitrary finite-variance signed signals; the one-sided log moment is sufficient and not asserted necessary for the upper. No finite-budget optimizer characterization is asserted for general signals.

## Internal mathematical review
Independent nonauthor analytical reviewers reconstructed the exact KL test, moment-controlled Taylor remainder with varying noise laws, distributional Fisher domain, shifted-support recovery and relative-entropy chain decomposition, arbitrary Fisher-density approximation, and Airy variational constants. Flagship and independent stitching reviewers passed the bounded-below main theorem; root additionally reviewed it. The signed log-moment extension received independent root and stitching analytical PASS, including the reference perturbation, safe-region Taylor sign and boundary o(δ²). The negative-tail counterexample was independently verified by root, flagship and stitching reviewers, including its finite variance, event inclusion, Markov inequality, data processing and divergent logarithmic constant. No numerical computation or Lean formalization is claimed or needed.

## Prior scope
- Ibragimov–Khas'minskii, 1972, [primary MathNet](https://www.mathnet.ru/eng/ppi864), weak-input Shannon/Fisher asymptotic.
- Prelov–van der Meulen, IEEE TIT 39 (1993), 1728–1735, multidimensional weak-input expansions. These classical fixed-noise asymptotics are credited.
- Verdú, 1996, [primary MathNet](https://www.mathnet.ru/eng/ppi324), Section 3 Theorem 1, mean-constrained exponential saddle and KL difference. Optimizes the input (atom + exponential), unlike fixed pure exponential or general fixed signal here.
- Diggavi–Cover, 2001, covariance-constrained worst noise.
- Bercher–Vignat 2009, [DOI](https://doi.org/10.1016/j.ins.2009.07.013), restricted support / fixed-variance Fisher minimum, different constraint. Classical Airy half-line eigenvalue and ground-state characterization also prior.
- Exact current canonical tree 1f1f1a751275ec434f5f8ffbfbbe15400ea7b181 and targeted rolling-90-day/older searches did not find a matching general fixed-signal varying-noise mean-constrained Gamma-limit theorem. Priority remains provisional, not exhaustively certified.

This is not a channel-capacity or differential-privacy theorem; it is a fixed-signal mutual-information minimization result. No external peer review claimed.

