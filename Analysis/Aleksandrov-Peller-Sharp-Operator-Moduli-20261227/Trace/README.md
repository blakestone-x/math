# Planar Cauchy commutators at the weak trace endpoint

**27 December 2026 · proposed proofs for specialist evaluation**

[Paper](paper.pdf) · [Editable source](paper.tex) · [Rigidity audit](../reviews/ap-endpoint-audit.md) · [Literature review](../reviews/ap-endpoint-prior.md) · [Two checks of the gradient argument](reviews) · [Extension to differential constraints](Constraints/README.md)

## What the test measures

On the unit disk with area measure, let $C$ be the integral operator with kernel $1/(\pi(z-w))$. Write $M_f$ for multiplication by $f$ and $Y_f=M_f C-C M_f$. Then $Y_z$ has rank one. This pair is due to [Shulman in 1984](https://www.mathnet.ru/eng/znsl4768). The question here is how the singular values change on replacing the coordinate by a function. The number $s_n$ is the $n$th singular value in decreasing order. The weak trace ideal consists of operators with bounded $n s_n$.

The [localization proof](ap-rigidity.tex) gives, even for bounded measurable $f$,

$$\liminf_{n\to\infty} n s_n(Y_f)\ge c\|\bar\partial f\|_{\mathcal M}.$$

The right side is infinite unless the distributional derivative is a finite measure. This implies an ideal threshold for holomorphicity with only rank-one input commutators. On any bounded open set one [weighted test](ap-rigidity-extra.tex) gives faster than polynomial decay for every bounded holomorphic function and a lower bound $c_f/n$ for every other bounded function, up to equality almost everywhere. The localization also applies to planar Dirichlet forms with general distributional potentials. The trace-to-trace implication on all inputs has older antecedents detailed in [the comparison](comparison.tex).

## Which derivative bounds suffice?

For $f$ continuous on the closed disk, Theorems 1 and 6 give two optimal sufficient conditions, each sharp for every prescribed nonincreasing integrable rearrangement bound on the indicated derivative.

| Quantity controlled | Integrability sufficient for the whole class |
|---|---|
| Full gradient $g=\lvert\nabla f\rvert$ | $\int g\sqrt{\log(e+g)}<\infty$ |
| Complex derivative $g=\lvert\bar\partial f\rvert$ | $\int g\log(e+g)<\infty$ |

In either case $\lim_n n s_n(Y_f)=\pi^{-1}\int|\bar\partial f|$. If the corresponding integral of a prescribed envelope diverges, there is a compactly supported continuous example below that envelope with unbounded $n s_n$. The examples fit even an arbitrarily restrictive scalar modulus $\omega$ with $\omega(t)/t\to\infty$. The full-gradient counterexample is real. For real functions $|\bar\partial f|=|\nabla f|/2$, so the distinction uses complex-valued functions.

The key [gradient proof](gradient.tex) counts oscillations on a single sequence of nested squares chosen by the high part of the gradient density. Pair the fine test functions with all coarser levels in Euclidean norm. This introduces a square root of the number of levels. [The disk asymptotic](weyl.tex) treats the boundary operator separately. Ponge's critical operator asymptotic and the Cwikel–Solomyak theory already cover the regular interior estimate. See [the concentration examples](ap-envelope.tex), [the estimate at one prescribed index with two simultaneous budgets](ap-per-index.tex) and [the two-torus extension to every classical scalar operator of order minus one](ap-torus.tex).

## Verification and continuation

Build with `latexmk -pdf -halt-on-error -outdir=/tmp/trace-operator paper.tex`. The arguments are analytic. There is no Lean verification of this paper. [The two independent checks](reviews) focus on the disk estimate and coefficient. The torus extension uses standard pseudodifferential calculus and requires further source comparison. No absolute priority claim is made.

An unresolved issue for individual symbols is whether additional geometric control on a singular measure $\bar\partial f$ implies an exact asymptotic. Test a smooth curve first against the known singular Birman–Schwinger results, then measures supported on sets with different scaling dimensions. The current class criteria quantify over all symbols under a decreasing rearrangement envelope. They cannot yield necessity for each single symbol. Follow the [project handoff](../HANDOFF.md) for research and publication instructions.
