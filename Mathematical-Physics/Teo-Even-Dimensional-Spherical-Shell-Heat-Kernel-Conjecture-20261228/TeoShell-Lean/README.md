# Lean verification: all-even-dimensional scalar and electromagnetic spherical-shell coefficient evaluation

Source: L. P. Teo, *Finite temperature Casimir effect on spherical shells in (D+1)-dimensional spacetime and its high temperature limit*, arXiv:1305.2240v1, J. Math. Phys. 54 (2013), DOI 10.1063/1.4824466, Section IV pp.10–13. Source spectral/zeta continuation and heat-kernel formulas are prior and not formalized here. The exact frozen mathematical review evaluates the four conjectural constants for every even D≥4.

## Verified mathematical scope

The actual `TeoShell.literal_source_constants` theorem uses complex polynomials, the Mathlib Riemann zeta function, and integer-shift Hurwitz continuation defined by a finite subtraction from it. The polynomial argument is ν²; the actual angular polynomial is its composition with X². The source parameter is D=2n+4, n any natural number, and ν=l+n+1. Both scalar and TE multiplicity identities for the source's factorial expressions are proved for all l natural, with the separate TE D=4 formula. Thus this is not a certificate for a surrogate multiplicity or isolated scalar arithmetic.

- `paired_factorial_product`, `factorial_product`, `scalar_multiplicity`, `transverse_multiplicity_large`, `transverse_multiplicity_four`: exact all-mode factorial identity, including exceptional D=4 cancellation.
- `angular_even_coeff`, `angular_odd_coeff`, degree bounds: actual angular polynomial through j=D−2, every odd coefficient zero, so every source term multiplying an odd angular coefficient vanishes.
- `shiftedZeta_series`: for Re(s)>1, shiftedZeta q s equals the actual defining infinite series ∑_{j≥0}(j+q+1)^(-s), via Mathlib Riemann-zeta series and summable finite-tail split. Its extension is constructed by subtracting finite entire terms from Mathlib's Riemann zeta. Classical analytic uniqueness identifies this with the corresponding Hurwitz continuation; no claim that general Hurwitz analytic uniqueness or arbitrary real shift was separately formalized. 
- `zeta_even`, `zeta_polynomial_formula`: exact trivial zeros and ζ(0)=−1/2 from Mathlib, proving the generic missing-mode identity Z(P;q+1)=−P(0)/2−∑_{j=1}^q P(j²) for squared-angular P.
- Exact scalar Z values 0 and −1; TE Z=+1 including D=4's constant −2; difference Z(TE−scalar)=2 via linearity. 
- `literal_source_constants`: directly the source's angular-index truncated sums through D−2 (not just equivalent shortcut), with the separately retained Neumann −1/2, equal (0,−1,−1,+1) in order Dirichlet, Neumann, PC, IP for every n≥0.

The source's spectral reduction, Maxwell/scalar radial operators, Debye analytic continuation, high-temperature renormalization, and translation of these exact formulas to the actual heat trace remain established prior source results, not claimed as verified by Lean here. No D=2 extension or arbitrary obstacle geometry/force/device claim.

## Reproducibility

Place the supplied files under basenames `TeoShell.lean`, `Check.lean`, `build.sh`. Frozen sizes and SHA256:
- TeoShell.lean 17374 bytes, 8d8bff48a0297ddb721955757ef6ac47bc5a294b79101f8051d17e1cd2993ee3.
- Check.lean 2516 bytes, 39dfa8a0026fda0d18c293c38dbebd45aa5710b2590c3bc033b688fe7054f34e.
- build.sh 1626 bytes, 20c82cbb35e4d8f0708286df91afaef0f27aa6ee4295dc04764530908f9e6386.

Lean 4.30.0-rc1 commit 714601baf118066cbf3f282361339c6d06665b2a, Mathlib a090f46da78e9af11fee348cd7ee47bf8dd219d2. Build script checks nine exact dependency pins. With already-built matching dependencies, set TEOSHELL_DEPS and LEAN_BIN to dependency directory and compiler path; run bash build.sh. It creates a fresh isolated temporary build directory, compiles proof object, then separately compiles importer. Author fresh verification EXIT0, 33 distinct theorem axiom reports twice (66), every one exactly standard propext, Classical.choice, Quot.sound; no warnings/errors/placeholders/custom axioms. Independent fresh pinned module and standalone importer replay passed. This is local exact pinned replay, not a claim of public CI. 

## Independent replay

Exact source SHA-256 `8d8bff48a0297ddb721955757ef6ac47bc5a294b79101f8051d17e1cd2993ee3`, Check `39dfa8a0026fda0d18c293c38dbebd45aa5710b2590c3bc033b688fe7054f34e`. Both module and importer exit 0; 33+33 standard-only reports; no warnings or admissions. [Module log](TeoShell.log), [importer log](Check.log). Actual all-even-dimension angular factorial and zeta coefficient evaluation, including exceptional D=4, not the source spectral-to-heat continuation or general coexact Hodge theorem.
