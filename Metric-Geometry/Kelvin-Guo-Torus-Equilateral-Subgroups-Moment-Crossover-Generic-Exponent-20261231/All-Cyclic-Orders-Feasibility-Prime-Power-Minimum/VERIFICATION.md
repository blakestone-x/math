# Verification

Two independent nonauthor mathematical reviews passed the complete proof: exact order reduction, mixed-difference signs, triangular recursion, marginal inversion, integer multiplicities, unit-orbit sufficiency, spectral zero finiteness, conductor induction, and minimum dimension. The p = 1 and p = 2 classifications and general virtual-code uniqueness framework of Wood are explicitly credited. The order-nine result is a specialization of the same argument.

Run:

```sh
python3 verify.py
```

Observed exact output:

```
PASS 295 260 0 35 67
```

The counts are total cases, feasible cases, sign failures, negative-count obstructions, and unique full-point matrix solutions in feasible prime-power instances through order 25. The test compares the mixed recursion with independently built order-average rational systems for n = 2 through 60, integer p = 1 through 5. For each feasible case it evaluates every actual nonzero element's normalized weight exactly, and for eligible prime powers also solves the full point matrix. The integer fixtures did not exhibit a sign failure; the necessity of signs at arbitrary real exponents is analytic. These are exact rational diagnostics, not numerical evidence used as the general proof.

Primary source: Guo, [arXiv:2612.17907v1](https://arxiv.org/abs/2612.17907v1). Classical predecessor: Wood, [Trans. AMS 354 (2002), 1007–1026](https://doi.org/10.1090/S0002-9947-01-02905-1). See the manuscript for further precise prior scope. No claim of external peer acceptance or Lean verification.

Root independently replayed exact checker, PASS 295 260 0 35 67. Root and cold analytical PASS; both independently verify the C9 explicit noninteger exponent p*∈(3,4) example, distinct from earlier GXZ p>2 constructions. General Wood 2021 arbitrary weighted extension matrix approach credited (DOI10.1007/s00200-020-00465-5).

Five-page manuscript compiled twice and visually inspected. Final current-main and 90-day plus older source gate before release, external priority provisional.
