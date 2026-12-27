# Hidden heat in a spherical shell

**Research draft · 27 December 2026.** [Paper](Heat-shell.pdf) · [TeX](Heat-shell.tex) · [Interval check](verify.py) · [Decoder](pulse.py)

A hollow sphere has inner radius 1 and outer radius 2. Both surfaces are held at a common controllable temperature. The material has known unit heat capacity and an unknown smooth positive radial conductivity. Heating is uniform throughout the volume. A single meter sums heat leaving the two surfaces.

## What that meter misses

The paper classifies all materials with the same complete time response as conductivity one. They are in bijection with the finite and cofinite subsets of the positive integers. Each membership decision exchanges two endpoint slopes at one decay rate after the specified normalization. Fixing both surface conductivities to one leaves every finite subset possible. Even among conductivities uniformly close to one, the steady hottest temperature can lie on either side of the homogeneous value.

The two examples below have the same exterior measurements and the same surface conductivities. The values are for unit generation and zero wall temperature.

| Exchanged index | Enclosure of the true steady maximum |
|---|---|
| 1 | 0.123284973887 to 0.123284973888 |
| None | 0.126624755140 to 0.126624755141 |
| 3 | 0.127784222313 to 0.127784222314 |

Every radial mode appears. Spherical symmetry hides angular modes. A separate example with a diagonal tensor on a rectangular box has simple spectrum and all modes visible. There are also matched pairs with a peak difference linear in a small change in conductivity near a fixed background.

## What an extra reading buys

Measure the inner surface separately. The steady excess detects any departure from the homogeneous material but gives the same number for exchanges at 12 and at the pair 15, 20. A timed rectangular pulse is injective with exact readout. Its large-index precision requirement motivates the shaped pulse in Sections 11–12.

For a requested resolution of $M$ decisions, the latter protocol identifies the first $M$ exchanges in the presence of any remaining tail. The tolerable worst-case absolute readout error has optimal order $2^{-M}$ for one scalar inner reading with effective source bounded in magnitude by 40. The formula uses dimensionless units and the current is divided by $4\pi$. The input can be realized by nonnegative generation and a known change in common wall temperature. Model error, imperfect actuation and imperfect knowledge of the reference are outside this guarantee.

## Reproduction

- Run `python3 -B verify.py` with assertions enabled for the [rational enclosures](verification.txt) of the peaks, a derivative and the box comparison.
- Run `python3 -B pulse.py` with SciPy for a [decoder demonstration](pulse.txt). It checks the rational tail calculation and compares transform weights with quadrature. It performs 66,632 noisy decodes at seven resolutions. Prefixes through length 12 are exhaustive at the chosen test lengths. Larger cases are sampled. The synthetic readings use a truncated tail and double precision. This is a check of the formulas. The error proof accounts for the infinite tail.
- Run `sh compile.sh` for the manuscript. The optional [plot source](figure.py) uses NumPy and Matplotlib.

The analytical arguments are proposed proofs. Independent peer review and a comprehensive priority search are outstanding. How large can the peak ratio actually get in this class? Can one include arbitrary reference materials with invisible radial modes?
