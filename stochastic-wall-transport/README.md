# How much heat can random stirring transport?

**Updated proof proposals for independent review · 12 December 2026.** These are AI-generated mathematical arguments with internal adversarial checks. External review and priority assessment are pending.

**Update at $B=100$.** The [integrated paper and exact checks](sharp/README.md) resolve the earlier overlapping three- and four-dimensional bounds. They give $S_2<S_3<S_4=S_5=\cdots$ at this budget, identify each active radius and show that three and four dimensions need different spectra. [Interval comparisons and review record](../notes/Heat-spectrum-2026-12-12.md)

The Nusselt number $\mathrm{Nu}$ measures heat flow between plates relative to conduction alone. We ask how large it can get when the statistics of stirring can be chosen, subject to restrictions. Two ways of limiting the stirring give different answers. The most direct comparison with an existing theorem is in the first paper.

## Prescribed temperature fluctuations driving Stokes flow

[Six-page paper](stokes/Stokes.pdf) · [LaTeX](stokes/Stokes.tex) · [Independent kernel check](stokes/check.py) · [Output](stokes/result.txt)

In [Flandoli, Lange and Nobili, Theorem 1.1](https://arxiv.org/pdf/2611.41098) the heat is carried by a random velocity obtained from the Stokes equations. In Case 2, the amplitude and horizontal correlation of the temperature fluctuations obey different bounds near the plates and in the interior. The authors obtain an upper bound of order $\mathrm{Ra}^{1/3}+\sqrt{\mathrm{Ra}\,\eta}$, where $\mathrm{Ra}$ measures forcing and $\eta$ is the relative thickness of the fluctuation layer. We get matching upper and lower bounds, up to constants, for the supremum over that class.

$$
\sup(\mathrm{Nu}-1)\asymp \min\{(\mathrm{Ra}\,\eta)^2,\sqrt{\mathrm{Ra}\,\eta}\}.
$$

For example, if $\eta=1/\mathrm{Ra}$, the earlier estimate allows growth like $\mathrm{Ra}^{1/3}$. Our bound stays constant. A smooth covariance realizes the predicted order. If forcing in the bulk is set to zero, the maximum total flux has order

$$
1+\min\{\sqrt{\mathrm{Ra}\,\eta},\,\mathrm{Ra}^2\eta^{10}\}.
$$

The same proof gives a formula for arbitrary bulk amplitude. Fixed decay exponents are essential to the meaning of the implicit constants. The model prescribes the fluctuation covariance. It leaves open how a genuinely coupled turbulent fluid chooses its own statistics.

## Prescribed velocity under a gradient budget

| Result | Argument and artifacts |
|---|---|
| Maximum flux, resolution limit and number of scales | [Main paper](paper/Heat-Transport.pdf) · [Source](paper/Heat-Transport.tex) · [Experiments](heat/heat-notes.md) |
| Convergence of the next bounded term | [Supplement](paper/Splicing.pdf) · [Source](paper/Splicing.tex) · [Symbolic integrals](paper/check_splicing.py) |
| Classification of exact optimizers and independent drivers | [Paper](../transport-extensions/rank/Noise-Rank.pdf) · [Source](../transport-extensions/rank/Noise-Rank.tex) |
| When an extra dimension increases optimal flux | [Dimension theorem](dimension/Dimension.pdf) · [Proof and integer checks](dimension/README.md) |
| Quantitative enclosures at two finite budgets | [Proof and reproduction](../transport-extensions/finite/README.md) · [Verifier](../transport-extensions/finite/check.py) · [Second elimination](../transport-extensions/finite/audit_dual.py) |

The [passive model](https://arxiv.org/pdf/2611.41078) gives an effective conductivity $I+\frac12\sum_j u_j\otimes u_j$. A vertical trial temperature lowers the general fixed-shape upper exponent in Corollary 1.1 from $2/3$ to $1/2$ under its derivative summability, including nonzero mixed covariance.

The main paper separately lets the shapes change and limits the sum of their integrated squared gradients to $B^2$. For unit height, diffusivity and temperature drop, horizontal periods $2\pi$ and area-normalized integrals, we obtain

$$
\mathcal N(B)=\max\mathrm{Nu}\sim\frac{B^2}{256\log^2 B}.
$$

The [earlier insertion argument](../transport-extensions/Scales-and-limits.pdf) establishes convergence and bounds the limiting term. The new proof compares both directions and gives a quantitative rate. With $16T e^T=B^2/2$, the supplement gives $B/(16\sqrt{\mathcal N(B)})=T/2+c/8+O(1/T)$, with a finite dimension-dependent constant. The value of $c$ remains open. Fine horizontal structure reduces resistance at the plates but costs gradients. The main paper shows where limited resolution changes the answer. The driver paper proves that an exact optimizer using $N$ distinct active radii needs between $N+1$ and $2N$ independent real fields, with equality at $2N$ in a two-dimensional slab or for $N\le 2$.

| Gradient budget $B$ | Earlier reweighted trial flux | Certified lower endpoint | Certified upper endpoint | Relative gap |
|---:|---:|---:|---:|---:|
| 100 | 8.727 | 11.050157 | 11.061708 | < 0.105% |
| 1,000 | 233.8 | 271.652662 | 271.871430 | < 0.081% |

The [earlier enclosures](../transport-extensions/finite/README.md) were replayed with both pairs of checkers. The endpoints use integer arithmetic and an analytical control of all omitted functions and frequencies. The earlier trials are floating-point computations. The ratio between the two endpoints measures uncertainty about the mathematical optimum. It says nothing about experimental error in a physical apparatus.

## Referee checklist

1. Check the covariance hypotheses, Fourier normalization and single-mode bounds in the [Stokes paper](stokes/Stokes.tex). In particular, the lower example must work at every height with one covariance. The calculation in Section 4 uses a full finite band of frequencies.
2. Check the clamped Fourier energy, simultaneous two-wall estimate and nonoverlapping allocation of the cost in [the main paper](paper/Heat-Transport.tex). For the radius count, check the frequency-localized matrix estimate on full rectangles.
3. Test scaling in both directions in the [convergence proof](paper/Splicing.tex), including the small nominal radii that round up to one. In [the driver proof](../transport-extensions/rank/Noise-Rank.tex), check ties of sums of radii and the unique pole after differentiation. The exact count for larger sets of shells in higher dimensions remains open.
4. Reconstruct the Hermite remainder bound, dual normalization, rounding direction, midpoint cancellation and continuous-frequency interpolation in [the finite-budget proof](../transport-extensions/finite/README.md). The second elimination shares the piecewise constant test function. Neither implementation replaces a proof of the analytic reduction.

## Replay

From this directory, use Python 3 with assertions enabled. The first six commands need only the standard library. Run the numerical fitting scripts in a separate working copy to preserve the supplied data.

~~~sh
python3 heat/certify_J.py heat/J-witness.txt
python3 heat/check_J.py heat/J-witness.txt
(cd ../transport-extensions/finite && python3 check.py 100 1000)
(cd ../transport-extensions/finite && python3 audit_dual.py)
(cd ../transport-extensions/finite && python3 lower.py)
(cd ../transport-extensions/finite && python3 lower_bernstein.py .)
python3 stokes/check.py
python3 paper/check_splicing.py
~~~

The last two commands use packages in [requirements.txt](requirements.txt). Build each paper by running pdfLaTeX twice in the directory containing the source. The main paper uses the supplied [figure](paper/scales.pdf). To regenerate it, run weighted.py and then figure.py from the heat directory. Both [integer checks](heat/certificate.txt) give $2.335736\le J\le2.336675$ for the resolution constant. The proof dependencies and remaining questions are recorded in the [dated checkpoint](../notes/Stochastic-heat-2026-12-12.md) and [literature comparison](prior-art.md). To check new and revised files, run `sha256sum -c SHA256SUMS-20261212` in this directory.
