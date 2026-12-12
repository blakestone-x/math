# A245212 at \(v_2=36\): exact positive-near \((67,79)\) remainder

**Theorem (exact computer-assisted enumeration).** No integer \(2^{36}67^f79^e r^d\), \(r>79\) prime and positive exponents \(f,e,d\), in the \((67,79)\) positive-near family satisfies \(H(n)+\sigma(n)=2U(n)\). This follows from the 142-prefix exact remainder here and the [two disjoint prefix pilots](a245212-v2-thirtysix-p67-q79-near-pilots.md). This theorem concerns only the ordered pair \((67,79)\), not the different positive p67 pairs or the fixed negative-mixed p67 scope.

The [affine finite preflight](a245212-v2-thirtysix-p67-q79-positive-near-preflight.md) proves the disjoint cap split \(b<74\) or \(c<72,\ b\ge74\), exact prefix and exponent-column bounds, and finite bit caps. The two already-proved prefixes \((u,e)=(79,15),(79,71)\) occupy original zero-based rows 87 and 143. The input extractor excludes both **before the terminal program**; they are not synthetic or empty rows. The terminal program authenticates each permitted input's length and SHA-256 before any local arithmetic, and then checks frozen order and exact owner intervals before any last-base recovery. It recomputes the exact bounds only for that authenticated subset.

### Exact cover and authenticated owner plans

The original preflight prefix-row digest is 11b5cb93424a9e869656a59bcff89f98f4480d1829fc7d981a699650cffc7269 and its original affine-column digest 3002a15c67bc7860a491c7baef6804107f245932e48844b17a037f45624ad34d. The 21 remainder owner plans were independently rebuilt arithmetically before terminal runs and pinned per selector. Offline only, the real **archived pilot owner records** were merged back in original order with the remainder owner records to check the original affine-column digest exactly. No pilot calculation or pilot placeholder entered any terminal process. Every selector is at most 55,000 slots and has bounded authenticated NDJSON input. The compact manifest gives the input and owner hashes and separate gate, ray, window and compact per-prefix hashes for every selector.

| Selector | Original half-open prefix ordinals | Kept prefixes | Columns | Entered slots | Exact selector receipt digest |
|---:|:---|---:|---:|---:|:---|
| 1 | [0,24) | 24 | 1472 | 53100 | aebb9d4daf32a8261ebdf1784d3e9288a78d95165a0f932a9c0a134d840bc60a |
| 2 | [24,32) | 8 | 958 | 51331 | a7c39d07af7b1ae5f10a1170df37d865d5672e17c1958d9f26c871636ac48581 |
| 3 | [32,37) | 5 | 770 | 47578 | 7278750899d4acb7f6aa13ba73f65991fa562adb1814adebb4e1a15a11d1e04c |
| 4 | [37,40) | 3 | 551 | 45162 | b5a38c4b98521d71e0bc5c9b2ae6711e40a59fa17e867ba7d45c1897254298cd |
| 5 | [40,42) | 2 | 308 | 39339 | f149ff17238cfbc9379a989889e2d5c5612160f4d7acdf139f702dca0039fcb9 |
| 6 | [42,44) | 2 | 319 | 42237 | 11fbe40f8329da965d5d81a3f5212daf2a727852769685b8717ae554c122c518 |
| 7 | [44,46) | 2 | 329 | 45008 | 99b4e669e5ce074724ca58a376998cf957fe1a8d84cb1ae8c4dd5cabdef94fc9 |
| 8 | [46,48) | 2 | 341 | 48310 | e49035399022682434814a1a1c8fcea4650d76ac35aaad4e6400bb794f6cb734 |
| 9 | [48,50) | 2 | 327 | 45750 | 49ca50b22e7a998516588d3b4acc77b7a701f1ff272186adf8092e5dbf910708 |
| 10 | [50,53) | 3 | 415 | 53793 | 66d801c898dae4dac10bae510052ef5f9385742770bfb7e0fc7f650c0955703c |
| 11 | [53,56) | 3 | 355 | 43502 | ca5c70714be2accc92432b4640d9f5e4f0faf3c235e6c126c6716cda4f21e14a |
| 12 | [56,60) | 4 | 410 | 48444 | 17d61282fc6e179558fd793c63ed6f9eb876626a083116a257143cad041450ff |
| 13 | [60,65) | 5 | 448 | 51885 | 509f05192f1bcb6eb023f6d6be9660f80bc9b37571dcf6ae0cbf11a2f9758b8a |
| 14 | [65,71) | 6 | 472 | 54708 | bdf598df6ea6185a6cacfd634d1098103f57f734746442763e0772970c934401 |
| 15 | [71,105) | 33 | 950 | 51008 | bd26890a380a7eabfb2f7057403e875f278b8334a5256390f32fcb34c4a81119 |
| 16 | [105,109) | 4 | 284 | 44180 | 1174a65342f26aabee52ff693dbf97866934ee9980b5396762b9a49a1ce97d23 |
| 17 | [109,113) | 4 | 326 | 53746 | 35c2ad6413500706e244976b5389a79cbc1d3590a96ccbdd78d5504247affb76 |
| 18 | [113,116) | 3 | 276 | 47901 | 6dab944a71838781be68b64a368748db2f0a665fd1ea636bf55bc1fef012e854 |
| 19 | [116,120) | 4 | 298 | 50255 | ac737890f1774a694288fb247a158a22448c26fcfc4babe3b4cd31f5aa6778e6 |
| 20 | [120,129) | 9 | 344 | 54298 | 3c7ab5a2b627e648aabc3b30fb99da686e6cfb385fda2162664f22a4bbff964a |
| 21 | [129,144) | 14 | 152 | 23356 | c1544c3c607a34f841897a50cfc26324ad14162c88fc9c56fc9638218bc7d99d |
| **Remainder** | | **142** | **10,105** | **994,891** | |

### Exact recovered-base checks

After fixing \(u^e\) and \(v^f\), let \(P,Q,W'\) be exact H, sigma and target prefix values. With shifted last exponent \(D=d+1\), use \(g=D(W'-P)-Q,\ N=(D-1)P+Q\). The certified last base is \(r=\lceil N/g\rceil\); check \(g>0\), \((r-1)g<N\le rg\), \(r\ge83\), and \(r\le R\) in the bounded negative branch. The pinned owner floor and interval and the last-base/power bit caps are checked exactly; arithmetic discrepancies abort.

A proper small-prime divisor (tested primes through 127) proves a recovered integer composite. Non-rejection by the small factor list does **not** assert primality. Put \(w=r-1,\ Z=wQ-P,\ \Theta=wW'-rP,\ Y=r^d\). One zero coefficient is impossible by the last local equation, and a possible solution has \(Y\mid Z\), so the code tests \(r\mid Z\) first to avoid most powers, followed by exact \(Y\mid Z\) if necessary. It never relies on pseudoprime status to reject a failed equality. A surviving slot is checked by both signed residuals
\[
 \mathrm{direct}=P H(r^d)+Q\sigma(r^d)-W'U(r^d),\qquad
 \mathrm{scaled}=(rY-1)Z-wDY\Theta .
\]
The source asserts \(\mathrm{scaled}=w^2\mathrm{direct}\). Only if both residuals vanish does it resort to exact factor trial beyond 127, distinguishing a composite from a true verified prime witness. It would halt and report a true witness. There were none.

The 994,891 remainder slots gave 878,909 proper small composite exits, 115,936 exact \(r\nmid Z\) exits, 45 exact \(r^d\nmid Z\) exits and **one** failed signed-equality check. Other gates were zero. The single exact equality-test candidate was \((u,e,v,f,r,d)=(67,7,79,28,263,1)\), with signed residuals:
    
    direct = -274547646281797381407476859111972982524767913363610486690539681270955347585764
    scaled = -18846048631367699449334841516882273412430168644931678248385405881163458879677184016

Direct weighted local power sums independently reproduced the original value and its factor of \((263-1)^2\) for the scaled value. Both are nonzero. The two earlier pilots add 331 slots (301 proper composites, 30 exact nondivisibility), so all 995,222 preflight slots across the 144 prefixes are accounted for across these disjoint exact scopes.

### Replay

    python3 build_v2_thirtysix_p67_q79_near_remainder_bounds.py "$j" PREFLIGHT_ROWS_1 PREFLIGHT_ROWS_2 > "bounds-$j.ndjson"
    timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtysix_p67_q79_near_remainder.js "$j" < "bounds-$j.ndjson"

Only \(j=1,\ldots,21\) are allowed. Run one at a time. The helper tested all twenty-one original-selector hashes. The terminal input and all owner windows are authenticated; exact exponent materialization is strictly \(<20000\), with 44 seconds internal, command 45 seconds/64 MiB old heap, and peak RSS guard 150 MiB. Maximum observed internal elapsed time was 0.390 s, peak RSS 74,328 KiB, and largest materialized exponent 253. All 21 raw stdout files were saved separately before advancing and reread to verify 142 unique ordered prefix keys, exact slot and column sums, and omission of both pilots.

- Exact terminal source SHA-256: 309e9775c5e0835612d3aef7ffaa0c69a3e1bb6c6fd2e1ebb937d34e1835ef1d.
- Bounds helper SHA-256: 5e41aa813cff30ef505321031469c6d466781dfe51713ee7d4835ed48812ab4d.
- Canonical 21-line compact manifest (without per-prefix rows or timing/RSS; with literal signed residual records and final newline), 20,724 bytes, SHA-256 bbd9538ab623985c4003bb2b67dbc688b630182e0cca4c57967e2b0004bea09e.

Independent replay reproduced each of the 21 exact remainder summaries and both pilot receipts. The sole candidate reaching both equality forms was also checked separately by directly summing the prime-power divisor sums, without the residual shortcut. Its residual is nonzero.
