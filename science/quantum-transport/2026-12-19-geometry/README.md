# The geometry of optimal rational energy windows

**19 December 2026 · Proposed analytic results and exact finite certificates**

[Brief](brief.pdf) · [Paper](paper.pdf) · [Normalization](opening.md) · [Resonance disks](pole_centers.json) · [Verification](verification.md) · [Previous elliptic study](../2026-12-19-elliptic/README.md)

The [all-order power formula](../2026-12-19-elliptic/optimum.md) gives the limiting power fraction of the best rational switch. Where must the filter put the resonances that achieve it? We find an exact index for every pole, a strict bound on its distance from the center and a limiting rule for the narrowest resonances. A finite certificate independently locates **all 209 scalar resonances counted across orders 2 through 20**, each in a disk of radius $10^{-15}$ in normalized energy.

![Conjugates of the resonances at orders 4, 8 and 20, with profiles near the edge](geometry.png)

The arc has unit radius. The plotted points are the complex conjugates of the lower poles. Some markers overlap at the edges. The curves use polynomial box centers.

## Exact geometry

Take a real rational probability $W$ of degrees at most $2n$ maximizing the integral of $W$ divided by $2\sqrt3$ times its standard deviation after mass normalization. Center and rescale the maximizing profile so $\sqrt3\sigma=1$. Use the established representation $W=Q^2/(P^2+Q^2)$ with real polynomials and write $x_{1/2}>0$ for its half-transmission point.

* The [pole index](pole-map.md) gives a complex analytic function $G$ whose real targets $1/2<c<(n+1)/2$ have unique simple preimages in the first quadrant. Integers locate conjugate resonances and half-integers locate the nonreal solutions of $P^2=Q^2$. Reflection and one boundary point complete the lists.
* The [disk theorem](disk.md) puts **every resonance strictly inside $|z|<x_{1/2}<1$**. The simple lower roots of the spectral factor each have multiplicity two in the determinant of the commuting switch. For the polynomial family $P+tQ$, the largest open disk centered at zero in $t$ guaranteeing all roots in $|z|<1$ has radius $P(1)/Q(1)$.
* Index the positive perfect transmission points $a_j$ and perfect rejection points $b_j$ moving away from the edge $x=1$. They interlace after inversion, $1>a_1>1/b_1>a_2>1/b_2>\cdots$. This gives a unique tridiagonal Jacobi matrix representation. Its first diagonal entry tends to $4/\pi^2$. A moment series and a density formula determine every fixed limiting coefficient. The [normalization limit](endpoint.md) is $Q(0)\to\exp(-7\zeta(3)/\pi^2)$.

## High-order scales

Let $s=\pi\sqrt{n/2}$ and let $\kappa$ be twice the [alternating height](../2026-12-19-elliptic/height.md), so $\kappa\sim16e^{-s}$. The asymptotic constants below are shown rounded.

| Quantity in normalized energy | Leading asymptotic |
| --- | --- |
| Smallest absolute imaginary part of a resonance | $1.32702\,\kappa$ |
| Distance from $x=1$ to the first perfect transmission point | $2.23083\,\kappa$ |
| Distance from $x=1$ to the first perfect rejection point | $2.23083\,\kappa$ |
| Edge slope $W'(1)$ | $-2/(\pi\kappa)$ |
| Inward half-transmission shift $1-x_{1/2}$ | $4(1-R_n)/3$ |

Here $R_n$ denotes the scalar optimum, equal to the fraction of the ideal leading switch coefficient in the fixed-order transfer. [Real extrema](roots.md) and [complex resonances](poles.md) give implicit equations for the constants, an edge profile with a finite-order correction, and uniform large-index formulas for both lists. The real and complex scales follow different quantization laws. A physical translation and rescaling of energy must also be applied to the pole data. Increasing the rational degree requires progressively smaller resonance widths. The mathematics alone does not establish manufacturing tolerances.

## Reproduction

Run from this folder next to [2026-12-19-cubic](../2026-12-19-cubic/README.md) with assertions enabled. Python 3.11 or later is suitable.

```sh
python3 -B disk_check.py
python3 -B roots_check.py
python3 -B poles_check.py
python3 -B geometry.py
```

The first command uses the standard library. It [rechecks the polynomial boxes and proves](verification.md) reciprocal interlacing, simple-root disks and the strict half-power radius bound at all nineteen orders. The numerical centers in [pole_centers.json](pole_centers.json) use the grid $10^{-30}$ with an independently certified radius of $10^{-15}$. The nonnegative real sides of the **upper** roots are listed, including the imaginary-axis point when present. Reflect across the imaginary axis, then conjugate for the lower resonances.

The other checks require NumPy, SciPy and mpmath. They compare the asymptotic formulas with nominal polynomial data. The complex integral target residuals stay below $6\times10^{-14}$ at the tested first-quadrant roots. See the [integer output](disk_check.txt), [real diagnostics](roots_check.txt), [complex diagnostics](poles_check.txt) and [independent index checks](geometry.txt). These finite computations cannot establish the unbounded-order claims.

Optional regeneration uses `python3 -B pole_centers.py` for Newton seeds and converged centers, `python3 -B figure.py` with Matplotlib for the plot, and `python3 -B paper.py` with Pandoc and pdfLaTeX for the paper. After regenerating centers run the integer checker again.

This AI-assisted research draft depends on the earlier scalar structure and elliptic continuation arguments. Independent review of the branch choices, winding count and high-order estimates is particularly useful. No claim of historical priority or external peer review is made.
