# CentroidJoin — finite simplex certificates, exact join and polar, all residues

Source: M. Lassak and S. J. Szarek, *Banach-Mazur distance and related methods of comparing convex bodies*, arXiv:2611.21947v1 (16 Nov 2026), Problem 38, Theorems 17 and 28, Corollary 4. The source already establishes lower bound n and Hadamard-order equality. The construction's proposed new part is the uniformly bounded additive defect by joining Hadamard simplices in the same centroid position. The arithmetic inputs (Paley's Hadamard constructions and Helfgott's ternary Goldbach theorem) are prior and explicitly retained as hypotheses in Lean.

## Actual checked mathematical statements
The formal coordinate space is the finite real product I→ℝ and the finite vertex set U. The `Cert` structure contains genuine vertices, affine barycentric gradients, unit cube containment, zero vertex sum, zero gradient sum, exact vertex evaluation and reconstruction of arbitrary points. `Hull` is the set of all convex combinations with nonnegative weights summing to one; `ScaledHull` is its actual positive scalar dilation. The module proves:
* the cube-to-scaled-hull inclusion exactly when every barycentric gradient has l1 norm ≤λ/#U, with the reverse direction using the minimizing sign vector;
* uniqueness of affine reconstruction weights, hence affine independence (not an assumed polytope claim);
* the exact join vertices on I⊕(J⊕Unit), with heights B/A and −1, all cube bounds, zero centroid, vertex evaluations, and reconstruction using the actual gradients in both blocks;
* exact l1 gradient formula and the true cube inclusion factor max{(A+B)λ_a/A+1, (A+B)λ_b/B+A/B};
* exact defect formula, normalized step formula, all two/three-large-order and one/two residual block inequalities, the prime-parity grouping from three given primes, and arithmetic residue cases including m=2,3 and 4≤M≤16;
* `normalized_hadamard_witness`: a genuine normalized square real ±1 matrix with orthogonal rows and columns produces the actual zero-defect simplex certificate (finite row, column sums and exact reconstructed coordinates);
* actual polar simplex vertices −#U·gradient, zero centroid, exact polar hull equivalence, uniqueness of polar affine weights, and true two-sided containment of the unit l1 ball by the polar hull and its scalar multiple;
* `simplex_reflection_lower`: if the reflected simplex vertex lies in the λ-dilate, then λ≥#U−1.

The culminating `all_dimensions_actual_certificates` proves for every m≥2 there is a real coordinate space of cardinality m−1 and m vertices with defect d≥0, with d strictly below 2 for m≡0 mod4, below 3 for m≡1,2, and below 4 for m≡3. Both the original and polar finite convex-hull certificates are actual: S⊆Q⊆(m−1+d)S and C⊆S°⊆(m−1+d)C, where Q=unit cube and C=unit l1 ball. Both vertex-centroids are zero, every affine reconstruction is unique, and all dimensions checked. The polar orientation matches the source certificate after inversion/rescaling. The theorem uses the exact externally established hypotheses: normalized Hadamard orders 1,2,4,8,12,16; for each odd prime p, normalized Hadamard order 2(p+1); and every odd N≥7 as a sum of three primes. Their parity consequences and sorting of the blocks are proved, not assumed. The module does not prove Paley or Helfgott themselves and has no custom axioms; these are explicit premises, mathematically discharged by established results outside Lean (normalization by row signs, square orthogonality). No standalone Mathlib Banach–Mazur distance API, ordinary arbitrary-center lower bound, affine-coordinate identification of arbitrary simplex/parallelotope, or optimal additive constant proof is claimed. The actual finite certificate is the substantive upper bound mechanism.

## Reproduction
The concatenated exact CentroidJoin.lean, Check.lean and build.sh are supplied alongside. The build script verifies Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a and every dependency git pin including Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Supply compatible prebuilt dependency objects and run:
```sh
LEAN_BIN=lean CENTROID_DEPS=/path/to/pinned/.lake/packages bash build.sh
```
A fresh object directory is created by the wrapper and both proof and standalone importer are compiled. Author replay EXIT0, 130 axiom reports across 65 distinct declarations, all exactly [propext, Classical.choice, Quot.sound], zero warnings/errors/admissions, no native_decide or custom axioms. Author log SHA256 729cad52be9aa862fc7aaeb42de464cd1d97e94b3a597b5a431ef99710eb93f0.

Exact source:
* Part 1: 24280 bytes, SHA256 78909d7f3e59efa8514dacb5ae3777f6a7de2f99064e6c1c19f3d963e5daf861.
* Part 2: 24300 bytes, SHA256 afa4a0fe0c3b243ba9afebafd5f072e0e89b31c6b7ad4e6a967eaabb1383e2f6.
* Concatenated CentroidJoin.lean: 48580 bytes, SHA256 fa31c8684f62db0c769df328f06ec0bf406c41d7cc60fc9f06038922e4298406.
* Check.lean: 5444 bytes, SHA256 0de22c1f6f9cc5178e4e029aae3864d80f4032fd35f6875b0a1ddcb8ffa28eab.
* build.sh: 1634 bytes, SHA256 870f028e31f4100fbbdc9670ac178c80ab0c0adf7cf5426442d698d7224665c9.

Independent director recompiled exact source object and standalone importer; all 130 axiom reports reproduced, precisely standard propext, Classical.choice, Quot.sound, zero warnings/errors/admissions. Source and checker SHA256 matched. Not public CI certification.
