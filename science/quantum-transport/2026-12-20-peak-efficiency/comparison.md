# The efficiency ceiling at peak power

**Proposed analytic results.** A fixed two-terminal engine transmits particles elastically. The two lead potentials are adjusted independently for maximum electrical power. How efficient can the engine be at that setting, allowing the spectrum to be chosen freely? A positive stationary point in the interior already satisfies the upper bound. Neither the height nor the shape of the filter may change while the potentials are optimized. There is no auxiliary heat current.

For Fermi statistics the single sharp line is an upper bound for every admissible fixed nonnegative spectrum. Equality requires a line. The corresponding single-line voltage, by contrast, [can be exceeded](../2026-12-20-voltage-limit/README.md). The efficiency theorem uses both stationary equations and a supporting inequality that remains valid where particles flow against the useful current.

For Bose statistics the exact supremum is $1-\sqrt{T_C/T_H}$, the Curzon–Ahlborn value. Every interior positive-power stationary point lies strictly below it. Chemical potentials here must be below the lower edge of transmission. This is important in interpreting a filter whose tiny lower interval changes the allowed domain.

## What was known and what is tested here

* Esposito, Lindenberg and Van den Broeck, [EPL 85, 60010 (2009)](https://arxiv.org/abs/0808.0216), Eqs. (10), (16) and (17), give the power and stationarity equations for a single electronic level, up to a prefactor.
* Luo, Liu and Qiu, [Efficiency at maximum power of thermochemical engines with near-independent particles](https://arxiv.org/abs/1602.08630), Fig. 2 and Eqs. (7)–(8), studied rectangular filters and suggested the Curzon–Ahlborn value for the narrow Bose filter. Their Fig. 3 compares the three statistics. The comparison here proves a strict Bose bound valid across arbitrary spectra, establishes the limiting supremum and interpolates the ordering of the three laws continuously. It makes no general monotonicity claim for the efficiency of every family of rectangles as its width varies.
* Whitney's [finite-power analysis](https://arxiv.org/abs/1408.3348) optimizes the spectrum under a power constraint. Here the specified power must itself be maximal over both lead potentials for the chosen device. The stationarity equations impose extra restrictions. Those two frontiers have different high-efficiency limits.

## Numerical landmarks

The [interval calculation](limits.py) at $T_C/T_H=1/2$ gives these limiting efficiencies at peak power. Carnot efficiency is 50% at this ratio.

| Distribution | Efficiency ceiling |
|---|---:|
| Bose–Einstein | 29.2893218813% |
| Maxwell–Boltzmann | 29.5308054575% |
| Fermi–Dirac | 29.6330769314% |

The maxima in this comparison are taken separately on each device. Full-transmission intervals that narrow to a line approach these values with vanishing power. For a measure with an atom of fixed mass a single energy can carry finite power in the Fermi and classical models. That idealization does not obey a bounded one-channel transmission density.

For the replay use the signs in the monotone single-line equation of the statistics chapter. For $\rho\ne-1,0$ bisect in $a$ using
$$
   x=\log\frac{|\rho|(1+a)}{|1-a|},\qquad
   y-x=\log\frac{b+ra+s}{b+ra-s},\qquad
   x-\frac{r(y-x)}s=\frac2{a+b}.
$$
The orientation reverses for negative $\rho$. Check both bracketing signs, evaluate the efficiency by interval arithmetic, and accept a rounded entry only if both endpoints round identically. The endpoints for Bose and classical statistics use the closed formulas. The [output](limits.txt) gives efficiencies as fractions. See the [integer interval routines](../2026-12-20-optimal-bias/frontier.py) for outward rounding, square roots here using integer square root.
