# A245212 at \(v_2=35\): all 15,903 fixed \(p=37\) supports

There is no solution of \(H(n)+\sigma(n)=2n\tau(n)\) with positive exponents on a fixed negative-mixed ordered support \((37,q,r)\) in the [dyadic-35 symbolic partition](v2-thirtyfive-fixed-p37-preflight.md). This claims precisely the 15,903 supports in the pinned \(p=37\) fixed catalog.

## The exact terminal proofs being combined

| Proof | Blocks | Absolute row interval | Shards | Supports | Analytic only | Ray slots |
|:---|:---|:---|---:|---:|---:|---:|
| [Tranche 01 and separate 8/8 pilot](v2-thirtyfive-fixed-p37-tranche01.md) | 1–8 | \([0,2048)\) | 73 | 2,048 | 39 | 19,971,278 |
| [Tranche 02](v2-thirtyfive-fixed-p37-tranche02.md) | 9–24 | \([2048,6144)\) | 156 | 4,096 | 98 | 43,411,721 |
| [Tranche 03](v2-thirtyfive-fixed-p37-tranche03.md) | 25–44 | \([6144,11264)\) | 204 | 5,120 | 165 | 56,793,474 |
| [Tranche 04](v2-thirtyfive-fixed-p37-tranche04.md) | 45–63 | \([11264,15903)\) | 213 | 4,639 | 315 | 60,274,702 |
| **Union** | **1–63** | **\([0,15903)\)** | **646** | **15,903** | **617** | **180,451,175** |

This proof uses the four terminal proof packets, their caps and ordered outcome digests. The **read-only union checker** verifies the pinned manifest and every tranche and section byte digest; it does not rerun an arithmetic window, compute an exponent, or carry out a new ray test. It verifies there is one and only one receipt for each local shard of each of the 63 blocks, checks all half-open intervals against the manifest in order and against the running cursor, and explicitly inserts the independently replayed 8/8 pilot as its one covered row. For every receipt it checks the first/second budget totals against the immutable plan, slot accounting and bit/exponent caps, and the exact final-comparison record count. Any contradictory digest, missing shard, duplicate row, gap, unaccounted ray or unresolved comparison fails closed.

The accepted global phase counts are 1,579,500 first slots, 5,266 H-only first cuts, 1,988,094 nonempty second windows, and 180,451,175 visited rays. All terminal rejections were as follows:

| Exclusive outcome | Exact count |
|:---|---:|
| Coefficient-zero case | 0 |
| Opposite signs | 40,784,189 |
| \(v\nmid Z\) | 134,321,878 |
| Below the raised last floor | 8,116 |
| Exponent bit bound | 1,973,482 |
| Last-prime power does not divide \(Z\) | 3,363,510 |
| Exact final comparisons | 0 |
| **All ray slots** | **180,451,175** |

The attained maximum \(Z\) and trial last-power bit lengths were 5,924 and 45,826; largest actual ordinary-local, auxiliary pair and last-prime exponents once materialized were 8,889, 350 and 4,474. The preceding exact scripts guard at 20,000 including multiplication by the base and avoid the large symbolic floor powers. No p37 candidate reached the direct/ray equality gate, so no comparison receipts or unresolved candidates remain.

## Read-only replay

Place `verify_v2_thirtyfive_fixed_p37_union.js` next to the frozen `v2-thirtyfive-fixed-p37-manifest.json` (or three original same-stem fragments `.part1` through `.part3`), the four tranche `-results.json` files, and their packet section JSON files under the original stems. Run:
```sh
node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p37_union.js
```
An optional directory argument points to those same frozen files without moving them. This is only a proof-packet checksum and coverage replay, not another terminal replay. The same final code also supports a read-only `--bundle` stream of JSON lines `[filename,exactText]` ending in `END_P37_UNION`; this transport was used for the observed successful audit in a read-only workspace. It guards peak RSS at 150 MiB.

The exact ordered union receipt digest is `ade7fccecdde3f58cfe7c98dbf91823e00ea4363f2d1a66283fa0769b41aef89`. Canonical source SHA-256 including final newline `3725bcae6a3f352f75c863b11fca883f1cb94dacc05c884c10d25723bc63151f`. The exact emitted `v2-thirtyfive-fixed-p37-union-results.json` SHA-256 including final newline is `784f62bfbe8da1df943acc49ac49f5ed699e18b688a1a85ed06ab85fa9a5817e`.

This exhausts \(p=37\) in the 31,000 fixed upper class. The separate [dyadic-35 completion proof](v2-thirtyfive-three-odd-prime-complete.md) explains how the other fixed first primes and the earlier nonfixed classes complete the **exactly three distinct odd-prime-divisor** statement.

## Independent coverage check

The root reproduced the frozen read-only union results byte-for-byte. It also independently reconstructed and summed all 646 terminal result records from the four own execution replays plus the one pilot, verifying unique shard IDs, contiguous support intervals, exact total gates and empty comparison receipts. SHA-256 of the root's ordered diagnostic ledger was `2e54276206aeb51d16120da64ae5cc11107c10de1e16ed70eceac1a221135aa9`.
