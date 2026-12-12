# Stochastic heat transport between plates

**12 December 2026 · AI-generated manuscript for independent review**

[Manuscript](paper/Heat-Transport.pdf) · [LaTeX](paper/Heat-Transport.tex) · [Computational methods](heat/heat-notes.md) · [Integer certificate](heat/certificate.txt)

How much heat can random stirring move between plates if sharp spatial changes cost more? For the closed mean equation with conductivity $I+\tfrac12\sum u_j\otimes u_j$, the proposed answer under an area-normalized squared gradient budget $B^2$ is

$$
\frac{B}{16\sqrt{\max\mathrm{Nu}}}=\log B-\tfrac12\log\log B+O(1).
$$

The model has unit height, horizontal periods $2\pi$, unit molecular diffusivity and temperature drop, and smooth divergence-free no-slip modes. Section 2 also treats the fixed-shape case from [Flandoli, Lange and Nobili](https://arxiv.org/abs/2611.41078). The main optimization allows changing the mode shapes and charges for gradients. It does not settle deterministic turbulence or buoyancy-driven convection.

The most delicate steps are the simultaneous localization at both walls, separating the two parts of the cost when horizontal resolution is restricted, and the projector estimate counting active Fourier magnitudes. The one-wall identity is a specialization of [Whitehead and Doering, Appendix A](https://arxiv.org/pdf/1104.2792). Applying the full cost to each wall separately loses a factor of two.

## Check the evidence

Run the two independent integer calculations with Python 3 and assertions enabled. Both give $2.335736\le J\le2.336675$ for the half-line curvature problem. The supplied input bypasses the floating-point search that generated it.

~~~sh
cd heat
python certify_J.py J-witness.txt
python check_J.py J-witness.txt
~~~

For the numerical comparisons, use [the tested dependencies](requirements.txt) and the commands in the methods file. To regenerate the figure, run weighted.py then figure.py from the heat directory. Run pdfLaTeX twice in the paper directory to rebuild the manuscript. The computations concern the mean equation. Only the integer enclosures are certified numerical bounds. The analytic arguments await independent expert review.
