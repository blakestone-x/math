# Sharp potential bounds for splitting abelian ideals in finite rings

This independently audited companion studies [Olshanskii Question 5](https://arxiv.org/html/2606.04577v3) for arbitrary finite rings, including associative and Lie rings.

For a square-zero ideal N of A, let Q=A/N, let S=Q⊕N be the associated split extension, and let D=(Q/I)⊕N be the effective split, where I is the largest two-sided ideal of Q acting trivially on N from both sides. Then

- pot S=max(pot Q,pot D).
- For arbitrary finite rings, pot S≤pot A≤(pot S)³, with sharper bound pot A≤(pot Q)² pot D when Q,N are nonzero.
- For associative or Lie rings, pot S≤pot A≤(pot S)², with sharper bound pot A≤pot Q pot D.
- Trivial ideal or quotient gives A=S.

All power exponents are optimal. The four-coordinate nonassociative example has original potential p³ and split potential p. Upper triangular associative matrices with a square-zero radical power give potentials p^(2r−1) versus p^r for arbitrary r≥2, approaching the square exponent. Their Lie counterparts attain the exact square p^(2r−2) versus p^(r−1).

The general proof uses named-generator presentations and encodes compositions of multiplication operators as restricted term functions on the effective split. The sharp examples use finite-field interpolation, an associator tensor in the nonassociative fixture, and matrix paths in the triangular fixtures. The Lie variant exploits scalar identity shifts.

## Prior and scope

The parent manuscript already concerns central quotients and annihilator ideals, including a sharp square bound in the nonassociative annihilator case. General square-zero ideals can have nonzero actions, as in these constructions. [Bahturin–Olshanskii arXiv:2603.09655](https://arxiv.org/abs/2603.09655), Theorem 20 and Remark 13, establish exact growth under multiplication of associative varieties, a different operation. Earlier scalar, triangular and Lie examples are acknowledged; no first priority for those techniques is asserted.

## Files

- `manuscript.tex`: complete analytic proof and all three sharpness families.
- `VERIFICATION.md`: independent review and exact numerical diagnostics.
- `nonassociative-cube-checker.py`, `lie-triangular-checker.py`: exact finite supplementary diagnostics (Python 3, standard library).
