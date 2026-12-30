# Zhou all-5-integral-parameter valuations: finite algebra mechanization

This Lean supplement checks the central finite-difference and polynomial-algebra arguments of the source-specific extension of Zhou's Rogers–Ramanujan coefficient theorem. It does not assert a full kernel-checked theorem about asymptotic coefficients, formal Hurwitz series, or the normalized p-adic valuation.

## Actual checked results

1. `finite_difference_divisibility` is the full ramified finite-difference exponent estimate, in any commutative ring R. For U indexed by natural m, geometric multiplier E_m=e·r^m, and scalars pi,q,c,Q satisfying c+1=pi·q and cQ+2=pi·q, suppose U_(m+2)=c·E_m·(U_m−Q U_(m+1)). If pi² divides e−1 and r−1, then pi^alpha(h) divides the actual h-th iterated forward difference of U at every m, where alpha(h)=ceil(2(h−1)/3) truncated to zero at h=0. The source's displayed second-difference identity is derived from the recurrence; the repeated discrete product rule, geometric difference identities and all exponent inequalities are proved, including k=0 and final-index cases.

2. `factorial_gap` proves 2·v5(h!)<alpha(h) for every h≥2, using the actual natural factorization of h! and Legendre's base-five digit-sum identity.

3. `integral_quotient_strict` constructs an actual integral denominator quotient reducing to zero under a ring hom to F5, from the exact unit factorization and strict exponent inequality. `newton_integral_coefficients` and `newton_integral_linear` construct integral Newton coefficients c_h with h!·c_h=d_h, c_0=d_0, c_1=d_1, all higher reductions zero, and the exact residue of the falling-factorial polynomial equal to C(rho(d_0))+C(rho(d_1)) X. The factorial unit decompositions and divisibility of d_h are explicit assumptions, not claimed as localized ring construction. Newton series mapping and finite summation are checked.

4. `T1`–`T5` check Zhou's actual derivative polynomial cycle over F5, T_(j+1)=(4−X²)T'_j, T_0=X. `T_odd_class` proves every odd positive index is T_1 or T_3. `T1_quotient`, `T3_quotient` prove the exact factorizations after substituting 2−4X: the quotients by X(X−1) are respectively -1 and 4X²+X+4. `T_even_nonzero_quotient` and `quotient_unique_nonzero` prove the quotient evaluates nonzero at every residue, including precisely the formerly exceptional 0 and 1. They are actual polynomial statements and the finite arithmetic is kernel checked.

5. `integral_two_root_factor` proves monic factorization P=X(X−1)Q over any commutative ring under exact roots 0,1. `integral_even_factor_nonzero` proves that if the residue polynomial P equals the source's even derivative polynomial after substitution, then this exact quotient Q has nonzero residual evaluation at every ring element. In particular, this is cancellation at the polynomial level, not division by a value at a root.

The above are exact arbitrary-index mathematical claims. Applying the generic recurrence theorem to Hurwitz coefficients in the particular ramified localization, the identification of the constructed Newton polynomial with the source coefficient polynomial via Newton interpolation, Zhou's cumulant recurrence and differential reduction in the source expansion, and the local unit-to-valuation identification remain prose steps. Thus the complete valuation formula for d_(2r)(b) is not asserted as kernel checked. The classical parts of Zhou's argument retain their original attribution.

## Reproduction

Use Lean 4.30.0-rc1 commit `714601baf118066cbf3f282361339c6d06665b2a` and Mathlib commit `a090f46da78e9af11fee348cd7ee47bf8dd219d2`, with ordinary prepared Mathlib Lake cache and manifest-pinned dependencies.

```bash
LEAN_BIN=/path/to/lean MATHLIB_ROOT=/path/to/pinned/mathlib bash build.sh
```

Set MATHLIB_DEPS if the packages live outside the default .lake/packages path. The script validates pins, compiles exact source in a fresh directory, and checks a separate importer with all 38 theorem/axiom reports matching. Only subsets of propext, Classical.choice and Quot.sound are accepted. No public CI claim.
