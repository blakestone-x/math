# A245212 v2=36: complete fixed p53 remainder

**Exact scope.** This excludes the 1,259 remainder supports with three fixed odd primes and smallest odd prime 53 in the negative-mixed finite branch. The original support at zero-based ordinal 488, (53,131,1361), was tested in the earlier independent four-slot pilot and is absent from every remainder packet. Together they exhaust all 1,260 fixed p53 supports. The fourteen ordinary positive mixed pairs are separate, and this proof makes no claim for any smaller first prime or any other number of distinct odd prime divisors.

The complete candidate-free support proof and resource envelope are in the [p53 fixed preflight](../p53-ordinary-complete/fixed-preflight.md). The immutable selector SHA is 3f39581fe7d21e85f6278730937a8c59eab217b8d28b7cc39cb7c9c303206bf0 and the ordered historical raw row catalog SHA is 2d7864931b030a37afca2b66bbdfb58d604d6376bcc231d03eb80797dd719f41. Both are independently authenticated by the runner; each worker separately authenticates the complete manifest and the exact selected packet before any calculation. It checks both endpoints, the exact increasing original row order, and rejects the pilot ordinal and support before support-specific arithmetic. Every packet has at most 80 supports and 55,000 slots.

## Exact owner and arithmetic checks

An arithmetic-only model regenerates each support's exact raw and nominal gap, axis floors, top and pair cutoff, H-only retirements and disjoint first/second windows. It compares every original bounds row exactly, checks all support and whole-packet quotas and freezes the ordered window digest and per-support ownership digest. All 41 model digests were recovered before running the terminal branch and are pinned in the final collector. The exact worker independently recovers the same model digest from the same packet before accessing any terminal slot. Empty support rows remain genuine arithmetic retirements, not terminal tests or synthetic support rows.

For each second window fix its first two exponents, left base v and shifted exponent B=e_v+1, with the disjoint lower owner bound. Write P,Q,W for the resulting unscaled H, sigma, and target coefficient, w=v−1, Z=wQ−P and Θ=wW−vP. The cleared exact last equation is
    (vY−1) Z = w B Y Θ,  Y=v^(B−1).
The two coefficients cannot both vanish: if Θ=0 then v divides a shifted earlier exponent, implying P/Q>v−1. If exactly one vanishes or their signs differ there is no solution. For nonzero same-sign coefficients the only possible B is floor(vZ/(wΘ)), since at a solution the difference from B is B/(v^B−1) in (0,1). Reject B<2 and owner violations. The necessary divisibility Y|Z gives B−1<ℓ(|Z|); enforce this before any trial power, then exact remaining divisibility. Every possible survivor would have both signed direct and scaled equations computed; the collector independently recomputes each logged original value from explicit local divisor sums. No slot reached this final branch in this run, so the independent signed-survivor count is zero. The code fails closed on a guard violation, coefficient anomaly, digest mismatch, signed disagreement or candidate equality; raw diagnostic evidence is retained rather than widening or continuing.

## Exact coverage and replay

| Replayed fixed remainder | Count |
|:---|---:|
| Authenticated selectors | 41 |
| Original support rows (pilot omitted) | 1,259 |
| Second windows | 83,387 |
| Exact terminal slots | 2,106,146 |
| Outside last-exponent owner | 16,201 |
| Bit-length valuation obstruction | 260,608 |
| Exact nondivisibility by last power | 1,829,337 |
| All other gates; comparisons; possible witnesses | 0 each |

All slots are accounted for exactly. With the separate fixed pilot, 2,106,150 slots and 83,388 windows over the complete fixed p53 class are now closed.

    python3 fixed-runner.py --catalog fixed.catalog --manifest fixed-selectors.ndjson --worker fixed-worker.js \
      --mode model --lo 1 --hi 41 --out ./p53-model
    python3 fixed-runner.py --catalog fixed.catalog --manifest fixed-selectors.ndjson --worker fixed-worker.js \
      --mode exact --lo 1 --hi 41 --exact-scope p53-fixed:1-41 --out ./p53-exact

The runner performs one process at a time and two independent invocations (model, then exact) per selected index. It authenticates source, full catalog and selector manifest, captures raw receipts atomically before validating, and reuses an existing validated raw receipt on resume. Every child is guarded at 45s/64 MiB Node old heap plus an internal elapsed cap <44s and process RSS ≤150 MiB, and actual exponents are strictly <20,000. Observed max exact child time 1.516s, max RSS 64,632 KiB, largest actual exponent 2,509 and summed exact child time 35.713s. These are measurements, not proof parameters.

- Worker SHA 2cacee9c454d65d9be070392f8017253cb162134086146a86c9a5716169b94d1.
- Pinned runner SHA 0a1f0194f345f7eea434f3a3da37cd4e74b02e22f1750dae70d7e5ab181582d3.
- Ordered model union SHA 2a98fe5095944272231d7b04a63745123016363b8df348a17d816d73a53b6356.
- Ordered exact union SHA d4a5bac51ceece9e58b6c5c0b78ffef6a793c23b0764a6c66f0a51108bc1461a.
- The exact union is the 41 canonical selector commit lines, one per ID, in order. Each line includes the authenticated packet and model digests, both full and canonical receipt digests, window and slot totals, every gate count and both ordered ray hashes. Nine contiguous raw/canonical tranche pairs preserve each process's unmodified stdout in private notes; a separate summary pins their populations and digests. The terminal scope excludes exactly the original pilot without any recomputation.

