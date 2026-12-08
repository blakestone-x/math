# Dyadic exponent thirty-five: no-equality plan for the ordinary remainder

**Scope.** This preflight constructs an exact disjoint replay plan for the **241 remaining ordinary positive mixed pairs** at \(v_2(n)=35\) and exactly three odd primes. It performs no exponent equality tests and proves no additional exclusions. The four [completed pilot pairs](v2-thirtyfive-ordinary-pilot.md) are removed explicitly. The 31,000 fully fixed upper triples are not enumerated or tested.

## Coverage and purely arithmetic predictions

Using the [symbolic support partition](v2-thirtyfive-scoped.md) and [nominal prime-support rule](nominal-prime-upper-support.md), retain just \(37\le p\le103,\ q>p,\ (p-36)q\le36(p-1)\). The code directly checks the exact normalized mixed sign \(\alpha L_pL_q>36\) on this domain. For a pair to be ordinary it must have a first doubled \(E_0\le64\) with \(\alpha h_p(E_0)h_q(E_0)>36\); this inequality is evaluated by integer cross multiplication. The complete ordinary \(E_0=2,4,8,16,32,64\) counts are respectively \(11,34,48,53,54,45\). Removing the four \(E_0=64\) pilot cases gives 241 pairs and 11,002 prospective calls, counting both first-factor orientations \(1\le e<E_0\).

For each fixed prefix, [the ordinary mixed bounds](v2-five-three-odd-prime.md), [positive-tail reduction](v2-eighteen-other.md), [uniform last-two cutoff](uniform-last-two.md), and the [parity product floor](v2-twentyfour-parity.md) determine candidate exponent widths. This preflight only sums those widths: ordinary rectangles before any optional mask, bounded inverse rectangles before the affine endpoint constraints, and the late-pattern count from its exact lower and upper factors. It never reconstructs a last base \(r\), runs a congruence search, or checks an exponent equality. A potential exceptional last prime is counted separately using only the fixed prefix divisor; there are zero such calls. There are also zero late patterns and zero wide positive-mask rows.

## Disjoint plan and caps

Set the planning limits before measuring: at most 12 pairs and 1,008 thin calls per selector, ordinary width 6,000,000, affine rectangle width 10,000,000, late width 5,000,000, and 2,000,000 admissible inverse columns. In lexicographic order, close a selector before the next pair would exceed any limit. This gives the 21 selectors in the table. The [machine-readable plan](v2-thirtyfive-ordinary-remainder-plan.json) contains the actual disjoint lists of \((p,q,E_0)\) for every selector, not only the range endpoints. Total inverse columns: 136,408; largest selector: 14,585 columns.

| Selector | First to last \((p,q)\) | Pairs | Thin calls | Ordinary rectangle | Inverse rectangle | Late |
|---:|---|---:|---:|---:|---:|---:|
| 1 | 37,41 to 37,89 | 12 | 48 | 1,950 | 2,101 | 0 |
| 2 | 37,97 to 37,151 | 12 | 120 | 7,485 | 9,914 | 0 |
| 3 | 37,157 to 37,223 | 12 | 168 | 17,803 | 18,429 | 0 |
| 4 | 37,227 to 37,281 | 12 | 328 | 56,756 | 29,915 | 0 |
| 5 | 37,283 to 37,359 | 12 | 360 | 97,018 | 52,730 | 0 |
| 6 | 37,367 to 37,433 | 12 | 584 | 256,799 | 85,788 | 0 |
| 7 | 37,439 to 37,503 | 12 | 744 | 469,699 | 131,766 | 0 |
| 8 | 37,509 to 37,593 | 12 | 744 | 686,520 | 234,779 | 0 |
| 9 | 37,599 to 37,643 | 9 | 1,006 | 1,555,222 | 268,726 | 0 |
| 10 | 37,647 to 37,691 | 8 | 1,008 | 1,948,907 | 346,591 | 0 |
| 11 | 37,701 to 37,751 | 8 | 1,008 | 2,523,786 | 519,908 | 0 |
| 12 | 37,757 to 41,71 | 12 | 660 | 1,879,278 | 450,703 | 0 |
| 13 | 41,73 to 41,131 | 12 | 136 | 17,551 | 10,506 | 0 |
| 14 | 41,137 to 41,193 | 12 | 392 | 132,493 | 63,694 | 0 |
| 15 | 41,197 to 43,53 | 12 | 880 | 1,573,669 | 441,378 | 0 |
| 16 | 43,59 to 43,107 | 12 | 112 | 15,101 | 10,154 | 0 |
| 17 | 43,109 to 43,173 | 12 | 456 | 237,112 | 102,724 | 0 |
| 18 | 43,179 to 47,79 | 12 | 560 | 1,500,982 | 489,625 | 0 |
| 19 | 47,83 to 47,139 | 12 | 568 | 966,727 | 295,419 | 0 |
| 20 | 53,59 to 59,61 | 12 | 456 | 717,901 | 204,418 | 0 |
| 21 | 59,67 to 67,73 | 12 | 664 | 1,367,056 | 414,387 | 0 |
| **Total** | All 241, pilot excluded | **241** | **11,002** | **16,029,815** | **4,183,655** | **0** |

Selector 11 has the maxima 2,523,786 ordinary and 519,908 affine rectangle entries. This is comfortably inside the earlier **hard** exact-mode limits of 10,000,000 ordinary, 30,000,000 affine and 20,000,000 late, with the same per-row guards: maximum raw positive \(F=57,598\), post-tail \(F=147\), last-base cap \(R=1,544,917\), and \(f_{\max},d_{\max}\le182,98\). These are arithmetic ceilings, not a claim about runtime on another executor.

Reproduce with [the bounds-only script](verify_v2_thirtyfive_ordinary_remainder_preflight.js) and no selector argument, using one Node process: `timeout 75 node --max-old-space-size=96 verify_v2_thirtyfive_ordinary_remainder_preflight.js`. It asserts the plan fingerprint below and the 150 MiB process RSS ceiling. The plan is frozen before any equality mode; its canonical JSON SHA-256 is `54ddd9f0e3943bc0c7301cb6586bd61075fa22f8517190c0b3379f6b00e37a43`.

The pilot ran 1,771,022 ordinary and 492,018 initial inverse rectangle entries in 5.994 seconds with peak RSS 72,476 KiB. So a one-worker, 75-second cap per selector with the same arithmetic and memory limits is a defensible next test, starting with selector 11. That next exact run is not performed in this packet.
