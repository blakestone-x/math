# Differential constraints and the weak trace ideal at critical Sobolev order

**27 December 2026 · proposed theorems**

[Manuscript](paper.pdf) · [Source](paper.tex) · [Local cancellation and upper bound](upper.tex) · [Counterexamples](lower.tex) · [Restricted frequencies](thin.tex) · [References](references.tex) · [Reviews](reviews) · [Planar starting point](../README.md)

## Question and outcome

Consider the critical potential operator $K_g=P M_{Bg}P$ on the unit-volume flat torus in dimension $d$, where $P=(1-\Delta)^{-d/4}$, $g$ is an integrable field with values in a finite dimensional space $E$, and $B$ is a fixed linear observation of the field. Impose a homogeneous constant-coefficient differential equation $\mathcal L(D)g=0$. At frequency $\xi$, allowed values lie in $\ker\mathcal L(\xi)$. Let $V$ be the intersection of these kernels over all real nonzero frequencies.

The ordinary critical estimate uses $L\log L$. Van Schaftingen's notion of cocancellation, meaning $V=0$, rules out nonzero point masses solving the equation. Corollary 4 gives the following classification for the observed field.

| Algebraic condition | Sufficient integrability |
|---|---|
| $B$ sees some vector in $V$ | $g\in L\log L$ |
| $B$ kills $V$ and sees a vector in a kernel at a frequency of maximal rank | $g\in L\log^{1/2} L$ |
| $B$ kills every kernel at frequencies of maximal rank | $Bg\in L^1$ |

In every row the operator is in weak trace, meaning $s_n(K_g)=O(1/n)$, and the proposed asymptotic is

$$\lim_n n s_n(K_g)=\frac{\operatorname{vol}(B_d)}{(2\pi)^d}\int |Bg|.$$

In the first two rows the specified growth is sharp for every decreasing integrable envelope on the rearrangement of the magnitude of $g$. For each divergent envelope there is even a **compact** counterexample to weak trace membership. In the last row the norm bound extends to finite measures. No common asymptotic for singular measures is asserted. The [flat subtorus calculation](reviews/ap-characteristic-review.md) shows why replacing the density integral by total variation would give an incorrect coefficient.

## Why three answers?

The first row allows the field to concentrate in a fixed direction. The second includes gradients and divergence-free fields in dimension at least two. A localized polynomial integration by parts subtracts the value of a test at any chosen point. Choosing that point by successively following the child containing the most large values yields a count over many scales. The row in the matrix of test functions then costs the square root of the number of coarser levels.

In the third row the Fourier support of the observation is confined to the zero set of a polynomial. Theorem 3 works for a more general quantitative bound on the volume of neighborhoods of the frequency set. A localized smooth projection makes the relevant coefficients decay along every nested chain of cubes. This allows a bound even for the total variation norm of a measure.

The [comparison](references.tex) credits the established Cwikel–Solomyak bound, Ponge's asymptotic for $L\log L$ potentials, Van Schaftingen's characterization, Raiță's potential construction and earlier concentration examples. The coefficient follows from the smooth Weyl law once the appropriate norm estimate is available. The proposed contribution is the classification with its improved domain, the counterexamples and the estimate for restricted Fourier support. External evaluation and priority checks remain open.

## Reproduction and handoff

Run `latexmk -pdf -halt-on-error -outdir=/tmp/constraints-operator paper.tex`. No computer search or unproved numerical input is needed. The manuscript has no Lean verification. The [main handoff](../../HANDOFF.md) carries the repository instructions.

For the next investigation, characterize frequency sets for which all supported finite measures obey the total variation estimate. The tubular condition is sufficient. Test unions of increasingly thick annuli far apart before conjecturing a converse. The present proof uses a positive power of the thickness ratio both for the rank count and for the residual sum of squares. At a logarithmic decay rate these summations need separate checks.
