# Fathom proof batch 323: first odd primes 101 and 103 excluded at exact \(v_2=36\)

There is no \(n=2^{36}p^bq^cr^d\) satisfying \(H(n)+\sigma(n)=2n\tau(n)\) when \(p\in\{101,103\}\), \(p<q<r\) are odd primes, and \(b,c,d\ge1\). The [support partition and bounds](Fathom-proof-batch-2026-12-08-321utc.md) give exactly ten relevant supports. In the exact run, all 14,420 prospective last-exponent rays fail: 176 violate their window's owner floor, 1,155 fail a bit-length bound necessary for divisibility, and 13,089 fail exact divisibility. Neither equality is reached.

This extends the previously proved first-prime-107 case. First prime 97 has a finite plan but has not been terminal-tested in this batch. The unrestricted three-odd-prime slice at \(v_2=36\) remains open.

[Proof and replay](../A245212/a245212-v2-thirtysix-fixed-high-terminal.md) · [Exact checker](../A245212/verify_v2_thirtysix_fixed_high_terminal.js) · [Canonical receipts](../A245212/a245212-v2-thirtysix-fixed-high-terminal-receipt.ndjson)

Independent replay reproduced both full support receipts. An audit version that replaced division by the full candidate power with repeated exact division by the last prime reproduced both receipt digests and all ray categories.
