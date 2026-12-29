# Reader's guide: fixed Gaussian optical receiver

## What this means for a fixed Gaussian receiver

The [HGM manuscript](https://github.com/blakestone-x/math/blob/66fc45190437fd810cecfbc9c7bfda26932e9394/Mathematical-Physics/Holevo-General-Gaussian-Measurement-HGM-Threshold-Free-Capacity-20261229/manuscript.pdf) treats a quantum input and a fixed classical-output Gaussian measurement. It optimizes over all admissible encoding ensembles, not merely ordinary coherent-state signals. The result is a mathematical theorem candidate with internal independent proof checks, not a device test or externally accepted capacity result.

For a Gaussian transmission link with covariance map $V\mapsto XVX^T+Y$, let a fixed Gaussian receiver read linear quadratures $R$ with independent receiver noise covariance $N$. The effective measurement is $L=RX,\ W=RYR^T+N$. For a centered pure Gaussian seed covariance $\Gamma$ and Gaussian displacement covariance $D\ge0$, the information rate in bits per use is
$
\frac12\log_2\frac{\det[L(\Gamma+D)L^T+W]}{\det[L\Gamma L^T+W]}.
$
The input energy charges both seed and modulation, through their sum $\Gamma+D$. The manuscript asserts that, for a valid nonredundant Gaussian measurement and positive-definite quadratic cost, optimizing these covariances suffices over all finite-energy encodings.

Related work: [Popławska and Jarzyna, arXiv:2605.19749v2, Appendix B, equations (38)–(40)](https://arxiv.org/html/2605.19749v2#A2) evaluates this same determinant information formula with a vacuum/coherent seed $\Gamma=I/2$, using homodyne projection or full heterodyne outcomes (the latter adds $I/2$ measurement noise). When parallel channels separate, their formulas permit water-filling. This is a useful optical comparator, not an all-ensemble proof. Their Sec. III explicitly restricts the ensemble used to Gaussian amplitude modulation of coherent states. The HGM candidate additionally varies the seed, including squeezed or correlated multimode seeds. It does not address arbitrary quantum-output or adaptive receiver capacity.

### Exact normalization check: one noisy homodyne mode

Use units $[q,p]=i$, vacuum covariance $I/2$, receiver $q+\xi$ with noise variance $1/2$, and energy $H=(q^2+p^2)/2$ with mean budget $E=7/4$. A pure squeezed seed with covariance $\operatorname{diag}(1/4,1)$, modulated only in $q$ with variance $9/4$, has average covariance $\operatorname{diag}(5/2,1)$ and exactly consumes this budget. The unconditional output variance is $3$, conditional variance $3/4$, so the optimum information rate is exactly $\tfrac12\log_2 4=1$ bit per use.

This is **already proved** by [Holevo, arXiv:2204.10626v3, Secs. 5–6, Eqs. (29), (33)–(36), Theorem 2](https://arxiv.org/html/2204.10626v3). Indeed (35) gives momentum variance $1$, and (36) gives $\log2$ in natural-log units. For comparison, a vacuum seed at the same full input energy can allocate at most $5/2$ to position modulation, giving $\tfrac12\log_2(7/2)\approx0.904$ bits per use. This demonstrates why optimizing seed and modulation separately can matter, while recovering a known benchmark. No new discovery or device-performance gain is claimed for this illustration.

