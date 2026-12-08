# Fathom proof batch 336: exact v₂=36 forces the smallest odd prime to be at most 73

If \(H(n)+\sigma(n)=2n\tau(n)\), \(v_2(n)=36\), and \(n\) has exactly three distinct odd prime divisors, then its smallest odd prime is at most 73.

The [arithmetic preflight](Fathom-proof-batch-2026-12-08-332utc.md) yields 200 possible ordered supports at smallest prime 79, with no positive-mixed or near exceptions. After excluding [one pilot](Fathom-proof-batch-2026-12-08-334utc.md), the four disjoint exact runs exclude the other 199, accounting for all 176,547 prospective slots. Of these, 1,794 miss the owner floor, 17,209 fail a necessary bit bound, and 157,544 fail exact divisibility. Nothing reaches either signed equality check. An independent fresh replay matched all four exact detailed receipts against bounds independently regenerated from the frozen preflight. The prior result already [excludes all smallest primes at least 83](Fathom-proof-batch-2026-12-08-330utc.md).

This does not exclude the remaining smaller primes. [Proof and exact replay](../A245212/a245212-v2-thirtysix-fixed-p79-remainder.md)
