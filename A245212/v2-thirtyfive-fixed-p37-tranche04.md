# A245212 at \(v_2=35\): exact fixed \(p=37\), blocks 45–63

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs on the **4,639 fixed supports in absolute rows \([11264,15903)\)** of the [frozen ordered \(p=37\) catalog](v2-thirtyfive-fixed-p37-preflight.md), with positive exponents on all three odd primes. These are precisely the 213 disjoint terminal shards in blocks 45–63. Earlier terminal blocks were not rerun.

The [conditional vertex test](v2-thirtyfive-fixed-p67-preflight.md), [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md), and p37 preflight justify the exact first-below-cap partitions, including no-power retirement of high symbolic floors and raised earlier floors in later branches. A shard checker verifies the immutable block SHA, exact support order and shard geometry before recomputing every per-support bound in its selected interval. Of these supports 315 are analytic-only.

With \(v\) the last base, \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), and \(T'=36D'(v-1)-vH'\), the equation implies \((vY-1)Z=(v-1)BYT'\). Both coefficients cannot vanish simultaneously. For nonzero like signs require \(v\mid Z\), the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) meeting its raised floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). A ray passing those necessary filters would undergo both exact integer comparisons, with the cleared ray defect checked against \((v-1)^2\) times the original equality defect. The checker stops on an actual witness or formula discrepancy. It otherwise receipts any completed failed final comparison with coordinates and both defect digests. No ray in this tranche reached that gate.

| Block | Supports | Shards | Analytic only | First slots / H-only cuts | Windows | Ray slots | Opposite signs | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 45 | 256 | 11 | 11 | 25,764/72 | 31,876 | 3,136,937 | 698,822 | 2,322,757 | 181 | 42,079 | 73,098 |
| 46 | 256 | 11 | 8 | 28,723/67 | 35,778 | 3,234,389 | 713,769 | 2,420,000 | 144 | 29,308 | 71,168 |
| 47 | 256 | 10 | 13 | 26,896/81 | 34,035 | 2,936,919 | 762,485 | 2,102,655 | 119 | 28,833 | 42,827 |
| 48 | 256 | 11 | 9 | 27,290/60 | 33,848 | 3,165,648 | 713,600 | 2,359,810 | 69 | 34,471 | 57,698 |
| 49 | 256 | 11 | 10 | 27,173/55 | 33,249 | 3,228,951 | 708,800 | 2,435,212 | 57 | 29,111 | 55,771 |
| 50 | 256 | 12 | 12 | 27,467/45 | 33,333 | 3,235,848 | 677,003 | 2,442,694 | 159 | 38,956 | 77,036 |
| 51 | 256 | 12 | 10 | 28,220/26 | 33,893 | 3,269,639 | 661,959 | 2,505,477 | 117 | 35,479 | 66,607 |
| 52 | 256 | 12 | 9 | 28,040/12 | 33,213 | 3,376,910 | 648,566 | 2,595,320 | 169 | 41,842 | 91,013 |
| 53 | 256 | 12 | 11 | 27,190/1 | 30,880 | 3,491,965 | 558,715 | 2,796,139 | 109 | 52,523 | 84,479 |
| 54 | 256 | 11 | 16 | 27,007/0 | 31,397 | 3,183,675 | 585,753 | 2,500,744 | 131 | 33,032 | 64,015 |
| 55 | 256 | 12 | 13 | 26,190/0 | 29,303 | 3,486,809 | 543,243 | 2,807,089 | 141 | 47,890 | 88,446 |
| 56 | 256 | 13 | 12 | 26,823/0 | 29,908 | 3,603,522 | 568,110 | 2,898,479 | 77 | 50,284 | 86,572 |
| 57 | 256 | 12 | 17 | 25,858/0 | 28,859 | 3,511,779 | 556,570 | 2,808,447 | 117 | 56,313 | 90,332 |
| 58 | 256 | 13 | 13 | 26,107/0 | 28,715 | 3,709,783 | 573,689 | 2,993,274 | 114 | 51,665 | 91,041 |
| 59 | 256 | 13 | 20 | 24,377/0 | 26,244 | 3,667,740 | 559,875 | 2,983,374 | 46 | 54,320 | 70,125 |
| 60 | 256 | 13 | 19 | 23,092/0 | 24,300 | 3,680,791 | 536,922 | 2,989,778 | 31 | 70,756 | 83,304 |
| 61 | 256 | 13 | 31 | 21,512/0 | 22,334 | 3,563,045 | 530,539 | 2,897,496 | 24 | 61,686 | 73,300 |
| 62 | 256 | 10 | 62 | 15,065/0 | 15,075 | 2,699,882 | 594,352 | 1,996,661 | 3 | 69,746 | 39,120 |
| 63 | 31 | 1 | 19 | 425/0 | 425 | 90,470 | 57,349 | 31,737 | 0 | 1,384 | 0 |
| **Union** | **4,639** | **213** | **315** | **463,219/419** | **536,665** | **60,274,702** | **11,250,121** | **46,887,143** | **1,808** | **829,678** | **1,305,952** |

There were zero coefficient-zero rejects and no final equality tests. The displayed disjoint categories exhaust all entered rays. Largest actual \(Z\)/last-power bit lengths were 5,601/37,430. The ordinary-local, auxiliary pair-certificate, and last-prime materialization exponents peaked at 6,195, 332 and 4,401, below the strict 20,000 guard including the extra multiplication by the base where applicable.

## Replay and exact receipts

Place `verify_v2_thirtyfive_fixed_p37_tranche04.js` and the frozen `verify_v2_thirtyfive_fixed_p37_preflight.js` next to:
```sh
bash verify_v2_thirtyfive_fixed_p37_tranche04_replay.sh
```
The driver verifies and reuses existing exact block files in its directory or `P37_BLOCK_DIR`, or regenerates each selected block once under 20 seconds. Terminal work is sequential, 45 seconds per shard/64 MiB old heap/150 MiB peak RSS. The checker accepts just a valid selector from blocks 45–63 and enforces all exact per-support/cat/shard caps. Observed times were 0.450–2.947 s and peak RSS 67,516–92,896 KiB per process. The final source only appends literal observed outcome assertions and passed syntax check, as did the driver.

The compact `v2-thirtyfive-fixed-p37-tranche04-results.json` defines the receipt columns and pins five exact deterministic section files. Each receipt records the shard interval, both digests, exact gate counts, construction exponents, and empty comparison receipts. SHA-256 including final newline:

- Source: `3f6371af21b69554459766a3e7a5b199e2db67f184d16e82b9a9e05e0ee58e87`.
- Sequential guarded driver: `936888ea4d2c6820cf1ba221f33691d302a004d1683c26199c70259cf8b6164d`.
- Compact aggregate manifest: `37b284e397e658b5cccf29787199b86cd975ac2690baa3aed6b6c0f13a9561c8`.
- Blocks 45–48: `7873dc921ec70a96ba44da4a82881bb03253cf28091ca839c365d232882633c0`.
- Blocks 49–52: `7d3873bf06dec202ee58aa653833ade76d7e9e0ac355b2a7576c8661c873f646`.
- Blocks 53–56: `b99f67d321b8353df7d01ad9fe30a8c1c47537829c1393faf02b6da7f2d137dc`.
- Blocks 57–60: `bad227ed7e01d14e9979e95fd80a719eb963768412011f51998a3f627787532c`.
- Blocks 61–63: `05d4f3451279044c0ee86a7cfdce7883a72f7f4dd4f4d8f355609ae4c1e00fe2`.

The [read-only gap-free p37 union](v2-thirtyfive-fixed-p37-union.md) combines this appendix with the preceding three disjoint terminal ranges and separate 8/8 pilot, without rerunning those terminal calculations.

## Independent replay

The root independently ran the frozen final checker for all 213 selectors and matched every interval, hash, counter, exponent maximum and empty comparison receipt with the five pinned sections. Peak measured RSS was 93,196 KiB.
