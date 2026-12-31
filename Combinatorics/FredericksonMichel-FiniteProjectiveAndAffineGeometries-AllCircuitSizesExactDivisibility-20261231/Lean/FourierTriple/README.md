# Exact Fourier triple covering on prime-field vector spaces

This Lean module proves the complete Fourier-convolution step in the projective geometry circuit decomposition argument. It builds the genuine additive characters on any prime-field vector space (Fin s → ZMod p) from a primitive complex p-th root of unity; no character existence or orthogonality assumption is left in the specialized theorem.

The proof establishes:
- the root-of-unity character law, conjugation, unit norm and nontriviality;
- additive dual orthogonality by translation of the frequency index;
- exact Fourier expansion of the triple count;
- Parseval for the indicator of any finite set;
- the Cauchy–Schwarz covering criterion.

For a finite prime-vector space G, let A,B,C be finite subsets, each of cardinality at least r>0, and suppose the nontrivial Fourier coefficients of C have norm at most δ≥0. If δ|G|<r², then every x∈G is a sum a+b+c with a∈A,b∈B,c∈C. This is the actual theorem `FourierTriple.prime_dense_triple_cover`, with exact finite sums, and a companion generalized criterion uses squared cardinalities directly.

For the paper's codimension-two subgroup, r=|G|/(2k) and δ=√Q. The above threshold is exactly the one used in the projective proof. The subsequent finite-field multiplicative-character estimates establishing those size/Fourier hypotheses, the selection of a rainbow basis, and the complete projective classification are not asserted by this module.

The source reports every named theorem/definition and the fresh-import checking module repeats the reports after recompilation with only the standard Lean axioms. Pinned Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2 and Lean 4.30.0-rc1.

```bash
MATHLIB_ROOT=/path/to/pinned/built/mathlib LEAN_BIN=/path/to/lean bash build.sh
```

## Gauss magnitudes and actual coset Fourier coefficients

The second module `GaussBounds.lean` proves the exact complex Gauss magnitude from Mathlib's classical Gauss product identity, including the nontriviality-to-primitivity conversion for additive characters on a field and the conjugation identity for multiplicative and additive characters. It handles the exceptional trivial-multiplicative and trivial-additive cases explicitly.

For a multiplicative character χ with χ^k=1, a nonzero representative c, an additive quotient π:F→Q and an affine label b∈Q, the theorem `coset_weight_expansion` proves the exact double character expansion of the Fourier coefficient of {x≠0:χ(x)=χ(c),π(x)=b}. If an additive query character is nontrivial on ker π, every character in the affine indicator expansion remains nontrivial after multiplication by that query. The theorem `coset_fourier_bound` then derives norm ≤√|F| by the triangle inequality. The additive quotient dual may be instantiated by `primeDual` in the first module.

This supplies the nontrivial-Fourier-coefficient estimate in the projective construction. The density main-term estimate, proof of character extension across the chosen subspace, finite-field multiplicative character existence, rainbow-basis glue and finite witnesses are not asserted in this package.
