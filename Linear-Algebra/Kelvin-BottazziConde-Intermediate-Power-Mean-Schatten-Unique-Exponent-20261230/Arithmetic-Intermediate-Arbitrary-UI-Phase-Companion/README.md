# Arithmetic rigidity and intermediate non-Schatten normability

Two exact results for the same symmetric power modulus $M_p(X)=((|X|^p+|X^*|^p)/2)^{1/p}$:

- **Arithmetic rigidity:** for $p=1,n\ge3$, the only individual unitarily invariant outer norms $N$ for which $N(M_1(X))$ is a norm are positive multiples of the trace norm. This includes nonsmooth gauges.
- **Intermediate abundance:** for every $1<p<2$ and fixed $n\ge2$, the following are genuinely non-Schatten, pairwise nonproportional unitarily invariant norms for $0<\varepsilon\le(p-1)/(16n)$, and each remains a norm when evaluated on $M_p(X)$:

$$N_\varepsilon(Y)^p=\operatorname{Tr}|Y|^p+\varepsilon\frac{\operatorname{Tr}|Y|^{2p}}{\operatorname{Tr}|Y|^p} \quad(Y\ne0),\qquad N_\varepsilon(0)=0.$$

The first theorem extends the source's first-variation mechanism to every positive distinct triple and an arbitrary gauge. The second uses a new relative trace-Hessian domination bound, with a general perturbation theorem for convex homogeneous spectral functions. The intermediate abundance result is consistent with the earlier exact singleton of **Schatten exponents** in $n\ge3$ because these new norms are not Schatten norms.

Source: [Bottazzi–Conde arXiv:2612.45539v1](https://arxiv.org/abs/2612.45539), Theorem 3.4, Corollary 3.5 and Lemmas 3.1–3.3, 4.1. Their arithmetic Ky Fan/Schatten classification, prior matrix derivative machinery and quadratic theorem are credited. Compare the [superquadratic companion](../Superquadratic-All-Unitary-Invariant-Outer-Norms-Classification/) proving arbitrary-gauge rigidity for $p>2$.

[Manuscript (PDF)](manuscript.pdf) · [Verification](VERIFICATION.md)

No exhaustive description of intermediate arbitrary gauges, arithmetic dimension-two gauges, or optimal subadditivity constants is claimed in this manuscript. Both results passed dual independent internal analytical checks; no external peer review or machine formalization is claimed.
