# Critical survival in a heavy-tailed Derrida–Retaux system

**26 December 2026 · First research checkpoint · AI-assisted proof proposal for review**

[12-page manuscript](paper.pdf) · [Editable LaTeX](paper.tex) · [Assumptions and proof](scaling.md) · [Review and reproduction](review.md) · [Current handoff](../CURRENT.md)

Imagine pooling resources from two groups and charging one unit, then repeating with independent groups at every level. What is the chance that anything is left after $n$ levels? At the critical balance, changing only the frequency of exceptionally large starting amounts can change the leading survival constant. For a particular exponent of three, the proposed probability is asymptotic to $1.5/n^2$.

**Correction and follow-up.** The binary power-law result was already proposed in public drafts by Zhang and Cui and Bo Chen on 17 December. See the [renewed comparison and errata](../2026-12-26-survival-limits/README.md#correction-and-literature-comparison). The [subsequent classification](../2026-12-26-survival-limits/README.md) addresses arbitrary subsequences, survival windows and the exact range of singular components.

## Claim under review

Let $X_{n+1}=(X_n^{(1)}+\cdots+X_n^{(m)}-1)^+$ in distribution, with independent copies, integer $m\ge2$, nonnegative integer initial law, and $(m-1)\mathbb E[X_0m^{X_0}]=\mathbb E[m^{X_0}]<\infty$. For $c>0$ and the **entire** range $2<\alpha\le4$ the proposed conclusion is

$$
 \Pr(X_0=k)\sim c\,m^{-k}k^{-\alpha}
 \quad\Longrightarrow\quad
 n^2\Pr(X_n>0)\longrightarrow\frac{\alpha(\alpha-2)}{2(m-1)^2}.
$$

For $m=2$ the target is [Chen, Dagard, Derrida and Shi, equation (50)](https://arxiv.org/pdf/2001.00853#page=12), also [Chen, Hu and Shi, equation (1.5)](https://arxiv.org/pdf/2108.05610#page=4). The predicted constant and continuum profile are prior work. The proposed contribution is a proof that the actual discrete recursion selects this profile, including an exact product constant, uniform local limit, and a distinction between smooth and sparse tails. See [scope and prior work](context.md).

## How the argument works

1. [Center and subtract](scaling.md). Track the generating function at two nearby points. Their difference retains a finite signature of the initial law even when an individual response diverges.
2. [Use an inverse theorem](canonical.md). Convert that signature into the boundary data of a canonical system. A theorem of de Branges identifies the system. An extra differential relation fixes the time coordinate and rules out different limits along different subsequences.
3. [Count possible meeting times](lattice.md). A pair of inputs at fixed shifted positions can merge into a chosen output at only one time. This lets us pass from averaged information to individual integer probabilities.
4. [Test the limits of the assumptions](tails.md). For general regularly varying truncated tilted third moments with index below one, the argument needs no additional bound on single atoms. At every index from one up to but excluding two we construct laws with the same weak scaling but unbounded scaled survival along a subsequence.

## What has been checked

Separate internal mathematical reviews examined the three main steps and the tail extension. Exact checks on 12 laws cover 504 positive-site recursions. A second program checks algebra and the singular boundary constants. These are diagnostics. The [fresh end-to-end review and renewed search](../2026-12-26-survival-limits/README.md) led to corrections in the manuscript and the priority discussion. There is no claim of external review, Lean certification or worldwide priority.

[Exact lattice checks](check_lattice.py) · [Transform checks](check_scaling.py) · [Finite-scale experiment](experiment.py) · [Run transcript](checks.txt)
