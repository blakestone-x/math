# Dense Gram factors over ordered fields

[Parent graph-pair Jordan manuscript](https://github.com/blakestone-x/math/blob/b1f05bd7f528f77d59e80167d43becbe9e748636/Numerical-Linear-Algebra/BerlinerCatralCaversKimVandenDriessche-KimDeMesmayMiltzow-Hsu-GraphPairNilpotentJordanFeasibility-ExactExistentialRealComplexityThreshold-20270101/paper.pdf), Section 2.

`JordanPair.dense_gram_factor` proves for any infinite ordered field K, any nonempty finite row type L, any finite column type V, and any matrix X over K whose columns are nonzero, that there exists a square matrix U over the same field with UᵀU=I, (UX)ᵀ(UX)=XᵀX, and every entry of UX nonzero. In particular this holds over the rationals as well as the reals. No new field extension, generic analytic rotation assertion or numerical perturbation of the Gram matrix is used.

The proof uses a single rational-form Householder reflection H(v)=I−2vvᵀ/(vᵀv). Each forbidden zero entry is represented by the homogeneous polynomial x_i Σ_j v_j²−2v_i Σ_j v_j x_j, with explicit evaluation witnesses proving that it is not the zero polynomial. Avoid the zeros of their finite product (also including the squared norm). All the orthogonality and Gram identities are checked by exact finite matrix algebra.

This removes the all-entry-nonzero hypothesis of the source's concrete Gram witness when a factor with nonzero columns is provided. It does not independently formalize existence of such factors from an arbitrary PSD matrix, the reverse nilpotent necessity, arbitrary Jordan form restrictions or complexity classes.

## Reproduction

Lean 4.30.0-rc1, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh`. The preliminary direct source check passed all eight named reports with standard axioms only and no diagnostics. The script separately compiles the module and fresh import, checks exact manifest and matching reports, and rejects nonstandard axioms or warnings/errors.
