# Which car parked last?

**26 December 2026 · Probability · Candidate theorems with proofs and internal checks**

[Read the 18-page paper](paper.pdf) · [LaTeX source](paper.tex) · [Refining grids](lattice-supplement.md) · [Literature review](literature.md) · [Research log](checkpoint.md) · [Reproduce the experiments](checks/README.md)

Imagine a photograph of a street on which identical cars tried to park at uniformly random positions. A car stayed if it fit. Eventually no more could park. You know all the positions exactly. Which car was last?

**Add the empty lengths on both sides of each car. Guess the car with the smallest sum.** In the continuum, as the street grows, the best possible success probability using the entire photograph approaches

$$
\int_0^\infty \frac{z e^{-z}}{z+e^{-z}}\,dz
=0.555228458706143\ldots
$$

The rule attains that limit. Near the end, each remaining space can take only one car. Its range of successful starting positions determines how fast a proposal finds it. The wait is still random. Smaller targets wait longer on average and routinely lose the race to finish last.

## The surprising limit of that explanation

The final spacing can tell two opposite stories. A car could have squeezed into a narrow opening. Or it could have been there early, with two later cars squeezing in beside it.

Five cars already show the conflict. On a street six car lengths long, give the middle car total slack $1/r$ and its two neighbors total slacks $r^{-a}$ and $r^{-b}$, splitting the middle slack equally and balancing the end gaps as in Section 5.1. For $0<a,b<1$ the middle car is uniquely tightest for large $r$. Yet its conditional probability of being last tends to **one** if $a+b<1$, **zero** if $a+b>1$, and **162/187** at equality. The general rule selects sets of nonadjacent late cars that maximize the sum of their shrinking-width exponents.

On a random long street the same dividing line controls the accuracy of a model for the **whole late history**. Give each car an independent exponential time of rate equal to its observed slack. Keep the identities and actual times above a cutoff $t$, hiding all earlier times. Use unit car length and Poisson attempts of intensity one per unit length per unit time. If $D_L(t)$ is total variation distance between this approximation and the true time law conditional on the photograph, the proposed limit is

$$
 \lim_{L\to\infty}\mathbb E D_L(A\sqrt L\log L)
 =1-\exp\left(-\frac{e^{-2\gamma}}{16A^2}\right),\qquad A>0 .
$$

Here $\gamma$ is Euler's constant. The error vanishes above that scale and tends to one below it. The paper also gives its random limiting distribution at the transition. A direct count of misleading local patterns overestimates the exponent by a factor of two. An entropy estimate explains the missing half.

## What else follows

- **Grid resolution matters.** The spatial process of late arrivals has a common Poisson time coordinate for every grid sequence, including continuous parking. Completion crosses from a Fréchet law to Gumbel. The best probability of identifying the individual last car falls to zero for every fixed grid. Section 8 gives a local correction for the history model and an exact dimer calculation.
- **A largest-gap prediction becomes unconditional in the proposed proof.** Near-unit gaps on either side of one car length converge together to a spatial Poisson process. This supplies the largest-gap conclusion proposed with a dependence hypothesis in [Kumar, Theorem 7.7](https://arxiv.org/abs/2608.22671), and sharpens the scale bounds of [Dong and Mani](https://arxiv.org/abs/2210.10088).
- **A tiny gap has a different history.** The logarithm of its creation time divided by the logarithm of street length approaches a uniform variable for the smallest gap. The limiting time, largest-gap deficit and minimum gap separate after rescaling. A finite-size error led us to count cars creating tiny gaps, since a single car can create two. A fresh 30,000-street test at the corrected threshold gave 63.17% against a prediction of 63.21%.

## Evidence and limits

The [prior-art review](literature.md) credits established kinetics, arrival-history observations, latent-time likelihoods, heuristic scaling and prior marginal gap results. The conditional transition and optimal recovery law are the main novelty candidates. No assertion of priority or external peer review is intended.

| Evidence | What it supports |
| --- | --- |
| [Conditional-law audit](independent-audit.md) and [lattice supplement](lattice-supplement.md) | Reconstruction of the continuum critical proof and its extension to shrinking meshes |
| [Extremes audit](extremes-audit.md) | Boundary estimates, close pairs, inference and the minimum-gap approximation |
| [Path and grid review](grid-review.md) | Weighted selection, fixed-grid correction and a further generating-function derivation of the excess mean |
| [Numerical enclosure](checks/enclose.txt) | Arithmetic bounds for the displayed integral by outward rounding and a derivative estimate |
| [Computations](checks/README.md) | 128,000 simulated streets, 3,051 exact small layouts, 2,940 weighted families, dimer transfer and rational five-car checks |
| [Lean 4](formal/README.md) | Deterministic lattice geometry, overlap counts, greedy characterization and witness enumeration |

The probability limits are mathematical arguments subject to review. The Lean modules verify discrete structural lemmas only. Simulations check predictions at finite sizes. All audits here are internal.

## Replay

Run the following from this directory with Python 3, NumPy, mpmath, a C++17 compiler, Lean 4.19.0 and a LaTeX installation with latexmk and TikZ. The three workflows are independent.

~~~sh
sh checks/replay.sh
sh formal/check.sh
sh build.sh
~~~

The [next question](checkpoint.md) is how much of the information survives when the photograph has finite resolution.
