# Exact interior temporal-strip variance: a universal squared-density law

A follow-on to Himwich, [Optimal Concentration for the Directed Landscape](https://arxiv.org/abs/2612.49129v1), and the [signed-response precursor](https://github.com/blakestone-x/math/tree/0e1f00e0fd2a1013bb54a455ab1ec7d8af3a7f88/Probability/Kelvin-Himwich-Directed-Landscape-Exact-Temporal-Boundary-Variance-Scaling-20261231).

## Main theorem

For a fixed finite list of passage values (F_i), a twice differentiable observable (Phi(F)) whose derivatives have polynomial growth, and a shrinking strip of width (epsilon) tending to an interior time (a_0), the derivative-weighted geodesic measure
[
 
u(dz)=sum_i mathbb E[partial_iPhi(F),1_{{pi_i(a_0)in dz}}]
]
has a Lebesgue (L^2) density (w). There is a finite positive universal constant (kappa) for which
[
 epsilon^{-4/3}operatorname{Var}(mathbb E[Phi(F)midmathcal F_{a,b}])
 longrightarrow kappa int |w(z)|^2,dz.
]
This identifies the exact leading coefficient and gives both directions of the sharp-order noncancellation criterion. If the signed density is identically zero, the explained variance is smaller than the sharp single-passage order.

The proof strengthens strip-localization errors to the correct conditional covariance norm scale, establishes strong signed microscopic tangent densities retaining the macroscopic maximizing position, and uses spatial mixing to identify the universal covariance-integral constant. No numerical value for that constant is claimed. The full product conjecture still requires proving nonvanishing of the response for every specified product and endpoint list.

## Files and status

- `paper.tex`, `paper.pdf`: complete analytical argument.
- `VERIFICATION.md`: independent internal mathematical verification and source scope.

Both independent analytical checks passed. External mathematical review and priority assessment remain open. No numerical simulation or formal theorem prover is claimed.

[Standalone manuscript (PDF)](paper.pdf) · [LaTeX source](paper.tex) · [Verification](VERIFICATION.md).

