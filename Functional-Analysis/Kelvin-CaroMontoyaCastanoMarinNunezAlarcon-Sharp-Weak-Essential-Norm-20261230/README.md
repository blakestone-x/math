# A sharp weak essential norm inequality beyond metrizable compact domains

We prove `||T*||_w ≤ ||T||_w ≤ 2||T*||_w` for bounded operators between spaces of continuous functions on compact Hausdorff spaces under either of two hypotheses:

* Every finite positive Radon measure on the domain compact space has separable L¹ (countable Maharam type).
* The representing family of measures is weak-star separable. This includes arbitrary compact domains when the codomain compact space is separable, and arbitrary domain/codomain pairs for operators with norm-separable range.

The argument uses a metrizable quotient capturing the densities of weakly compact approximants, a fiber-product regular averaging lift, and an original-space total variation estimate for stopped approximations. It works over real and complex scalars. A nonmetrizable example for the first hypothesis is the double-arrow compactum.

## Prior work and limitations

Caro-Montoya, Castaño-Marín and Núñez-Alarcón, [arXiv:2612.00483v1](https://arxiv.org/abs/2612.00483), Theorem 1, proved the sharp factor two for metrizable domain compacta and arbitrary compact Hausdorff codomain. Their balanced clopen stopping, threshold averaging, and Milutin reduction are the proof architecture here. Their Corollary 6 identifies the weak essential norm of the adjoint with the De Blasi measure of the representing family for all compact Hausdorff pairs, using Acuaviva–Nasseri [arXiv:2508.21543](https://arxiv.org/abs/2508.21543). The latter already establish equality for extremally disconnected codomain spaces.

The optimality example is exactly the source's construction, whose applicability extends to any ordered pair with nontrivial convergent sequences in both spaces (the operator has separable range). We make no assertion of sharpness for pairs without those sequences, no assertion for all operators between all nonmetrizable compacta, and no claim to the original factor-two theorem or original Calkin minimality result.

## Verification status

Two independent analytic reviews reconstructed the control measure argument, density capture, regular averaging, balanced filtration and stopped original-space estimate; both passed. The norm-separable range condition is justified by restricting evaluation functionals to the separable closed range span and taking their continuous weak-star image. No numerical or machine-formal proof is claimed. This manuscript has not yet undergone external peer review. The source was rechecked at v1 and targeted recent and older equivalent-phrase searches did not expose the exact extension; priority remains provisional.

[Editable proof](manuscript.tex) · [PDF](manuscript.pdf) · [Verification](VERIFICATION.md).