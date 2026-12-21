# Research checkpoint · 20 December 2026

**Status.** Proposed solution to [PC-4395](https://github.com/OpenRSI-Foundation/openrsi-physics/blob/0d9ad5609409bde61e0724726ec6e1e8d0531acb/commons/p/PC-004395/index.html) with two proofs and related estimates. AI-generated work with internal adversarial review. External mathematical assessment, a priority determination and formal verification remain outstanding. The [project index](README.md) records prior art, including Kumar's earlier suggestion of an unsteady branching argument. The [first checkpoint](INITIAL-2026-12-20.md) preserves the initial approach.

## The exact claim

Fix a horizontal circle of length $L>0$ and a vertical interval $(0,1)$. Prescribe a bounded divergence-free velocity with zero traces at both walls. Set the bottom and top temperatures to 1 and 0 and solve $T_t+u\cdot\nabla T=\Delta T$. Let brackets denote the long-time limsup of space-time means. The proposed comparison, for all sufficiently large $P$, is

$$
 \sup_{[|\nabla u|^2]\le P}[|\nabla T|^2]\asymp P^{1/3}.
$$

The lower bound holds already for smooth periodic flows. The upper bound is established prior work and is rederived for general time dependence. The heat flux limsup is insensitive to the choice of square-integrable initial temperature. No assumption that a nonperiodic optimum becomes periodic is necessary.

## Audit of the arguments

1. **[Moving squares](moving-squares.pdf).** On a strip of height $H$, normalize by horizontal length and duration only. The staggered clock makes four smaller nominal squares occupy the quadrants of a larger square. The moving test has summable squared gradient costs. Counting both sides of all handoffs gives an absolute error smaller than the bottom loading. Its pairing with the true solution yields a positive lower bound on integrated thermal dissipation. Rescaling gives cost $O(H^3)$ and heat flux at least $cH$. Steps requiring particular care are the odd arrival across the period boundary, the time-reversed upper network, and the fact that the masks change while the fluid is at rest at that station.
2. **[Switching rolls](switching.md).** The sine and cosine phases give a current constant across the interior. The Markov generator controls cross terms through the eigenvalues of products of signs. The conditional evolution identity keeps the endpoint term and uses pre-jump test values. Energy contraction transfers a good finite realization to its periodic solution. Temporal smoothing preserves the cost. This argument uses no packet geometry or assumption of independence between the current temperature and the sign process.
3. **[Time scales](time-scales.pdf).** The obstruction uses a logarithmic function of the low-frequency stream function, localized at each wall. Time translations control the high-frequency tail of the product with the actual temperature. Parseval locates a nonzero band in each layer. The velocity and temperature need not use the same harmonic. The result is stated for smooth periodic flows. The periodic approximation on p. 6 concerns a supremum and need not preserve frequency restrictions.
4. **[Horizontal bands](horizontal-bands.md).** Limiting the velocity to an interval of horizontal modes gives matching upper and lower estimates even at bounded enhancement. An earlier speed profile failed for a band starting at $J=\sqrt H$ and ending at $K=H$. The discarded choice and its growing cost are retained in the note. The corrected profile controls the two ends of the scale range separately.
5. **[Forcing](forcing.md).** A thicker collar and positive Fourier averages impose both cutoffs in one example. Integrated squared curvature and time derivative have sharp order $P^{5/3}$ at full performance. The force upper bounds come from prescribing the momentum residual. The matching force lower bounds require spatially constant pressure. An unrestricted pressure gradient invalidates that lower-bound argument.

## Reproducible checks

| Script and recorded output | What was checked |
| --- | --- |
| [check_clock.py](check_clock.py) · [clock.txt](clock.txt) | Exact swept rectangles at seven parameter choices through depth five, including the depth-zero control. 3,769,071 concurrent piece pairs and 1,586 handoffs. Includes time wraparound and deliberate failures. |
| [check_costs.py](check_costs.py) · [costs.txt](costs.txt) | Polynomial velocity, gradient, divergence and mask identities. Rational bounds give a net load over 0.049 before temperature error. Finite differences at 1,200 local samples and separate quadrature diagnostics. |
| [check_switching.py](check_switching.py) · [switching-checks.txt](switching-checks.txt) | Exact finite sign algebra and generator in 256 states, conditional jump pairing and 7,695 spatial samples. A wrong sign and a missing factor of two are rejected. |
| [check_bands.py](check_bands.py) · [bands.txt](bands.txt) | 1,820 frequency lattices and bands, including 292 single harmonics. Exact ceiling checks, floating-point cost sums and reproduction of the failed profile. |
| [check_resolution.py](check_resolution.py) · [resolution.txt](resolution.txt) | Rational cost powers and handoff margin, 42,025 tensor multiplier cases and 21 polynomial checks of the mean force identity. |

The tests are diagnostics. They cannot certify uniform estimates, existence of a periodic solution or the passage from the stochastic calculation to a smooth deterministic velocity. These depend on the analysis. The first switching diagnostic mistakenly used a plateau angle of one radian. It now uses $\pi/2$ with exact zeros outside the support. The small-scale constants in the moving-square proof are deliberately conservative.

## Next question

Can an externally specified, restricted drive attain full order? One concrete test would prescribe the spatial support of the actuators and require a periodic pressure field, with the force chosen independently of the evolving temperature. A useful first obstruction would bound the force after removing gradient contributions that pressure can absorb. Universal prefactors, finite-power performance, robustness to disturbances and a comparison at fixed pump power are open in this work.
