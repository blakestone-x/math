# Supplementary exact finite checker
Run `node GRT-Dicke-Node-Induced-check-20261224.js` from the downloaded packet. Node's 32-bit masks are exact for n ≤ 10. All potential values 0, 1, 1/2, 1/4 and 3/4 are exactly representable binary rationals. For each sampled multigraph, the checker tests whether a perfect matching exists, then recursively enumerates compatible matchings for every size-k target subset and independently tests the two structural conditions. The high-density binary sample uses k=n/2. It is a reproducible sanity check, not a complete enumeration or substitute for proof/cold review.

Source SHA256 f2d3bc6f81b5937b22c611f2b692d27d1a84d9b8426190b166dee03c59953ac0, 2304 bytes. Replay Dec 24 2026:
```json
{
  "count": 3902,
  "realized": 810,
  "types": {
    "binary": 1108,
    "half": 1169,
    "nonbinary": 376,
    "forcedYes": 1249
  },
  "disagreements": [],
  "totalDisagreement": 0,
  "seed": 3315491390
}
```
