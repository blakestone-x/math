# Coherent EPPA for finite modules with arbitrary relational expansions

Every finite unital module over any associative unital ring, expanded by any finite collection of arbitrary relations, has a finite coherent extension of all relation-preserving isomorphisms between its submodules. The construction is a finite power of a dual regular module, using anchored integer Ramanujan sums to encode relational tuples. It gives an explicit finite witness bound and includes finite-field vector spaces, finite abelian groups with predicates, and binary matroids with flat embeddings, including loops and parallel elements.

The result concerns induced relational expansions, not preservation of arbitrary identities such as bilinearity. It does not claim a theorem for arbitrary ring multiplication, general matroids, or abstract nonbinary representable matroid flat maps.

## Files
- `paper.tex`: complete proof and references.
- `module-ramanujan-checker.js`: exact finite diagnostic for cyclic and product abelian groups, including composite exponents.
- `VERIFICATION.md`: verification and limitations.

## Related prior work
Brenner–Hubička [arXiv:2612.48195v1](https://arxiv.org/abs/2612.48195v1) treats coherent EPPA for partial Steiner systems. The BANANA class [arXiv:2611.38698v1, Theorem 4.3](https://arxiv.org/abs/2611.38698v1) preserves a specific bilinear pairing via perfect completion, which is a separate constrained theorem. Hall and [Siniora's 2017 thesis, Chapter 5](https://etheses.whiterose.ac.uk/id/eprint/17156/) treat ordinary and coherent EPPA for finite groups, without requiring module-preserving witnesses or arbitrary relations. [Poljak–Turzík 1984, Proposition 6](https://doi.org/10.21136/CMJ.1984.101946) proves ordinary binary matroid amalgamation. General relational and unary-function EPPA theorems are credited in the paper. The present proof does not claim priority for those earlier results.


[Compiled manuscript (PDF)](paper.pdf)

Independent noncommutative diagnostic: [source](independent-noncommutative-checker.js).
