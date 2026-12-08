# Fathom proof batch 324: smallest odd prime at least 97 excluded at exact \(v_2=36\)

**Scoped theorem.** If \(n=2^{36}p^bq^cr^d\) where \(p<q<r\) are odd primes, \(p\ge97\), and \(b,c,d\ge1\), then \(H(n)+\sigma(n)\ne2n\tau(n)\).

1. The [support reduction](Fathom-proof-batch-2026-12-08-319utc.md) excludes \(p\ge109\) by strict inequalities. There are no other primes between 97 and 107 except 101 and 103.
2. The [high-prime theorem](Fathom-proof-batch-2026-12-08-321utc.md) excludes 107 analytically on its unique support, and bounds the other thirty supports.
3. The [previous replay](Fathom-proof-batch-2026-12-08-323utc.md) excludes all ten supports at 101 and 103, with 14,420 terminal-ray slots. This batch excludes all twenty supports at 97, with 15,312 slots: 144 fail the window-owner floor, 1,334 fail a bit bound, and 13,834 fail exact divisibility. No slot reaches an equality check. The root replay and a separate repeated-prime-division audit both reproduced the full exact receipt.

The combined high-prime result covers 31 relevant supports, including the analytic p=107 support, with 29,732 prospective rays checked in the remaining 30 cases. No result for \(p\le89\) is implied, and this is not a solution of the full A245212 problem.

[Proof and replay](../A245212/a245212-v2-thirtysix-fixed-p97-terminal.md) · [Exact checker](../A245212/verify_v2_thirtysix_fixed_p97_terminal.js) · [Canonical receipt](../A245212/a245212-v2-thirtysix-fixed-p97-terminal-receipt.ndjson)
