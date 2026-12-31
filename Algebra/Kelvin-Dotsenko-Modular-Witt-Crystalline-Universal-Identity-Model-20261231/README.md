# Universal modular models for vector-field identities

For every field k of characteristic p>0 and every smooth integral finitely generated k-algebra A of dimension n>0, the ordinary Lie identity spaces of Der_k(A) are exactly those of the Jacobson–Witt algebra W(n;1) over any infinite extension of k. The weak identity spaces of the crystalline differential operator/vector-field pair are exactly those of a matrix pair on the p^n-dimensional truncated polynomial algebra: the restricted subspace consists of sums M_f(D_i+I).

The result includes finite and imperfect ground fields. Over finite k, generic coefficient testing (or a sufficiently large finite extension, depending on degree) is essential for nonlinear identities. The theorem gives finite exact identity testing and degreewise basis computation, not a finite generating basis. Crystalline operators are formal PBW operators, not their action on functions, and no divided powers are allowed.

[Paper](paper.pdf) · [TeX](paper.tex) · [Verification](VERIFICATION.md) · [Exact checker](checker.py)

Source: [Dotsenko–Petukhov–Wang–Zhang, arXiv:2612.49046v1](https://arxiv.org/abs/2612.49046), characteristic-zero identity bases and affine-curve identity transfer. The generic matrix/Azumaya structure, relative p-bases, and Lie–Rinehart PBW are standard ingredients; the ordinary Weyl PI equivalence and small-degree weak identities also have established prior work (references in the paper). This companion concerns the paired finite-model transfer of all identity spaces in positive characteristic and does not claim those earlier results.

Run `python3 checker.py` for exact prime-field checks of the shifted basis, brackets, and small-degree multilinear codimensions. These checks supplement, rather than replace, the all-fields analytic proof.

