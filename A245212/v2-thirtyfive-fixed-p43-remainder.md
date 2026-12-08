# A245212 at \(v_2=35\): all 3,650 fixed \(p=43\) supports

No solution to \(H(n)+\sigma(n)=2n\tau(n)\) occurs in the fixed negative-mixed class with \(n=2^{35}43^bq^cr^d\), distinct odd primes \(43<q<r\), and each exponent positive. This proof combines the [separate shard 52 pilot](v2-thirtyfive-fixed-p43-shard52.md) with exact replays of the other 51 disjoint shards of the [fixed \(p=43\) preflight catalog](v2-thirtyfive-fixed-p43-preflight.md). Their 3,650 supports exhaust this selector under the [nominal support partition](nominal-prime-upper-support.md). Neither \(p=41\) nor \(p=37\) was enumerated here.

The [conditional vertex lemma](v2-thirtyfive-fixed-p67-preflight.md), [analytic axis and tail bounds](v2-thirtyfive-fixed-high-preflight.md), and frozen \(p=43\) preflight justify cutting first at the first exponent below its bound and raising the earlier floors in each later branch. Every chosen support's exact first and second windows were recomputed from these bounds and verified against the immutable plan before entering terminal loops. There are 72 analytic-only supports. All eight whose symbolic floor exceeds 20,000 belong to that group and have no local power formed at the high exponent.

After two exponents are fixed, the last-prime identity is \((vY-1)Z=(v-1)BYT'\), with \(Y=v^{B-1}\), \(B\ge2\), \(Z=(v-1)S'-H'\), and \(T'=36D'(v-1)-vH'\). The preflight excludes both coefficients vanishing. Nonzero like signs and \(v\mid Z\) are necessary, and the only candidate \(B=\lfloor v|Z|/((v-1)|T'|)\rfloor\) must meet its raised last floor, \(B-1<\operatorname{bitlength}|Z|\), and \(Y\mid Z\). The checker compares the original equality and the ray identity only if all filters pass and aborts on a witness or disagreement. No candidate reached equality in any shard.

| Selector | Supports / analytic only | First slots / H-only cuts | Windows | Ray slots | Sign rejects | \(v\nmid Z\) | Below floor | Exponent bit bound | \(Y\nmid Z\) |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 176/0 | 6,398/121 | 10,809 | 228,481 | 102,940 | 124,396 | 30 | 146 | 969 |
| 2 | 57/0 | 4,661/77 | 7,409 | 297,795 | 138,946 | 157,221 | 27 | 243 | 1,358 |
| 3 | 43/0 | 4,460/12 | 6,222 | 295,075 | 108,294 | 184,334 | 22 | 314 | 2,111 |
| 4 | 35/0 | 3,547/0 | 5,676 | 295,201 | 79,613 | 212,233 | 28 | 424 | 2,903 |
| 5 | 30/0 | 2,861/0 | 4,231 | 296,880 | 52,237 | 240,259 | 13 | 636 | 3,735 |
| 6 | 29/0 | 2,593/0 | 3,407 | 292,911 | 24,362 | 263,457 | 7 | 699 | 4,386 |
| 7 | 32/0 | 2,520/0 | 2,755 | 299,728 | 22,825 | 270,963 | 6 | 1,178 | 4,756 |
| 8 | 44/0 | 2,769/0 | 2,512 | 298,514 | 29,052 | 263,220 | 0 | 1,673 | 4,569 |
| 9 | 176/6 | 6,465/55 | 5,229 | 270,187 | 70,837 | 194,982 | 13 | 2,234 | 2,121 |
| 10 | 122/0 | 6,558/93 | 10,773 | 299,679 | 137,131 | 160,835 | 32 | 223 | 1,458 |
| 11 | 45/0 | 4,318/46 | 6,608 | 296,691 | 131,484 | 163,375 | 25 | 283 | 1,524 |
| 12 | 39/0 | 3,962/0 | 5,930 | 293,466 | 85,534 | 204,997 | 17 | 352 | 2,566 |
| 13 | 30/0 | 2,910/0 | 4,397 | 291,266 | 59,756 | 227,460 | 16 | 485 | 3,549 |
| 14 | 29/0 | 2,572/0 | 3,328 | 291,518 | 27,127 | 259,208 | 4 | 689 | 4,490 |
| 15 | 33/0 | 2,531/0 | 2,670 | 299,516 | 25,228 | 268,259 | 2 | 1,362 | 4,665 |
| 16 | 58/0 | 3,348/0 | 2,820 | 297,942 | 47,441 | 244,708 | 0 | 2,206 | 3,587 |
| 17 | 176/6 | 5,830/79 | 7,376 | 155,127 | 74,110 | 80,156 | 26 | 345 | 490 |
| 18 | 64/0 | 4,936/70 | 7,844 | 295,528 | 136,629 | 157,449 | 20 | 202 | 1,228 |
| 19 | 42/0 | 4,337/6 | 6,257 | 294,646 | 96,758 | 195,245 | 24 | 335 | 2,284 |
| 20 | 31/0 | 2,932/0 | 4,371 | 294,974 | 56,362 | 234,253 | 15 | 485 | 3,859 |
| 21 | 31/0 | 2,565/0 | 2,989 | 297,398 | 27,354 | 264,057 | 3 | 1,021 | 4,963 |
| 22 | 124/5 | 4,716/20 | 4,373 | 299,929 | 70,045 | 224,635 | 4 | 2,170 | 3,075 |
| 23 | 111/0 | 6,103/74 | 10,070 | 296,371 | 136,159 | 158,849 | 25 | 165 | 1,173 |
| 24 | 40/0 | 4,082/12 | 5,993 | 296,860 | 95,686 | 198,218 | 23 | 344 | 2,589 |
| 25 | 30/0 | 2,712/0 | 3,735 | 291,102 | 45,016 | 240,891 | 12 | 659 | 4,524 |
| 26 | 143/4 | 5,231/54 | 6,707 | 298,920 | 83,464 | 210,888 | 13 | 1,626 | 2,929 |
| 27 | 69/0 | 5,234/37 | 8,324 | 297,918 | 132,429 | 163,793 | 13 | 225 | 1,458 |
| 28 | 36/0 | 3,566/0 | 5,319 | 299,429 | 76,929 | 218,991 | 17 | 439 | 3,053 |
| 29 | 34/0 | 2,631/0 | 3,030 | 295,756 | 38,108 | 252,104 | 2 | 1,134 | 4,408 |
| 30 | 148/3 | 6,328/84 | 9,562 | 299,962 | 132,101 | 165,725 | 30 | 709 | 1,397 |
| 31 | 37/0 | 3,620/1 | 5,170 | 291,363 | 73,957 | 213,878 | 8 | 420 | 3,100 |
| 32 | 126/2 | 5,300/76 | 7,811 | 299,595 | 102,885 | 192,532 | 19 | 1,056 | 3,103 |
| 33 | 40/0 | 3,859/5 | 5,819 | 297,670 | 95,684 | 198,826 | 20 | 378 | 2,762 |
| 34 | 116/1 | 5,092/75 | 7,629 | 296,731 | 105,336 | 187,516 | 13 | 970 | 2,896 |
| 35 | 37/0 | 3,509/4 | 5,060 | 296,349 | 78,755 | 213,789 | 16 | 553 | 3,236 |
| 36 | 110/3 | 5,358/67 | 8,268 | 293,002 | 115,382 | 175,269 | 16 | 561 | 1,774 |
| 37 | 99/2 | 4,574/61 | 6,902 | 298,193 | 95,171 | 199,256 | 15 | 819 | 2,932 |
| 38 | 41/0 | 3,662/11 | 5,319 | 294,562 | 85,855 | 205,390 | 16 | 544 | 2,757 |
| 39 | 99/2 | 5,139/63 | 8,108 | 293,190 | 116,364 | 174,462 | 26 | 433 | 1,905 |
| 40 | 94/3 | 4,916/53 | 7,508 | 297,697 | 106,504 | 188,247 | 11 | 558 | 2,377 |
| 41 | 89/2 | 4,667/58 | 7,212 | 298,289 | 102,094 | 193,192 | 22 | 586 | 2,395 |
| 42 | 81/1 | 4,478/48 | 6,804 | 295,571 | 102,991 | 189,668 | 16 | 566 | 2,330 |
| 43 | 74/2 | 4,608/51 | 6,983 | 298,955 | 101,592 | 194,372 | 22 | 509 | 2,460 |
| 44 | 68/1 | 4,292/37 | 6,570 | 292,787 | 95,368 | 194,231 | 17 | 505 | 2,666 |
| 45 | 75/3 | 4,227/43 | 6,232 | 299,490 | 99,328 | 196,588 | 15 | 704 | 2,855 |
| 46 | 83/1 | 4,967/74 | 7,787 | 298,804 | 111,935 | 184,109 | 24 | 467 | 2,269 |
| 47 | 76/5 | 4,457/45 | 6,744 | 297,329 | 105,747 | 188,384 | 15 | 676 | 2,507 |
| 48 | 67/4 | 4,504/41 | 7,029 | 293,992 | 110,283 | 181,203 | 24 | 424 | 2,058 |
| 49 | 56/1 | 4,322/26 | 6,558 | 297,303 | 103,599 | 190,839 | 18 | 464 | 2,383 |
| 50 | 54/4 | 3,846/17 | 5,653 | 299,725 | 103,270 | 193,281 | 11 | 585 | 2,578 |
| 51 | 46/4 | 3,567/5 | 5,083 | 298,706 | 95,508 | 199,692 | 17 | 640 | 2,849 |
| 52 (pilot) | 25/7 | 1,198/0 | 1,509 | 132,451 | 46,111 | 84,154 | 3 | 535 | 1,648 |
| **Union** | **3,650/72** | **217,838/1,701** | **312,484** | **15,020,524** | **4,497,676** | **10,344,039** | **833** | **35,959** | **142,017** |

No zero-coefficient or final-equality case occurred. The displayed drop reasons are exclusive and account for all visited rays. Maximum observed \(|Z|\) and last-power bit lengths were 3,149 and 15,438, below the respective global predeclared caps 3,212 and 41,756. The checker hard-caps the actual exponents in power constructions, including the subsequent multiplications by the base, at 20,000. The largest actual exponents in the local, auxiliary pair proof, and last-prime constructions were 6,161, 303, and 2,846 respectively. Each selected shard's exact ray rejection counts and exponent maxima, and the deterministic digest of all its ordered support counts, are asserted.

## Replay

Place the checker next to the immutable `v2-thirtyfive-fixed-p43-plan.json` or all four packed fragments `.part1` through `.part4` with the same stem. Use separate consecutive processes:
```sh
set -e
for j in $(seq 1 51); do
  timeout -k 1 45 node --max-old-space-size=64 verify_v2_thirtyfive_fixed_p43_remainder.js "$j"
done
```
The checker accepts only selectors 1–51. Selector 52 uses its separate immutable pilot and exact command. The 51 observed replays were 0.681–1.529 s each, with peak RSS 66,908–91,560 KiB, satisfying the hard 150 MiB cap and all per-support and per-shard constraints. Canonical source SHA-256 including final newline: `17dcc23484f9c2ba0ed5f7524cffcc9429a1bf973d01544624998d3b59652353`. Only assertions of the already observed deterministic outcomes and maxima were added after the successful run; the frozen file was syntax-checked.

With the previously excluded 6,620 fixed supports for \(p\ge47\), this closes all 10,270 fixed supports with \(p\ge43\). The remaining 20,730 fixed supports at \(p=41\) or 37 and the full \(v_2=35\) case are outside these certificates.

## Independent replay of the frozen source

All 51 remaining selectors were executed independently and summed with the previously replayed pilot. The disjoint intervals partition all 3,650 rows, exactly reproducing the 15,020,524 ray slots, every exclusive gate total, zero equality tests, and the observed exponent maxima. Peak measured RSS in this independent replay was 90,508 KiB.
