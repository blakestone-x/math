# Author reproducibility receipt: RankOnePencil

Exact source target: Emmrich–Poignard rank-one Hermitian pencil manuscript, Emmrich-Poignard-Generic-RankOne-Hermitian-Pencils-AllFixedVectorFamilies-Exact-Galois-Nonorthogonality-Components-WeightedLaplacian-SpectralIndependence-FullSpark-Companion-20261228.md (18748 bytes), §§2–3, equation (2).

Author direct source kernel check session 18584 EXIT0, 11 declarations checked with standard axioms only [propext, Classical.choice, Quot.sound]. No warnings, errors, sorry, native_decide or new axiom declarations. Lean pinned 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2; build script checks all nine package pins. The input was the exact source bytes named below, compiled via lean -j1 --stdin, pinned prebuilt library. Fresh module and separate importer replay pending parent independent computer.

Files:
- RankOnePencil.lean 8138 B SHA256 2767540ade556a220d8120d34777f9cce82919f683e0f2f5eee2904f417f1e1c.
- Check.lean 953 B SHA256 7832ccc1ddf72c501eef52c1cce3c6ae86282158c8e0f01a547d99c7b081f65e.
- Build script 1644 B SHA256 b9e5a313016a85837ef2c602d5bbf8be2d3b1e79c5c2a6c0ada5acd12e1d0448.

Actual theorem: over an arbitrary commutative ring, determinant of zI − diag(w) G is exactly the sum over all principal subsets of the coefficient (product of −w_i) z^(card ι − card S) times det G[S]. Proof expands actual Mathlib row alternating determinant and identifies each selected-row determinant with principal minor using the sum-complement reindexing and triangular block determinant. Actual square invertible column basis rank-one pencil V diag(w) Vᴴ has this expansion for G=VᴴV with arbitrary scalar z; actual arbitrary rectangular V has the normalized z=1 expansion, using the rectangular Weinstein–Aronszajn identity. Actual entrywise rank-one sum proved. Actual MvPolynomial ι R symbolic determinant has exact squarefree monomial support and all coefficients as in equation (2), for arbitrary scalar z and ring R, including polynomial coefficient rings by instantiation. Non-squarefree coefficient identically zero. No positive definite Gram or rank-one independence premise is needed for the normalized rectangular theorem.

Remaining outside formal scope: Hermitian connected basis selection, nonorthogonality factor partition and polynomial irreducibility, monodromy and specialization, algebraic independence and Laplacian full spark. This is a genuine exact determinant/coefficient algebra core, not an assertion that the whole Galois theorem is formalized.
