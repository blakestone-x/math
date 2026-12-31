# Endpoint and density bounds for the record estimate

This is an immediate consequence of the [critical density and endpoint theorem](https://github.com/blakestone-x/math/tree/a026cbccb4e0a26494494f07ceced39ad175192f/Probability/PeledPeresPitmanTanaka-Conjecture61-CriticalRandomDirichletDensity-Solved-ExactPerturbedBoundednessThreshold-20261231), not a separate resolution. The original record-estimate product is Peled–Peres–Pitman–Tanaka, *Random Dirichlet series arising from records*, J. Math. Soc. Japan 67 (2015), 1705–1723, DOI 10.2969/jmsj/06741705, [arXiv:1505.06428v2](https://arxiv.org/html/1505.06428v2), Theorem 2.1. Their Theorem 2.2 already establishes absolute continuity and every finite L^q density norm for its logarithm.

Let I_n be independent Bernoulli variables of parameter 1/n, and set

\[
V=\prod_{n=2}^\infty(1-I_n/n),\qquad W=-\log V=\sum_{n=2}^\infty I_n[-\log(1-1/n)].
\]

**Corollary.** The law of V has a bounded density. As ε decreases to zero,

\[
\Pr(V\ge1-\varepsilon)\sim e^{-\gamma}\varepsilon,
\]

where γ is Euler's constant. For every t≥1 its density satisfies, almost everywhere on 0<v<1,

\[
f_V(v)\le C_t v^{t-1}
\]

for some finite constant C_t. In particular the density admits an essentially bounded envelope that vanishes faster than any prescribed power at the lower endpoint, and it has no continuous representative on the entire real line because of the upper endpoint.

**Proof.** The weights w_n=−log(1−1/n)=1/n+O(n^-2) give the critical case of the companion theorem, with leading coefficient one, and the exact product constant is

\[
K_0=\lim_{N\to\infty}N\prod_{n=2}^{N}(1-1/n)=1.
\]

Applying the endpoint formula with x=−log(1−ε)~ε gives the stated asymptotic. For fixed t>0, E exp(t W) is finite, by the independent product and p_n(exp(tw_n)−1)=O_t(n^-2). Exponentially tilt by the Radon–Nikodym factor exp(t W)/E exp(t W). The Bernoulli variables remain independent under this law, with probabilities

\[
p_n(t)=\frac{p_n e^{tw_n}}{1-p_n+p_n e^{tw_n}}=\frac1n+O_t(n^{-2}).
\]

This follows first for finite-dimensional marginals by independence of the remaining factors, then for the product law. Thus the tilted distribution remains in the critical class and has a bounded density g_t by the companion theorem. Untilt to obtain f_W(w)=E exp(t W)e^{-tw}g_t(w)≤C_t e^{-tw} almost everywhere. The change of variables v=e^{-w} gives f_V(v)=f_W(−log v)/v≤C_t v^{t−1}, as asserted. The case t=1 gives global boundedness. Finally a globally continuous density would vanish at the endpoint 1 because it vanishes to its right, making Pr(V≥1−ε)=o(ε), contrary to the endpoint formula. ∎
