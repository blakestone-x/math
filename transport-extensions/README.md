# Heat transport with limited spatial resolution

**12 December 2026 · AI-generated research drafts for independent review.**

[Scales and limits, PDF](Scales-and-limits.pdf) · [LaTeX](Scales-and-limits.tex) · [Noise rank, PDF](rank/Noise-Rank.pdf) · [LaTeX](rank/Noise-Rank.tex) · [Original problem and manuscript](../stochastic-wall-transport/README.md)

In the periodic slab model, a designer chooses incompressible stirring fields that vanish at the plates. The mean conductivity is $I+\sum_j u_j\otimes u_j/2$. The standard budget bounds the sum of the squared spatial gradients by $B^2$. We ask how much mean heat flux $S(B)$ can be attained, how many scales the design needs and how accurately we can bound the optimum at an actual finite budget. These results concern a mean equation motivated by [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078). They make no prediction about a particular turbulent experiment.

## Six questions

| Question | Proposed answer and verification |
|---|---|
| Does the bounded term converge? | [Insertion argument](asymptotics/limit.md) gives a limit $c_*$ for $B/(16\sqrt{S(B)})-\log B+\tfrac12\log\log B$. Two rational calculations give nested enclosures. The tighter one is $-2.629965<c_*<-2.2595$. [Audit](asymptotics/limit-audit.md) |
| What if curvature of the fields is charged? | [Separate half-line problems](asymptotics/hessian.md) give $S_2(B)\sim B^{2/3}/(2^{4/3}J_2)$ for an ordered squared Hessian budget. The argument includes bounds on the variational constant. |
| What does every exact strip optimizer look like? | [Noise rank](rank/Noise-Rank.pdf) gives unique radial weights and exactly two real noise channels per used radius after an orthogonal change of basis. |
| Can more directions in higher dimension reduce channel count? | The same manuscript gives a necessary and sufficient pointwise orthonormal frame condition. For $N$ active radii the minimum is between $N+1$ and $2N$, equal to four for $N=2$. The general minimum remains open. [Audit](rank/rank-audit.md) |
| How tight are the bounds at finite budgets? | [Two-sided integer certificates](finite/README.md) put the maximum within a relative interval of width below 0.11% at both $B=100$ and $1000$. |
| What happens with too few horizontal frequency magnitudes? | The [uniform sparse estimate](fixed-scales.md) gives order $(m/B)^{2m/(m+1)}$ for resistance with $m=\min(N,\lfloor\log B\rfloor)$. At each fixed $N$, the flux exponent is $2N/(N+1)$. |

### Reproduction

In this directory use standard Python 3 with assertions enabled for the first two checks. The third uses SymPy 1.14.0. Run pdfLaTeX twice from the directory containing each TeX file. See the separate finite-budget instructions for the integer tables.

~~~sh
cd asymptotics
python3 certify.py
python3 audit-endpoints.py
python3 check.py
~~~

The two endpoint programs use distinct rational grids and outward rounding. An early draft of the first program rounded one energy sum incorrectly. The included code uses a ceiling and checks its direction term by term. Neither calculation proves the limit exists. The hardest analytic steps to recheck are the uniform-in-length insertion estimate, separation of coincident frequency sums in the channel proof and the two-wall energy localization in the companion paper.

The exact value of $c_*$, an explicit convergence rate, optimal rank for general higher-dimensional sets of radii and the best sparse prefactors remain open here. These are internal checks. No external referee or proof assistant has certified the manuscripts.
