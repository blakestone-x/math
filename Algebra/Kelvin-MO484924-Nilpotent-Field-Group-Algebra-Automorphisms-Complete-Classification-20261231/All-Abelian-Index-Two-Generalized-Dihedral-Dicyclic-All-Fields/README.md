# Complete all-fields classification for finite groups with an abelian index-two subgroup

Same-source companion to the [finite nilpotent classification](https://github.com/blakestone-x/math/tree/6325005871647e2b801fd3609256e452a3ccc1c9/Algebra/Kelvin-MO484924-Nilpotent-Field-Group-Algebra-Automorphisms-Complete-Classification-20261231), responding to [MathOverflow 484924](https://mathoverflow.net/questions/484924).

The paper classifies exactly when every augmentation-preserving F-algebra automorphism of F[G], fixing F pointwise, is a group automorphism followed by inner algebra conjugation, for **every finite G with an abelian subgroup of index two**.

First it classifies all finite generalized dihedral groups Dih(A), with A finite abelian. In nonmodular characteristic, the positive A are:

- Trivial, C₂, C₃, C₅, C₃×C₃.
- C₉ iff its real cyclotomic trace polynomial is irreducible.
- Cₗ for prime l≥7 iff its cyclotomic trace polynomial is irreducible.

In characteristic two, the same odd-rotation cases work precisely over 𝔽₂. Odd modular characteristic always fails.

For the full abelian index-two class, the only cases outside the positive nilpotent and generalized-dihedral lists are the dicyclic group of order twelve C₃⋊C₄, precisely when the quaternion algebra (−3,−1) over F is division (in characteristic different from two and three).

This covers noncyclic abelian index-two subgroups and all fields. The proof explicitly credits the older rational metacyclic decomposition and automorphism machinery (Coelho–Polcino Milies–Jespers; Olivieri–del Río–Simón), integral-domain Peterson result, and exact finite-field char2 decomposition of Makhijani–Sharma–Srivastava. No first-priority claim for ordinary dihedral or rational metacyclic cases, no integral Zassenhaus claim, and no general finite-group classification.

[Complete six-page proof](manuscript.pdf) · [LaTeX source](manuscript.tex) · [Verification](VERIFICATION.md)
