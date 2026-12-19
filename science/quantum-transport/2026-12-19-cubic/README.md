# The unique best switch profile at each finite order

> **Follow-up, 19 December.** The [all-order analysis](../2026-12-19-elliptic/README.md) now proposes proofs of the height conjecture and an exact formula for optimal power. The original finite checks remain independent.

**19 December 2026 · Proposed analytic theorem and computer-assisted bounds**

[Brief](brief.pdf) · [Structure](structure.md) · [Spectral identity](identity.md) · [Uniqueness and symmetry](symmetry.md) · [Exact cubic solution](cubic.md) · [Integer certificate](verification.md)

For a reciprocal one-mode switch with two floating probes, how much of its ideal leading power survives a fixed resonance budget? The best normalized transmission probability is **unique, even and realizable with just two commuting permutation matrices**. A pair of additional determinant poles always improves performance. A single extra pole above an even budget never does. This concerns the limiting coefficient near Carnot. The optimal scattering amplitudes need not be unique.

## Precise result

Let $n=\lfloor d/2\rfloor\ge2$, where $d$ counts determinant poles with multiplicity. The [fixed-order reduction](../2026-12-19-resonances/exact-switch.md) and its [upper bound](../2026-12-19-resonances/sharp-order.md) give the limiting maximum power divided by $2K_*\delta^2$ as
$$
 R_n=\max_W \frac{\int_{\mathbb R} W}{2\sqrt3\,\sigma}.
$$
Here $W$ is any real rational function of degrees at most $2n$, $0\le W\le1$, of positive mass and finite second moment. The standard deviation $\sigma$ is taken after normalizing by the mass. The optimum exists. Up to translation and positive scaling the profile is unique. The mass-to-spread result holds independently of the transport model. The ratio $R_n/\pi$ is algebraic.

In particular $R_3=\pi/(2\sqrt3)$, uniquely attained by $4/((x^3-x)^2+4)$ up to translation and scaling. A direct argument handles asymmetric profiles and gives the same answer as the all-degree comparison. The [degree-two result](../2026-12-19-rational-filters/two-pole.md) gives $R_2=2\pi/9$.

| Determinant budget | Fraction of the ideal switch coefficient, rounded |
|---:|---:|
| 4 or 5 | 0.698131700798 |
| 6 or 7 | 0.906899682117 |
| 8 or 9 | 0.967374068637 |
| 10 or 11 | 0.987307319591 |
| 12 or 13 | 0.994649032944 |
| 14 or 15 | 0.997597274887 |
| 16 or 17 | 0.998864721520 |

These imply the first budget reaching 99% is 12. The first reaching 99.8% is 16. The denominator is the ideal switch value, twice the one-channel elastic coefficient. With [unrestricted routing](../2026-12-19-mode-law/README.md) the ideal limit is three times the elastic coefficient. No finite-power or linewidth guarantee follows.

## Why certification is possible

Optimality forces a signed spectral quantity to reach alternating extrema in two separated regions. Joining the sign lists across the positive window edge gives one more forced zero than a nonzero comparison polynomial can have. This gives uniqueness even among all candidates satisfying the necessary polynomial and root conditions. Consequently finding one validated solution of those equations identifies the global optimum. The argument uses elementary alternation, partial fractions, contour integration and real quantifier elimination for the algebraicity corollary. No priority claim is made.

## Reproduce

Run from this directory in Python 3.11 or later with assertions enabled.

~~~sh
python3 -B certify.py
python3 -B check.py
~~~

The first command uses only the standard library. It verifies seven solutions in coefficient boxes of radius $10^{-36}$, the required root order and brackets of width $10^{-20}$ for the optimal fractions. The second uses SymPy, SciPy and NumPy to check the cubic identities and 45 numerical quadratures. To regenerate candidate boxes in a scratch copy, run **python3 -B solve.py** with mpmath, SciPy, NumPy and the sibling resonances folder. Recheck regenerated boxes with the integer certificate.

Earlier [rational profiles](../2026-12-19-resonances/filters.json) supplied initial guesses. A direct polynomial elimination attempt was expensive even for the cubic. Alternation avoids that route. The main next question is whether a closed formula or a stable recurrence yields the optimal polynomials at high order. AI-assisted proposal for independent review.

## Extension through order twenty

The [weighted alternation search](extension.md) gives twelve further [certified intervals](high_check.txt). Forty determinant poles bring the relative loss of the ideal switch coefficient below 1.5 parts per million. Thirty-nine cannot. An [elliptic formula for the oscillation height](elliptic-guess.md) agrees numerically at all nineteen orders. This is a conjecture about an intermediate quantity. The optimal fractions are certified independently of that conjecture.

~~~sh
python3 -B high_check.py
python3 -B elliptic_guess.py
~~~

The check uses only the standard library. The elliptic diagnostic requires mpmath. These results concern the small-deficit limit taken at each fixed order.
