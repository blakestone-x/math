# Calibrated tensor scalar test and explicit X-state filtering: exact Lean components

## Scope

This directory formalizes two substantial parts of the Ma–Lee / Chen–Han–Kye
manuscript, using actual real and complex matrices and scalar functions.

### Two-by-two scalar criterion (Section 2)

The flattened tensor is literally a real matrix Fin 2 → Fin 4 → ℝ,
and Q is the manuscript's four-by-four matrix. In Tensor.lean,
M T lam is the actual matrix product T(I+lam Q)Tᵀ. The formalization
proves its symmetry and nonnegative quadratic form for every lam in
[-1,1], including the singular endpoints.

- PSD2 is the literal quadratic-form condition.
- psd2_iff proves its exact equivalence to two nonnegative diagonal
  entries and nonnegative determinant.
- psd_root_exists constructs an actual positive square root, including
  the zero case, without spectral calculus. M_root_exists relates this
  directly to the matrix product, and M_root_trace proves the trace of
  every symmetric positive square root is precisely
  sqrt(trace M + 2 sqrt(det M)).
- source_finite_quadratic proves exact equivalence between the scalar
  bound for every lam in [-1,1] and the endpoint trace tests plus the
  quadratic endpoint/conditional interior-vertex tests. All polynomial
  coefficients are explicit entries of the source's actual T.
- source_psd_root_finite_test states the result in terms of actual
  positive square-root matrices and traces, rather than a surrogate
  scalar objective.
- source_interior_necessary proves the paper's concrete T example has
  both endpoint values 4/5 but interior value at zero greater than one.
- Q_rank_one proves the actual determinant-zero/rank-at-most-one
  factorization of the four flattened product coordinates.

This verifies the finite test for the scalar square-root objective.
The SDP strong-duality proof of equality to the Euclidean projective
norm in Theorem 1 is not formalized. Thus this package does not
independently establish the manuscript's complete quantum
separability or complex dual-norm theorem.

### Constructive logarithmic diagonal filtering (Section 5)

source_log_filter_iff proves the exact necessary and sufficient
opposite-pair and parity-tetrahedron product inequalities for the
existence of a real vector z with
D exp(z·v_i) ≤ d_{v_i} and D exp(−z·v_i) ≤ d_{−v_i},
for D and all eight diagonal entries strictly positive.
The actual four tetrahedron sign vectors, their dot products,
the interval-filling interpolation including the zero-width case,
and recovery z=(1/4)Σ y_i v_i are all formalized.

source_filter_residual is the literal complex X-shaped matrix identity:
the local positive diagonal filter applied to a uniform-diagonal X
matrix keeps its antidiagonal exactly, and if gamma≤D leaves a
nonnegative diagonal residual against the prescribed diagonal.
filter_product_vector proves that the eight diagonal factors are
products of local factors and preserve actual product-vector structure.

The existence of the initial uniform-diagonal separable matrix from
the tensor norm, the even-Z twirl argument for the dual norm, and
the final 32-term bound remain mathematical arguments in the source;
they are not asserted as Lean theorems here.

## Exact source

Quantum-Information/MaLee-ChenHanKye-TripartiteFullSeparability-ExactScalarTensorNorm-20261231/manuscript.tex
at commit bde264ab6c07a1cdeb9fa089bf6cf3ad4a0877ac, blob
6295d112f70de4e3963140b2956a1bcfe391fda3,
SHA-256 c620254244da7072b6b43182f5b10f7de092a76478895bdae0948154d62d2d78.
The byte-identical source is included. The manuscript credits Friedland–Li
for the general SDP antecedent and Chen–Han–Kye for the complete abstract
X-state criterion.

## Reproduction

Use Lean 4.30.0-rc1 and Mathlib commit
a090f46da78e9af11fee348cd7ee47bf8dd219d2 with built dependencies.
Set LEAN_BIN and MATHLIB_ROOT, then run bash build.sh.
The script checks source hashes, compiles every module in a clean temporary
directory, imports every checked theorem in a separate source file, compares
exact axiom reports and checks the standard axiom whitelist.
