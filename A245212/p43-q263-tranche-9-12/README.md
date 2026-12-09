# Exact A245212 q263 exclusion: original blocks 9–12

For exact v₂(n)=36 and exactly three distinct odd prime divisors of the form (43,263,r), this batch excludes all 320 original supports in ordinal range [640,960). They form 60 active packets with 32,122 disjoint owned windows and 2,925,765 second-axis slots. No previously closed packet or support outside this tranche is counted.

The paired `tranche-9-12-summary` parts preserve the full per-packet signed receipt pins (concatenated SHA-256 `97e24ad2e35852cd25a37ec420ac6bcf8a2fb734b5c7ac167302c08b1d18eb88`); `tranche-9-12-transport-index` gives the literal stdout and independent replay hashes. All frozen exact runs and the explicit-divisor independent replays agree. The mutually exclusive gate totals are 6,026 owner floors, 413,990 valuation-bit, 1,700,799 valuation-slope, 795,577 prime-modulus, and 9,373 full-modulus, with all other categories, including equality, zero.

## Independent valuation band

Each owner record was separately regenerated from the unchanged original arithmetic and model, and all sixty agree with the frozen raw pins. The [direct valuation method](../p43-q263-tranche-1-4/README.md#independent-check-avoiding-the-exponent-quotient) does not use the quotient formula for the final exponent or the signed gate order. Across all 2,925,765 slots, no valuation band reaches the owner floor, the first coefficient never vanishes, and the largest observed last-prime valuation is three. Thus no full residual is needed in this independent audit. Its complete transcript has SHA-256 `0cf401dd789b5cf9e262ce2a177b73191102bdbd1d6236e0415a9b3eb0e7b891`.

```sh
bash replay-valuation-band.sh | diff -u valuation-band-replay.ndjson -
```

To replay the signed checker on a single packet, use the [authenticated worker and explicit-divisor auditor](../p43-q263-open/README.md) on these original block and model bytes and the owner output by this shell script.

Remaining after this tranche: B13–20, original ordinals [960,1600), 59 packets / 640 supports / 25,297 windows / 2,955,011 second-axis slots. The complete q263 slice is not claimed closed in this branch.
