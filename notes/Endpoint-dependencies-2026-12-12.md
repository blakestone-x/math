# Explicit endpoint-count dependency lemmas · 12 December 2026

[Seven-page supplement](../stochastic-wall-transport/sharp/endpoint-count/dependencies/Endpoint-Dependency-Repairs.pdf) · [Editable source](../stochastic-wall-transport/sharp/endpoint-count/dependencies/Endpoint-Dependency-Repairs.tex) · [Proof boundary and review](../stochastic-wall-transport/sharp/endpoint-count/dependencies/README.md)

**Status.** Internally reviewed analytic supplement. Independent
reconstructions and a fresh assembled-source review passed. External specialist
review and formal verification remain outstanding.

The sharp endpoint radius-count theorem is explicitly conditional on its
listed inputs D1--D7. A dependency audit found that D4 combined a global
stability statement with a stronger localized conclusion, while the finite
rounded-grid estimate D5 had not been printed as a standalone lemma. This
supplement proves the two strengthened interfaces without claiming to remove
the parent theorem's other inherited assumptions.

The D4 repair keeps global wall-taper stability as D4a and proves a distinct
localized D4b after strict strip saturation. For the middle multiplier
$\beta$, it defines new projection coefficients and the probability measure
$\mu_\beta$, normalized by its actual projected mass. The argument gives

$$
\|\mathcal K*\mu_\beta-U\|_1=o(L^{-1/2}),
$$

using the strict $o(1)$ Hardy and AM--GM gaps, the half-line spectral gap,
the two-wall normalization, the molecular estimate $M_\varepsilon\le2e^{-A}$
and $A=L^{2/5}=o(\sqrt L)$. A merely bounded strip gap would yield only
$O(L^{-1/2})$ and would not suffice.

For the finite rounded logarithmic grid, the D5 repair proves

$$
\int_{I_d}(|e_h|+e_h^2)\,dx
\le C\left(e^{-3d}+e^{-(y_-+d)}\right).
$$

The proof integrates each positive omitted tail before summing, avoiding a
false factor proportional to the strip length. Nearest-integer rounding gives
the second term, and a direct fixed-window argument supplies a uniform positive
core. With the endpoint construction's $d=3W$ and $y_-=T_0-W$, this becomes
$Ce^{-9W}+Ce^{-(T_0+2W)}$, stronger than the parent D5 estimate.

The supplement does not reprove scalar realization, matched-strip replacement,
global D4a stability, the improved IMS estimate, half-line spectral gap or the
full projector-rank inequality. The endpoint theorem therefore remains
conditional on those explicitly identified inputs.
