# Prior results and the attribution of the speed criteria

**Correction to the emphasis in release 8.** The sufficiency of the vanishing quadratic tail for the usual leading speed has a direct precedent in Mallein's fixed-capacity theorem. The tail condition itself and the sufficiency direction should be credited explicitly. The search did not establish priority for the remaining proposed results.

## Why Mallein's condition applies

Use the notation of [the width paper](../v8/width.md). In [Mallein, N-branching random walk with an alpha-stable spine, equations (1.3)–(1.12) and Theorem 1.1](https://www.math.univ-toulouse.fr/~bmallein/publications/brwalphaspine.pdf#page=2) ([journal version](https://doi.org/10.1137/S0040585X97T988611)), set $\ell_i=\theta(X_i-v)$ and $Z=\sum_i e^{\ell_i}$. Then $\mathbb E Z=1$ and the marked increment is centered with variance $\sigma^2$. The relevant stable index is 2, since the jumps are bounded, irrespective of the tail index used for family size. Equation (1.9) tests the marked probability of $\log Z-\ell_i>x$. If $|\ell_i|\le D$, then
$$
 \log J-2D\le \log Z-\ell_i\le\log J+2D .
$$
Consequently the vanishing-tail condition there is equivalent to $x^2 F(x)\to0$, by shifting thresholds by fixed constants. Equation (1.10) holds automatically. This is the Gaussian-spine case of the published leading-speed result. In particular the stronger finite second logarithmic moment case is explicitly identified after (1.12). The proposed necessity argument for the fixed-capacity speed, the critical inverse-square operator, and the correction beyond leading order require separate justification.

## Related but distinct results

- [Bérard and Gouéré, Section 1.2 and Theorem 1](https://arxiv.org/pdf/0811.2782#page=2) prove the leading velocity deficit for two independent jumps per parent under their assumptions. This binary result alone does not cover large random families of identical siblings.
- [Mallein, consistent maximal displacement, equation (1.4) and Theorem 1.1](https://arxiv.org/pdf/1510.00602#page=2) proves necessity and sufficiency of a closely related marked-tail condition for a different observable. It minimizes the worst lag along an ancestral trajectory in the unrestricted tree. The bounded-step tail test there is again equivalent to $x^2 F(x)\to0$.
- [Mallein, selection at critical rate, equation (1.3) and Theorem 1.1](https://arxiv.org/pdf/1502.07390#page=1) concerns a capacity growing exponentially in the cube root of generation. The moment there reduces to $\mathbb E[J(\log J)^2]<\infty$ for bounded steps. [Gantert, Hu and Shi, Theorem 1.2](https://arxiv.org/pdf/0811.0262#page=4) concerns survival above a linear killing boundary.
- [Brunet, Derrida, Mueller and Munier](https://arxiv.org/abs/cond-mat/0512021) proposed the width correction. [Mallein's synthesis, equation (5.2)](https://www.math.univ-toulouse.fr/~bmallein/publications/hdrBMallein.pdf#page=103) separates the prediction at bounded width error from the leading law. Examples with unbounded family sizes do not refute a claim restricted to binary reproduction.

Targeted searches of primary papers, author manuscripts and indexed preprints used fixed-size branching selection, heavy offspring, stable spine, nonlinear fronts, killed walks and logarithmic moments as search terms. I did not locate the precise random-family third-moment equivalence or the full irregular-tail spectral formula in these sources. This is a limited comparison, not an independent validation of proofs or a guarantee of novelty.
