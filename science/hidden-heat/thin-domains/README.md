# Vanishing flux errors and growing peak error

**Research draft · 27 December 2026.** [Paper](Heat-in-three-dimensions.pdf) · [TeX](Heat-in-three-dimensions.tex) · [Power estimates](powers.md) · [Script](verify.py) · [Recorded checks](verification.txt)

Two materials occupy exactly the same three-dimensional body. They have unit heat capacity and scalar conductivities in $[1,1+\varepsilon]$. Their shared boundary has small contact patches with unit Robin exchange and insulation elsewhere. One can vary the temperature over these patches in space and time, observe the flux density there and generate heat uniformly in the interior.

The proposed theorem gives the worst peak ratio minus one, up to absolute constant factors, as

$$
\varepsilon\sqrt{\log N}+\varepsilon^2\log N,
$$

when the dimensionless size $1+|\Omega|/\rho^3$ is at most $N$. Here $\rho$ is a uniform Lipschitz chart radius as defined in Section 1. The upper bound is unconditional in this model. The lower construction uses the graph theorem and walk estimates of [The degree threshold for hidden heat](../sparse/Hidden-heat-II.pdf). It allows contact flux discrepancies at most $\varepsilon N^{-1/124}$ over the stated bounded drives, uniformly in time. The supplemental note tracks this conservative exponent.

**The continuum agreement is approximate.** The geometry is shared within each pair, but has increasingly small features along the sequence. There is no fabrication threshold, assertion of exact measurement equality or claim about visibility of all modes. A separate 14-room version has a limiting peak ratio of $13/12$ and uses only a finite matrix calculation as graph input.

Use Python 3 with assertions to run the verification script. It checks the switches, 14-room graph and the elementary routing, without simulating a PDE. The manuscript builds with `sh compile.sh`. [Figures](drawing.py) can be regenerated with NumPy and Matplotlib.

The analytic argument awaits external review. The next question is whether a comparable divergent ratio is possible under exact contact agreement in a scalar continuum model.
