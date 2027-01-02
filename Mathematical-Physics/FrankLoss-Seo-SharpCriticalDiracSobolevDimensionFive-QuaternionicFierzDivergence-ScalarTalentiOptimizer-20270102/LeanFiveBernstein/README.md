# Exact Bernstein certificates for the dimension-five Dirac–Sobolev scalar residual polynomials

Source manuscript: [Frank–Loss/Seo dimension-five extension](https://github.com/blakestone-x/math/tree/7672de2dbd5dd168aacd587543cac905da3ea338), proof blob 6f02f5b7286d186540b0141fd407cd0945f0a91b, original exact checker blob 5216fd261da4ca96cbfa0268ea0f733791ad0264.

The general Bernstein method is verified using homogeneous degree elevation of finite coefficient lists in an arbitrary additive commutative monoid. Its semantics under an arbitrary additive homomorphism into the reals are proved. A rational one-variable certificate and a bivariate certificate with actual finite rows of rational coefficients then imply nonnegativity on the unit interval or square. This is not an assumed Bernstein theorem.

FiveTables records the exact power-basis coefficients of each of the eleven positive numerator residual polynomials in the source Python checker, with the constant coefficient decreased by one. The formal polynomial is one plus the exact Horner evaluation of this list. Each list is converted mechanically to its unnormalized Bernstein coefficients and verified nonnegative by kernel reduction (`decide +kernel`, not native decision). The resulting theorem for each original numerator is strict positivity throughout [0,1] or [0,1]^2, with a lower bound of one. These exact finite coefficient assertions do not yet include the rational derivative and denominator-elimination mapping to the differential-geometric theorem. No full Dirac–Sobolev inequality is asserted.

Lean 4.30.0-rc1; Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Run `MATHLIB_ROOT=/path/to/mathlib LEAN_BIN=/path/to/lean bash build.sh` for clean modular replay and independent fresh imports.
