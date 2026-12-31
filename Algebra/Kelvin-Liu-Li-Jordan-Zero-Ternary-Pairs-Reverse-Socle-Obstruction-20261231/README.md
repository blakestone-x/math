# Exact obstruction to associative ternary extension in split basic algebras

Primary: [Liu–Li, arXiv:2612.47608v1](https://arxiv.org/abs/2612.47608), faithful triangular algebras.

For an algebra with finitely many orthogonal scalar diagonal corners and an off-diagonal ideal J, the complete Jordan-zero pair classification consists of an ordinary derivation, normalized reverse-Peirce antiderivation, and explicitly constrained left/right multipliers.

The exact associative-extension obstruction is the direct sum of all spaces mapping the arrow quotient A_ij/(e_i J² e_j) to the reverse two-sided radical annihilator H_ji. Every pair extends iff each such Hom space is zero. This applies to arbitrary finitely many vertices, not merely two-block triangular algebras. In radical-square-zero loopless quivers it reduces to the absence of bidirected arrows; for longer paths the reverse-socle criterion is strictly finer.

All multiplier freedom is explicit; the uniquely determined Jordan extension and an associative extension may differ. In incidence algebras of finite posets the extension always exists, and pair-space dimension is dim A + c + h + b1 (comparability components, strict minimal-to-maximal comparable pairs, first order-complex Betti number).

Scope: general idempotent-generated reduction is an established-ingredients synthesis (An–Li–He 2015, Benkovič–Grašič 2022/2025); classic triangular same-extension distinction (Kong–Zhang 2020), singular/anti derivations in two-block algebras, path/poset derivations and incidence Hochschild cohomology are all credited. The contribution is the exact multivertex normalized reverse-arrow–socle theorem. No claim for characteristic two or arbitrary diagonal radicals.

Two independent internal mathematical audits passed; exact F3 checker all seven test algebras, 7,302 exhaustive Jordan-kernel basis pairs, 47,490 scalar equations, all dimensions agree.

[Manuscript PDF](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md)

[Complete Lean proof of the radical-square-zero loopless quiver criterion](Lean/SquareZeroQuiver/README.md), over every field of characteristic not two and all finite vertex/arrow sets; exact normalized Jordan-zero condition and arbitrary extension function.
