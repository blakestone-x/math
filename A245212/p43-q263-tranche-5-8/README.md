# Exact A245212 q263 exclusion: original blocks 5–8

For exact v₂(n)=36 and three distinct odd prime divisors of the form (43,263,r), this batch excludes the remaining 317 supports in original blocks 5–8, 33 active packets with 48,811 disjoint windows and 1,666,989 second-axis slots. The previously excluded B5/K6 packet was not rerun; no other block was included. Together with the preceding exact runs, this accounts for all original support ordinals 0–639 in addition to the separately documented end blocks.

The stable signed receipts are in `tranche-5-8-summary.ndjson` (SHA-256 `e718d4e7761c4352edfb8cfef505e59d476d8980a426ab539ecc860b61fb4af7`); the literal-output receipt hashes are in `tranche-5-8-transport-index.ndjson`. All signed arrays were replayed independently. The mutually exclusive gate counts are 11,583 owner floors, 162,650 valuation-bit, 697,927 valuation-slope, 791,109 prime-modulus, and 3,720 full-modulus; all others, including signed residual survivors and equality, are zero.

## Independent direct valuation replay

The [same exact arithmetic as the first tranche](../p43-q263-tranche-1-4/README.md#independent-check-avoiding-the-exponent-quotient) was independently repeated on all 33 newly closed packets. All 33 regenerated owner exports have the frozen raw SHA and lengths. Without using the exponent quotient or the signed filter ordering, the valuation band over all 1,666,989 slots permits just ten final exponents above the owner floors. Direct evaluation of the original residual rules out all ten. No first coefficient is zero and its largest last-prime valuation is three. The replay transcript SHA-256 is `192fd35ea95cf63a44e9cc60b26362ee3f4eac9af65d5b6eff08ac4406d3633a`.

```sh
bash replay-valuation-band.sh | diff -u valuation-band-replay.ndjson -
```

To rerun a single signed pair, use [the existing authenticated worker and auditor](../p43-q263-open/README.md) with the matching original block, block model and `owner-B-K.ndjson` produced by the shell replay. The independently regenerated owner records have the same raw pins as the signed ledger.

Remaining before any subsequent tranche: original ordinals [640,1600), 119 active packets, 960 supports, 57,419 windows, and 5,880,776 prospective slots. No full q263 claim is made.
