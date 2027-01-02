# Sharp Cohen–Macaulay dichotomy for abelian normalizations with prime-order wild Sylow subgroup

For an excellent unramified regular local base of mixed characteristic (0,p), p odd, and a true finite abelian Galois extension with group C_p × A, p not dividing |A|:

- The normalization always has projective dimension at most one.
- It is universally free exactly when the exponent of A is at most two.
- Otherwise the defect-one bound is attained by explicit true Galois examples already in dimension three (minimal for normal non-CM rings); defect zero is also attained.

The proof treats all branch configurations, arbitrary residue fields, and actual wild ramification over p. Tame character lattices reduce to invariant Weil-divisor lattices in the cyclic wild field. Exact shifted floor moments preserve the polynomial degree needed for cyclotomic finite differences; the resulting module is a free part plus a syzygy of a three-element regular sequence. This is an exact normalization theorem, not a statement about auxiliary free suborders or radical-only fields.

- [Complete eight-page proof](paper.pdf) · [Source](paper.tex) · [Verification](VERIFICATION.md)
- [Foundational all-prime true cyclic normalization theorem (immutable revision)](https://github.com/blakestone-x/math/commit/883af6920aa16c4063d5b644f9bb8af4add009db)
- [Earlier mixed-characteristic-two result (immutable containing revision)](https://github.com/blakestone-x/math/commit/60b85d5c6b0e9c32381425dc529bec68a535aef9)
- Exact finite diagnostic: `node check_shifted.js`; [output](diagnostic.log)

No broader claim for p-primary parts of order larger than p, nonabelian groups, arbitrary ramified bases, or external acceptance. Earlier radical examples, tame theorems, and small CM algebra results are credited; originality remains provisional.
