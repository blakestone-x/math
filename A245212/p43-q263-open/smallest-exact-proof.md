# Exact q263 block5/packet6 calibration

**Result.** Exactly the three original supports \((43,263,r)\) with \(r=3209,3217,3221\) are excluded at \(v_2(n)=36\): original ordinals 397, 398 and 399 in block 5 / packet 6. No other q263 packet was terminal-tested. The other 162 open active packets are not covered by this result.

The original block, model row and synchronous owner registration are unchanged from the candidate-free q263 stage. Their literal authenticated raw SHAs are `34b4ea484c7dcb35ea48244e588dbb6a607a37c1632b60f560d254b66952e207`, `3af5d9a29fa39ee653eec7d3d34522003adfbc3f4aee8e5d95c4389748203e66`, and `c204078bb7e371305afa7e190de1591603dcce68c35c6e0159cdd8c5689a8235`, respectively. Both primary and independent candidate-free preflight outputs were verified byte-for-byte against their frozen pins immediately before the authorized exact call. The scoped primary worker then ran in exact mode **once**, exited zero, and both stdout and stderr were durably preserved before independent audit. The independent checker rebuilt local \(H\) and \(\sigma\) by explicit divisor sums, evaluated the signed last-ray quotient via positive-denominator divmod, independently repeated the last-prime divisions when needed, and matched every signed ray/window digest and exact gate count.

| Original ordinal | Last original prime \(r\) | Windows | Slots | Outside owner | Bit bound | Sharper size | Prime modulus | Full prime-power modulus |
|--:|--:|--:|--:|--:|--:|--:|--:|--:|
| 397 | 3209 | 169 | 4348 | 42 | 442 | 1992 | 1871 | 1 |
| 398 | 3217 | 169 | 4393 | 42 | 476 | 2010 | 1863 | 2 |
| 399 | 3221 | 170 | 4401 | 33 | 478 | 2012 | 1875 | 3 |
| **Total** | | **508** | **13,142** | **117** | **1,396** | **6,014** | **5,609** | **6** |

All other gates, signed residual rows and witnesses are zero. The two signed residual identities are enforced and independently implemented for any full divisibility survivor; no such slot reached either residual comparison in this packet. For the remaining branches of q263, the open ledger must therefore remove only these three original ordinals and this single packet, leaving 1,597 supports, 162 active packets, 130,209 windows and 7,893,282 prospective slots from the previously staged active complement.

Terminal time was 262 ms, peak RSS 61,464 KiB, and maximum actual materialized exponent 389, under all original guarded limits. The highest tested last exponent was 103, the biggest last tested prime power 874 bits, and maximum actual \(|Z|/|\Theta|\) bit lengths 3004/2998. No off-scope block or q was executed.

| Frozen result | SHA-256 |
|:--|:--|
| `smallest-exact.ndjson`, literal stdout (3,133 bytes) | `75e8322de87c223aedd2e3424e96cd083e852bc979e44c38fcf403a95b15bf60` |
| `smallest-exact-stderr.ndjson`, literal stderr | `94445fdffcf7f9912b4880a6b959cf341ea564420d906b9b907ebc3c76f5188b` |
| `smallest-independent-exact.ndjson` | `741ca6fd7e6852ce196f4db97798f0b084f2f21c5b8bd6168fd2e41715312751` |
| Signed exact inner receipt | `de6deb813bfaf15aece27c3830e3e2cc9d302d1dd40f126ba123c55aa724d567` |
| Complete ordered per-support signed hashes | `3575b6454c695102e3d3c980ad913014a84e811b7059ff7acdcc6503e3a5538b` |

For the three signed ray and window hashes use the stored primary `receipt.perSupport` array. The independent audit matches it exactly, including the full per-support statistics. `smallest-exact-transport.ndjson` preserves both literal byte streams as separate gzip/base64 fields with their SHA values and byte counts. To replay the independent audit without another terminal invocation:
```bash
cat original-block5.ndjson block5-manifest.ndjson owners-5-6.ndjson smallest-exact.ndjson |
  timeout -k 1 45 python3 audit.py audit 5 6
```
Frozen source SHA values are worker `61064a0c6536657fce749ef650d5124e39429c5b92b8bdd7f4f38e46a9383e25` and independent audit `fd25e1accada01c7b2733a39277152820916bf5a4221d56edc81bb6b765f4b64`. This certificate contains no further terminal result or Git action.
