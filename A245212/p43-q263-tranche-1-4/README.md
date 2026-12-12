# Exact A245212 q263 exclusion: original blocks 1–4

For exact `v₂(n)=36` with exactly three distinct odd prime divisors `(43,263,r)`, every support in original ordinal range `[0,320)` is excluded. This means ten candidate-free packets, 320 supports, 23,979 owned windows, and 345,517 second-axis slots. The [original bounds and owners](../p43-q263-remainder/README.md) and [generalized signed checker](../p43-q263-open/README.md) are unchanged. Neither the B21/K1 nor B5/K6 packet was rerun in this tranche, and no support outside blocks 1–4 was included.

The signed run reports 7,673 owner-floor rejections, 31,970 valuation-bit rejections, 167,748 valuation-slope rejections, 137,866 prime-modulus rejections and 260 full-modulus rejections. All other categories, including equality witnesses, are zero. Each original signed stdout and its independent audited receipt is preserved in the `tranche-1-4-capture` and `tranche-1-4-audit` records. Their compressed literal payloads are contained in those JSON records. `tranche-1-4-summary.ndjson` gives the stable per-packet coverage and raw hash ledger.

## Independent check avoiding the exponent quotient

For a fixed first-axis exponent and second-axis slot, calculate the divisor sums by closed forms and set `Z=(v−1)Q−P`, where `v` is the last prime. Reducing the signed identity from the previous packet proof modulo `vᵈ` shows that an equality with last exponent `d` requires `vᵈ | Z`. If `Z=0`, equality instead requires both signed coefficients to vanish. Over this tranche `Z` never vanished, its maximum prime valuation was three, and just seventeen putative last exponents met their exact owner lower floor and the valuation band. Direct evaluation of the original residual rejected all seventeen without using the quotient formula or any signed-filter ordering. All ten owner exports were independently regenerated and matched the byte pins.

```sh
bash replay-valuation-band.sh | diff -u valuation-band-replay.ndjson -
```

The exact replay receipt has SHA-256 `62a49f0c7b383b33e68e496671755e92216fab8ac71272b3b07390e5a6caedac`. The signed summary SHA-256 is `0a25ae1d7ffef06e81796d3e1d41816b7f40d2ea204691f44b180392b44c942f`.

After this tranche and the earlier exact packets, the still-open active scope is 152 packets, 1,277 supports, 106,230 windows and 7,547,765 prospective slots. No closure of the whole q263 slice is asserted.
