# A universal relative increment law for Kendall renewal and the sharp degenerate Blackwell threshold

AI-assisted independent research manuscript. [TeX](manuscript.tex) · [PDF](manuscript.pdf) · [Verification](VERIFICATION.md).

For any probability distribution on $(0,\infty)$ with unbounded support, the Kendall renewal increment over a window of length $y=o(x)$ has a relative error $O_\alpha(y/x)$ from the sum of two positive contributions:

$$
R(x+y)-R(x)=\left[\frac{F(x+y)-F(x)}{B(x)^2}+\frac{2\alpha h(x)^2y}{xB(x)}\right](1+O_\alpha(y/x)).
$$

Here $B$ is the Williamson tail and $h=x^{-\alpha}H/B$ is its local index. The proof includes atoms and singular continuous mass and imposes no lower bound on $h$ or window length.

The relative local Blackwell law with slope $\alpha h(x)$ holds exactly when

$$\frac{x(h(x+y)-h(x))}{yh(x)}\to0,$$

equivalently when

$$\frac{x(F(x+y)-F(x))}{yB(x)h(x)}-\alpha(1-h(x))\to0.$$

The equivalence applies pointwise or uniformly on arbitrary window families with $\sup y/x\to0$. If $h(x)\to0$, the last criterion simplifies to $\Delta F\sim\alpha yx^{-\alpha-1}H(x)$. This resolves the exact sharp degenerate threshold posed by Cadena in Section 7. An arbitrary positive (possibly vanishing, diverging or oscillatory) slope also has an exact window-mass criterion and, for bounded additive windows, a unique canonical slope up to asymptotic equivalence.

## Prior attribution and limits

- M. Cadena, [Beyond regular variation: The Williamson transform and Kendall renewal through Matuszewska indices](https://arxiv.org/abs/2612.13338), v1, December 8, 2026: Lemmas 2.1/2.3 exact identities, Theorem 6.8 exact increment relation, Theorem 6.13 absolute error characterization and nondegenerate relative law, Example 6.18(3) degeneration, Section 7 exact open threshold.
- M. Cadena, B. H. Jasiulis-Gołdyn and E. Omey, [Asymptotics for Kendall's renewal function](https://arxiv.org/abs/2101.12695), ALEA 19 (2022), 1401–1420: Theorem 8 finite-moment sufficient window-mass condition, Lemma 9 density derivative already equivalent to the continuous formula here.

The new content is the positive-term relative estimate and exact degenerate and arbitrary-slope window criteria. No novelty claim for the derivative itself, no ordinary renewal claim, and no assertion that all possible slope functions are realizable by a distribution.

Two independent internal analytic reviews passed. The bounded priority search was refreshed December 30, 2026; no equivalent result was located in examined items. No external peer review or formal kernel check is claimed.
