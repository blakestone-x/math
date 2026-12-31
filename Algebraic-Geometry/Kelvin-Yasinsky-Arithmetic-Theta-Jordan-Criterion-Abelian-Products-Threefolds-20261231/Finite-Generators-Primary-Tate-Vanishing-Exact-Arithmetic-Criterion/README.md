# Finite generators and a primary Tate criterion for the arithmetic theta Jordan invariant

This companion refines the exact arithmetic theta criterion for the Jordan property of birational transformations of an abelian variety times a projective line. It works over **every characteristic-zero field**.

- At each torsion level n, a basis of the image of actual type line bundles in the geometric Néron–Severi lattice gives an exact maximum over at most n^(2r) coefficient vectors. One must use division lifts; a tensor-product kernel need not be contained in generator kernels. The canonical Weil-pairing implementation needs only one division lift, the generator homomorphisms at n² torsion and the level-n pairing (sum generator images before evaluation).
- The invariant factors primewise for each actual split or anti type. The proof uses CRT to realize independently optimized primary blocks in a single actual line bundle.
- For each fixed prime p, boundedness is equivalent to vanishing of the generator Tate forms on the rational fixed Tate module. When bounded, the uniform bound is |T/D|, rational p-primary torsion modulo its maximal divisible subgroup.
- Individual pairing-order tests satisfy E ≤ B ≤ E^g and admit a finite-index coefficient-lattice calculation.

These are exact structural/computational reductions of the preceding criterion. They do not assert a uniform algorithm for arbitrary fields, remove the finite-active-primes condition in general, or give a general stabilization cutoff.

Primary input: Yasinsky, [The Jordan property and Galois descent](https://arxiv.org/abs/2612.48854), §1.15 and §2.5; van der Geer–Moonen, [Abelian Varieties](https://gerard.vdgeer.net/AV.pdf), Corollaries 7.25–7.26 and Proposition 8.6. Classical theta and NS theory are prior, not claimed as discoveries here.

The [immutable predecessor](https://github.com/blakestone-x/math/commit/aa1639e1073b15ebf7ac197904df18be4f70616c) contains the main Jordan criterion.

See paper.tex / paper.pdf for the proof and VERIFICATION.md for the mathematical cold-review status.

[Proof PDF](paper.pdf) · [Verification](VERIFICATION.md)
