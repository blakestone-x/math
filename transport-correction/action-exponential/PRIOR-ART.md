# Exponential localization and its antecedents

Scope of comparison on 13 December 2026. Page references are to the linked manuscripts. This search does not establish priority.

## The transport problem

The [arXiv history](https://arxiv.org/abs/2611.41078) of F. Flandoli, T. Lange and C. Nobili, [*Wall-to-wall heat transport by stochastic velocity fields*](https://arxiv.org/pdf/2611.41078v1), lists only v1, submitted 30 November 2026. Their Theorem 4.1 on p. 13 bounds transport via the covariance near the wall. Their intensity scaling uses a correlation structure held fixed in (1.13)–(1.14), p. 6. In the optimization here, the modes may vary with the integrated gradient budget.

The direct mathematical predecessor is the [action-rate argument](../action-rate/PROOF.md). Its §§1–2 supply the clamped profile estimates and its §§3–4 give a two-length comparison. Its §5 controls the interior defect with an exponent proportional to the interval length divided by its logarithm. A fixed positive tilt in the present argument aims to give an exponent proportional to the length itself. The limiting constant is inherited from the earlier problem for the same radius set.

## The integral operator

The jump kernel has an exact antecedent in the theory of Lamperti-stable subordinators. See M. E. Caballero, J. C. Pardo and J. L. Pérez, [*On the Lamperti stable processes*](https://arxiv.org/abs/0802.0851v3), equation (2.1) and Corollary 1(i), p. 14, and A. E. Kyprianou and J. C. Pardo, [*Stable Lévy processes via Lamperti-type representations*](https://warwick.ac.uk/fac/sci/statistics/staff/academic-research/kyprianou/jcbook.pdf), §4.1, Proposition 4.1, equations (4.1)–(4.2), p. 79, and Corollary 4.3, p. 81.

In the notation of the latter book set $(\alpha,\beta_{\rm book},\gamma)=(b,b,\beta)$, where $b=3-\beta/2$. Multiplying the Laplace exponent and Lévy density there by $2^{-\beta}$ gives

$$
 2^{-\beta}\frac{\Gamma(\lambda+b+\beta)}{\Gamma(\lambda+b)},
 \qquad
 \frac{2^{-\beta}\beta}{\Gamma(1-\beta)}
 e^{-(b+\beta)s}(1-e^{-s})^{-1-\beta},\quad s>0 .
$$

The value of the exponent at zero supplies the constant term of the operator. The normalization also follows by integrating $(1-e^{-2u})u^{-1-\beta}$ on the positive half-line by parts. The transport argument pairs the two oppositely tilted copies of a weighted variation, applies the same one-sided difference operator to both inputs, and estimates the errors from deviations of clamped profiles from the half-line ground state. The subordinator formulas alone do not give this comparison.

## Renewal and large-horizon estimates

J.-B. Boyer, [*The speed of convergence in the renewal theorem*](https://arxiv.org/pdf/1506.07625), Proposition 4.8 and Remark 4.9, p. 34, obtains exponential weighted bounds for a centered renewal operator under a drift, an exponential moment and a frequency separation condition. That resolvent involves $1-\widehat\rho$ for a prescribed law $\rho$. The wall problem optimizes a measure on logarithmic radii. Its convolution kernel $K$ has a Fourier transform tending to zero at high frequency. A bounded inverse on all of $L^2$ would therefore be unavailable.

V. Ašković, E. Trélat and H. Zidani prove two-term asymptotics in [dissipative nonlinear optimal control](https://arxiv.org/pdf/2312.09616), Theorem 5.1, p. 8, with an $o(1)$ remainder, and in [linear-quadratic control](https://arxiv.org/pdf/2312.15938), Theorems 1 and 2, pp. 6 and 11, with exponentially small remainders under their respective hypotheses. Those theorems require dynamical and controllability or stabilization assumptions. No corresponding state-space reduction is used here.

The search covered stochastic wall transport, the free enstrophy budget, nonlinear and linear-quadratic long-horizon value expansions, weighted renewal estimates, gamma ratios and Lamperti-stable kernels. It identified the operator overlap above. It did not locate an independent proof of the exponential remainder for this clamped-profile optimization.
