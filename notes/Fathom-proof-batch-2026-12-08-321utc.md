# Fathom proof batch 321: high-prime support at exact \(v_2=36\)

For \(n=2^{36}107^bq^cr^d\) with \(107<q<r\) odd primes and all three exponents positive, there is no solution of \(H(n)+\sigma(n)=2n\tau(n)\). The pinned [preceding support partition](Fathom-proof-batch-2026-12-08-319utc.md) places the only potentially admissible support at \((107,109,113)\). Its necessary exponent floors are \((97,96,92)\), incompatible with the exact analytic requirement that at least one exponent be less than 44. No terminal equality check was needed.

The separately labeled arithmetic plan counts 29,732 prospective second slots on 30 smaller-first-prime supports with first prime 97, 101 or 103. No terminal equality test was made there. This is not a classification of the entire \(v_2=36\) slice.

[Proof and replay instructions](../A245212/a245212-v2-thirtysix-fixed-high.md) · [Exact checker](../A245212/verify_v2_thirtysix_fixed_high.js) · [Receipts](../A245212/a245212-v2-thirtysix-fixed-high-receipt.ndjson)

Independent replay reproduced all 31 rows and the one-row analytic pilot. A separate Python check regenerated the support census from the raw exact inequalities without using the nominal cap and checked the three prime-power boundary inequalities and cutoff constants.
