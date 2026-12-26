# Adaptation to local sparsity in Poisson mixtures and the precision of Laplace data

**Proposed results, 26 December 2026.** [Paper](paper.pdf) · [Editable source](paper.tex) · [Comparison](prior.tex) · [General unbounded case](../README.md)

Suppose infinitely many event rates are possible, but only a few in any interval of unit length. Their locations are unknown and two rates can be almost equal. Can we use this information without knowing how many rates occur locally? In the proposed theorem, maximizing the likelihood over every probability distribution already achieves the sharp rates. The proof uses positivity of the estimated distribution to control the mass it can place between nearby true rates.

## Scope

Take a probability law on the nonnegative orthant in any fixed dimension. Require tail probability at radius $x\ge1$ at most $M x^{-q}$ in the sum norm. Suppose every ball centered at $x$ of radius $c(1+\|x\|_1)^\gamma$ contains at most $K$ sites of the true support, $0\le\gamma<1/2$. None of these constants is supplied to the estimator. The proposed minimax orders for $n$ independent observations of the mixed Poisson count vectors are

$$R^{-q}\quad\text{for clipped power cost},\qquad R^{\gamma\beta-q}\quad\text{for full power cost if }q>\beta,\qquad R=(\log n)^{1/(1-2\gamma)}.$$

The power is any $\beta>0$, before taking a root. At $\gamma=0$ even the full cost has order $(\log n)^{-q}$. Total variation remains inconsistent for unknown locations. Under a known uniformly separated support the likelihood on that set has a corresponding total variation bound. Matching lower bounds use a regular sequence on one fixed ray.

**Other observation designs.** With $L=\log(1/\delta)$ for transform error $\delta$, real Laplace data on $[0,1]$ reach the smaller scale $U=L^{1/(1-\gamma)}$ in place of $R$. The paper treats $[a,1]$ uniformly as $a$ varies. On a fixed interval bounded away from zero one can hide a displacement of order $L$ at the end of the accurately measured region. Observing a sequence converging at reciprocal speed to a fixed positive argument instead costs a further logarithm at $\gamma=0$. This penalty disappears at every fixed $\gamma>0$.

## Proof and checks

* [Localized moment estimates](recovery.tex) use Hermite interpolation at doubled coordinate nodes. The positive second law can have arbitrary support. Smooth Fourier truncation then yields a contraction among overlapping cubes.
* [Statistical comparison](pois.tex) uses an exact channel from Poisson counts to Gaussian noise on signed square roots. After accurate matching in the inner region, only the remaining mass pays the smoothing cost.
* [Real data](designs.tex) use angles and binomial weights. A Markov polynomial inequality ensures that removing the matched parts does not amplify the approximation error exponentially.
* [Lower bounds](lower.tex) use local moment cancellation, distant atoms and interpolation of large monomials at clustered nodes.
* Build with `latexmk -pdf -halt-on-error paper.tex`. No computational assumption enters the proofs.

[Analytic review](local-analysis.md) · [Discrete review](local-discrete.md) · [Independent argument and references](local-prob.md). The [Kergin interpolation variant](local-ker.tex) is an alternative to the local lemma. Its stronger exponent is unnecessary for the paper. These are internal checks. Earlier literature addresses related local sparsity, finite mixture adaptation, separation in super-resolution and precision restrictions. No claim of worldwide priority or complete formal verification is made.

**Additional working notes.** [Lattice estimates](lattice-analysis.md) · [Nonuniform known supports and determinant interpolation](lattice-prob.md) · [Possible further regimes](lattice-discrete.md). These preserve independent lines of research. In particular the proposed square-root spacing threshold, rates for still sparser supports, and refined finite-grid estimates in the last note have not had the same adversarial audit as the paper. They are not included in its claims.
