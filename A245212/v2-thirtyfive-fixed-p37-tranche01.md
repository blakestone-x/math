# A245212 \(v_2=35\): fixed \(p=37\), blocks 1–8

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **2,048 fixed supports in absolute rows \([0,2048)\)** of the [ordered \(p=37\) catalog](v2-thirtyfive-fixed-p37-preflight.md). Here \(n=2^{35}37^b q^c r^d\), \(37<q<r\) odd prime and the exponents positive. This comprises the 72 exact terminal selectors of the present tranche and the separately frozen [block 8 shard 8 pilot](v2-thirtyfive-fixed-p37-block8-shard8.md). It does not cover any shard from blocks 9–63.

The [nominal support partition](nominal-prime-upper-support.md), [conditional ordered vertex proof](v2-thirtyfive-fixed-p67-preflight.md) and [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md) justify the immutable block geometry. The arithmetic preflight proves the high symbolic floor retirement without ever constructing a power at those exponents. Each execution verifies the canonical SHA-256 of its packed block, checks the actual ordered support pairs and all shard boundaries, recomputes the exact first and second windows only for its selected interval, and verifies every per-support estimate before any ray work. The two disjoint first-below-cap partitions raise earlier-coordinate floors in later branches. Thirty-nine supports here have empty analytic first windows.

For each ray, with last prime \(v\), set \(Y=v^{B-1}\) for \(B\ge2\), \(Z=(v-1)S'-H'\), and \(T'=36D'(v-1)-vH'\). The equation implies \((vY-1)Z=(v-1)BYT'\). A simultaneous zero pair is impossible by the preflight proof. For nonzero like signs, require \(v\mid Z\), the sole \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). If a ray passes all those filters, the code computes both defects and confirms the cleared ray defect equals \((v-1)^2\) times the original equality defect. It exits immediately on a witness or disagreement and records exact tuple and defect digests for any failed final comparison. No ray survived to that step in the tranche or pilot.

| Block | Shards incl. pilot | Analytic only | First slots / H-only cuts | Windows | Ray slots | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 7 | 0 | 24,712/174 | 35,525 | 1,927,779 | 693,211 | 1,199,735 | 284 | 6,037 | 28,512 |
| 2 | 9 | 10 | 20,943/129 | 26,872 | 2,488,631 | 477,843 | 1,928,956 | 139 | 36,324 | 45,369 |
| 3 | 12 | 1 | 28,071/43 | 34,504 | 3,350,325 | 706,557 | 2,562,323 | 135 | 30,487 | 50,823 |
| 4 | 7 | 6 | 24,547/168 | 35,089 | 1,984,934 | 689,898 | 1,251,194 | 263 | 5,676 | 37,903 |
| 5 | 9 | 7 | 21,388/151 | 28,109 | 2,443,372 | 544,229 | 1,796,624 | 108 | 44,746 | 57,665 |
| 6 | 11 | 7 | 25,641/48 | 31,279 | 3,024,473 | 603,368 | 2,335,457 | 160 | 30,830 | 54,658 |
| 7 | 10 | 0 | 27,475/131 | 37,218 | 2,676,984 | 704,674 | 1,920,420 | 165 | 12,285 | 39,440 |
| 8 | 8 | 8 | 21,912/164 | 30,310 | 2,074,780 | 645,150 | 1,391,306 | 146 | 18,025 | 20,153 |
| **Union** | **73** | **39** | **194,689/1,008** | **258,906** | **19,971,278** | **5,064,930** | **14,386,015** | **1,400** | **184,410** | **334,523** |

Every block has 256 supports. There were zero coefficient-zero rejects and zero exact comparison receipts. Displayed gate counts are exclusive and sum to all entered rays. The exact observed peak \(Z\)/last-power bit lengths were 5,924/36,206. The measured local, auxiliary pair certificate and last-base constructed exponent maxima were 8,889, 350 and 4,327. Every process enforced the 20,000 cap, including the multiplication by the base, and its immutable per-support and per-shard budgets. The stress cases block 1 shard 1 and block 3 shard 8 passed, at peak RSS 90,200 and 87,420 KiB respectively.

## Replay and compact result manifest

Place `verify_v2_thirtyfive_fixed_p37_tranche01.js` and `verify_v2_thirtyfive_fixed_p37_preflight.js` next to `verify_v2_thirtyfive_fixed_p37_tranche01_replay.sh`, then run:
```sh
bash verify_v2_thirtyfive_fixed_p37_tranche01_replay.sh
```
The driver reuses any exact `v2-thirtyfive-fixed-p37-blockB.json` files in the same directory (or `P37_BLOCK_DIR`), verifying each byte hash; absent files are generated once per block under the 20-second catalog cap and reused only for that block. It runs one process at a time, with 45-second terminal timeouts, 64 MiB old heap, 150 MiB hard measured RSS and fail-closed execution. It skips 8/8, whose existing executable is unchanged. The 72 observed new terminal processes took 0.412–2.307 seconds each and peaked at 65,440–92,228 KiB. Final source was syntax-checked after adding only the literal observed digests, exclusive counters, maxima, and receipt assertions. The shell driver was syntax-checked.

The companion compact `v2-thirtyfive-fixed-p37-tranche01-results.json` stores each selected shard's precise row interval, preflight and result digest, counters, peak exponents, and receipts. Its row columns are `[block,shard,start,end,analyticOnly,first,HonlyCuts,planDigest,resultDigest,counts,[maxLocal,maxLast,maxPair],receipts]`. The `counts` column names are in the JSON. The separate pilot is listed separately and included in the summed totals. SHA-256 including final newline:
- Exact source: `4baf7acb556902fb29890dc9e6736e0bc386fba056b4186f82e88027e2a6183a`.
- Guarded sequential shell driver: `288d45361763b1c6b52e6e9fabb3cbcc5817d4d12199393c7e57af0c7887ef7c`.
- Compact result manifest: `a39cf0b6b10728f087d1aca0fc27424a49ae853647cecc1e92c050ba8c6e8e33`.

This excludes the first 2,048 of 15,903 fixed \(p=37\) supports, leaving **13,855** at rows \([2048,15903)\). No broader \(p=37\) or full \(v_2=35\) result is claimed.

## Independent replay

The root independently ran all 72 newly covered shards, joined the separately verified pilot, and reproduced every exact row interval, digest, counter, maximum, and comparison receipt in the fixed manifest. The intervals are contiguous across [0,2048). Peak measured RSS in this independent run was 93,852 KiB.
