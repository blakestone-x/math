# Odd-tree 2-adic coefficient obstruction for the Erdős #85 binary-square route

This is a necessary condition for a connected leave of a hypothetical simple q-regular four-cycle-free graph on q² vertices with odd spanning-tree count. At the binary orders q=2^k≥4, if F_B(x)=det(xI−L_B)/x, then F'_B(0)≡τ(B) (mod 4q). The proof uses a two-dimensional 2-adic primary module and zero diagonal, with no circulant or vertex-transitivity hypothesis. The exact even-degree generalization uses the 2-primary part of the modulus.

The finite fixture is connected noncirculant cubic on 16 vertices, τ=385², F'=17819725, and difference 12 modulo 16. It has an explicit binary alternating square root (checked directly), so it shows independence from tree-square and binary root tests. It fails the earlier rational Gram Hasse tests at 2 and 7. This is not an independence claim from all prior obstruction methods.

- [Manuscript](paper.tex)
- [Verification and attribution](VERIFICATION.md)
- [Exact fixture checker](check_fixture.py), run with Python 3.8+ (stdlib only).

The even-tree branch and many odd-tree survivors remain. Neither A-REG nor Erdős #85 is resolved. No novelty is claimed for Walters' leaf identity, square determinant, binary rank or prior Hasse/metabolic results. External priority and peer review remain provisional.


Equivalently, since the tree count is odd, the Kirchhoff index (sum of pairwise effective resistances) is 1 modulo the stated 2-primary modulus. The coefficient test is an additional inexpensive necessary screen, not a claim to improve every existing arithmetic obstruction. See the [exact binary relaxation parent](../README.md).
