# Complete Bernstein diffusivity for dynamical percolation

This research derives a spectral law for the refresh-rate dependence of dynamical bond percolation diffusivity on every integer lattice dimension. It strengthens the monotonicity and concavity results of [Zuo–Peres, arXiv:2612.47879v1](https://arxiv.org/abs/2612.47879v1), Theorem 1.2.

For dimension d, open-edge probability 0<p<1 and refresh rate μ>0:
- Diffusivity is a complete Bernstein function of μ, with strict alternating signs of every derivative; its deficit from p/d is a compactly supported Stieltjes transform.
- The strict lower bound is pμ/(dμ+1−p), improving the source's pμ/[d(μ+2)]. The upper bound is p/d − [p(1−p)/d²]/[μ+(2+(2d−3)p)/(2d)].
- The first three high-rate coefficients are explicit, with exact signed remainder estimates and an exact symbolic local recursion for every coefficient.
- Below the percolation threshold in every dimension, diffusivity divided by μ converges to an exact positive finite variational coefficient, expressed as the minimum refresh energy of a static corrector.
- At criticality in d≥11, the source's diffusivity order μ^(3/4) implies spectral masses of order x^(3/4) and x^(7/4), and all alternating derivative orders μ^(3/4−k). No exact prefactor is established.

The manuscript credits the classical spectral/operator-pencil machinery, the source's variational formula and critical exponent, the older dynamic-percolation studies, and classical subcritical percolation decay. Independent internal audits passed. No external referee report, formal proof assistant certification, or established original priority is claimed. See manuscript, exact checker, and VERIFICATION.md.


[Manuscript PDF](paper.pdf) · [LaTeX](paper.tex) · [Verification](VERIFICATION.md)
[Exact checker](verify.js)
