# Dyadic exponent thirty-five: all negative-near upper supports

**Scope.** This packet excludes all 66 negative-mixed upper pairs with strict nominal last cap \(R_0\ge5000\) in the [a35 ordered partition](v2-thirtyfive-scoped.md). It includes but does not double-count the already verified pair \((37,1297)\). It does not claim a full exclusion at \(v_2(n)=35\).

The [strict nominal prime cap](nominal-prime-upper-support.md) gives \(R_0=\lfloor(N-1)/D\rfloor\); a direct bounded predecessor check gives \(R\le R_0\) for each listed pair. Here the largest certified prime cap is 1,679,609; the verifier checks at most 64 odd predecessors from each \(R_0\) and the primality of the retained endpoint. There is no scan up to \(R\). At each pair use the [weighted and small-axis negative-tail bounds](negative-axis-gap.md), then the [ordinary retained-tail freeze](v2-twenty-negative.md) and [finite last-two-prime replay](uniform-last-two.md). The new exact small-axis step makes 24,546 sign comparisons and 4,500 adjacent gap comparisons over the full set. All thick quadrants are excluded by the arithmetic bounds; 8,605 prefix calls remain.

Run [the complete negative-near checker](verify_v2_thirtyfive_negative_near.js) with selectors 1–22. It uses the same affine inverse and two-adic masks as the critical-pair replay. The expected array asserts each pair's prime cap, thin bounds, arithmetic search counts, and all inverse counters independently.

| Selector | \((p,q)\) pairs | Thin prefix calls | Affine \(D\) | Executed ceilings | Exact terminal tests |
|---:|---|---:|---:|---:|---:|
| 1 | 37,1297; 37,1301; 37,1303 | 446 | 5,141,894 | 1,293,446 | 102 |
| 2 | 37,1307; 37,1319; 37,1321 | 417 | 3,685,845 | 925,667 | 73 |
| 3 | 37,1327; 37,1361; 37,1367 | 402 | 2,978,539 | 728,938 | 41 |
| 4 | 37,1373; 37,1381; 37,1399 | 397 | 2,694,366 | 684,463 | 51 |
| 5 | 37,1409; 37,1423; 37,1427 | 394 | 2,468,482 | 623,172 | 55 |
| 6 | 37,1429; 37,1433; 37,1439 | 391 | 2,362,649 | 597,603 | 66 |
| 7 | 37,1447; 37,1451; 37,1453 | 392 | 2,319,370 | 571,720 | 28 |
| 8 | 37,1459; 37,1471; 37,1481 | 389 | 2,204,342 | 567,531 | 60 |
| 9 | 37,1483; 37,1487; 37,1489 | 385 | 2,097,908 | 515,202 | 46 |
| 10 | 37,1493; 37,1499; 37,1511 | 383 | 2,007,879 | 506,836 | 45 |
| 11 | 37,1523; 37,1531; 37,1543 | 387 | 1,974,495 | 477,322 | 40 |
| 12 | 37,1549; 37,1553; 37,1559 | 383 | 1,827,705 | 452,942 | 40 |
| 13 | 37,1567; 37,1571; 37,1579 | 387 | 1,858,469 | 460,233 | 34 |
| 14 | 37,1583; 37,1597; 37,1601 | 382 | 1,697,160 | 414,851 | 43 |
| 15 | 37,1607; 37,1609; 37,1613 | 380 | 1,604,611 | 389,717 | 25 |
| 16 | 37,1619; 37,1621; 37,1627 | 380 | 1,563,036 | 382,726 | 30 |
| 17 | 37,1637; 37,1657; 37,1663 | 384 | 1,517,607 | 363,381 | 31 |
| 18 | 37,1667; 37,1669; 37,1693 | 377 | 1,315,683 | 325,825 | 31 |
| 19 | 37,1697; 37,1699; 37,1709 | 376 | 1,220,960 | 296,100 | 36 |
| 20 | 37,1721; 37,1723; 37,1733 | 371 | 1,066,094 | 267,311 | 24 |
| 21 | 37,1741; 37,1747; 41,293 | 387 | 2,128,016 | 524,333 | 98 |
| 22 | 43,223; 47,151; 71,73 | 415 | 4,576,039 | 1,010,666 | 258 |
| **Total** | 66 negative near pairs | **8,605** | **50,311,149** | **12,379,985** | **1,257** |

The modulus filters skip 33,775,211 of the affine exponent values before division. All 1,257 terminal tests fail; 23 are those of the already scoped \((37,1297)\) replay.

## Still open in this packet

The 31,000 fixed upper triples and 245 ordinary positive mixed pairs remain untested here. The [positive-cut verifier](verify_v2_thirtyfive_positive_cuts.js), taking no arguments, independently proves all **81 thick positive near quadrants** impossible using the [monotone mixed endpoint](v2-twentyone-three-odd-prime.md) and [signed doubly frozen-tail proof](v2-eighteen-near.md). It replaces the rational-gcd comparison at the doubling endpoint by direct multiplication:
\[
 G\,H(p^{E_0})H(q^{E_0})>At\,U(p^{E_0})U(q^{E_0}).
\]
The verifier asserts the exact first power-of-two crossing at each pair, up to 16,384, and all retained tail comparisons. It leaves 8,627 thin-prefix calls; only the 131 calls at \((37,1291)\) were verified by the earlier critical-pair checker. This is a finite reduction, not an exclusion of the other positive thin prefixes.
