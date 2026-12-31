# Matrix monoid generation over finite square-zero-radical rings

For a finite commutative local ring with nonzero square-zero radical of dimension `e` and residue field of order `q`, the minimum relative generating rank of the full matrix monoid over its unit group is exactly the sum of the stable `e`-Kronecker orbit counts in dimensions `(s,s)`, `1 ≤ s ≤ n`. The prime nonunit double cosets are precisely those stable classes. The result includes mixed characteristic, finite products and quotient by scalar units.

- `e=1`: relative rank one.
- `e=2`: exact irreducible-polynomial sum, asymptotic to `q/(q-1) · q^n/n`.
- Fixed `e≥3, q`: exact leading equivalent `(q-1)q^((e-2)n²)/prod_{j≥1}(1-q^(-j))²`.

Aird's integer-ring result and Hivert–Mitchell–Smith–Wilson's relative-generation work are prior. Stable matrix pencils, Kronecker normal forms, and general finite-field stable-quiver counting formulas are classical or previously established (King, Reineke, Mozgovoy–Reineke). The contribution is the monoid-generation identification and its consequences, not a claim to introduce quiver counting. No claim about higher-order radicals or the general linear group rank.

[Manuscript](manuscript.tex) · [PDF](manuscript.pdf) · [Exact diagnostic](checker.cpp) · [Verification](VERIFICATION.md)
