# Exact A245212 q263 exclusion: original blocks 13–20

For exact v₂(n)=36 and exactly three distinct odd prime divisors `(43,263,r)`, this tranche excludes all 640 supports at original ordinals [960,1600), with 59 packets, 25,297 windows, and 2,955,011 second-axis slots. No earlier packet is repeated. See the [complete q263 proof map](../p43-q263-complete/README.md) for the resulting full scoped theorem.

The stable signed summary SHA-256 is `f42b0012d25ddb19c2c62ba17e9da9be6e56bcd62f8d250129bef638ec47aaad` and the transport index SHA-256 is `87ae9f31084f1b2b57e0fed29c10c196f65c24f625cce2b1da7c9a5d28eebd07`, both in two parts, concatenated in block order. Exact worker and independent explicit-divisor audit agree on every signed window and slot. Gate counts are 1,239,940 valuation bit, 1,631,449 valuation slope, 81,666 prime modulus and 1,956 full modulus. All other gates and equality counts are zero.

The root [independent valuation-band method](../p43-q263-tranche-1-4/README.md#independent-check-avoiding-the-exponent-quotient) regenerated all 59 exact owner inputs and independently ruled out every slot. None of the exponent bands touched an owner floor, no first coefficient vanished, and maximum prime valuation was three. Its replay transcript SHA-256 is `23b8dcf09ef34700208082e14ce25c684bcf3e8a19971e445082424c25964a22`.

```sh
bash replay-valuation-band.sh | diff -u valuation-band-replay.ndjson -
```

Use the [authenticated signed worker and explicit audit](../p43-q263-open/README.md) with the original block, block model and owner output from the command above to replay a signed packet. The independently generated B21–24 aggregate tail receipt is also included (SHA-256 `a8dcb0298894df09c5ef132b6a438e0da7e9a697e3f3b7a7f296bf9961db376f`); only B21 has nonempty windows, already exact in the previous pilot certificates.
