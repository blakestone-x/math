# Exact finite signed-generator spectral calculations in Lean 4

This formalization accompanies Section 5 ("Exact smallest-torus computation and equal-rate calibration") of the pinned parent manuscript. It models the actual torus and its forward bonds, including the distinct parallel bonds when the side length is two.

* **SideTwo** defines the literal signed generator for unequal creation, hopping and annihilation rates. It proves the column-count reduction, conjugation to the displayed symmetric tridiagonal matrix $M_2$, and an explicit Rayleigh witness strictly below $8A$.
* **SideTwoSpectrum** derives the exact cubic equation and constructs eigenvectors from its roots. It proves that no nonzero eigenvector of $M_2$ vanishes at the empty-state coordinate, and that the least root is strictly below $8A$ under $0<A\le H\le B$.
* **SideTwoLift** proves equivalence of the cubic roots with eigenvalues visible from the empty state of the actual signed even-syndrome generator. The proof lifts the three-state eigenfunctions and uses column-exchange averaging for the converse. It also proves the double-twist diagonal cancellation and exact visible value $8A$ on the full Boolean state space.
* **Seam** proves a sharp seam-count lower bound for every label and both twist flags on the actual discrete torus, including side two, with an attaining empty label.
* **Fourier** proves Fourier orthogonality, inversion, spanning on even syndromes, the eigenfunction/eigenvalue formula for the actual equal-rate signed generator, symmetry and exhaustiveness of the eigenvalue formula. The exact visible minimum at each size is $2aL$ for a single twist and $4aL$ for a double twist; across all sizes and nontrivial twists it is $4a$.
* **Cutoff** proves the two-sector equal-rate minimum $4\min(a_X,a_Z)$, as well as the finite spectral cutoff conditional on the explicitly stated source gap $gL\le\lambda(L,c)$ and supplied side-two value.

Visibility is modeled by existence of an eigenfunction nonzero at the empty syndrome; for the symmetric equal-rate generator this is equivalent to nonzero projection of the empty-state delta onto that eigenspace. The double-twist result models the full Boolean state space; the invariant even-sector restriction follows by restriction or extension by zero as in the single-twist proof. The full source semigroup, uniform logarithmic Sobolev inequality, signed smoothing, source spectral gap, fidelity interpretation and leading prefactor are not formalized here.

## Reproduce

Use a built Mathlib checkout at commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2` and Lean 4.30.0-rc1.

```sh
MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean ./build.sh
```

The script checks the pinned source hashes, compiles all source modules into a fresh temporary directory, imports them anew in a separate Lean process, compares the complete source/fresh-import axiom reports byte for byte, and accepts only the standard Lean axioms. No prebuilt local oleans are packaged.
