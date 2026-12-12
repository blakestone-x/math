# Dyadic exponent thirty-five: the ordinary-positive remainder

**Theorem and scope.** In the exact a35 ordered support partition there are no solutions of [A245212](https://oeis.org/A245212) with exactly three distinct odd primes on any of the **241 ordinary positive mixed pairs remaining after the four-pair pilot**. With that [pilot](v2-thirtyfive-ordinary-pilot.md), all 245 ordinary positive mixed pairs at \(v_2(n)=35\) are excluded. The separately listed 31,000 fixed upper prime triples are untouched. This is not a full a35 exclusion.

## Exact frozen scope and replay

The [bounds-only preflight](v2-thirtyfive-ordinary-remainder-preflight.md) froze the [machine-readable JSON plan](v2-thirtyfive-ordinary-remainder-plan.json) before any exponent equality checks. Its canonical JSON SHA-256 is `54ddd9f0e3943bc0c7301cb6586bd61075fa22f8517190c0b3379f6b00e37a43`. Each selector's pair list is explicit and disjoint. Every selected pair has \(\alpha L_pL_q>A\), and the first doubled \(E_0\le64\) satisfies \(\alpha h_p(E_0)h_q(E_0)>A\), so at least one of \(b,c\) is below \(E_0\). Both orientations \(1\le e<E_0\) are replayed. The total 11,002 refers to explicitly covered thin-prefix calls, including overlap between orientations.

Use [the exact checker](verify_v2_thirtyfive_ordinary_remainder.js) under Node.js 18+ with each selector 1 through 21, at most one process at a time. By default it reads the adjacent plan file; the exact canonical JSON may instead be provided in the environment variable `A35_ORDINARY_PLAN`. A replay command is `timeout 75 node --max-old-space-size=96 verify_v2_thirtyfive_ordinary_remainder.js 11`, with the selector changed on each run. The checker verifies the plan fingerprint, exact support and doubling tests, every per-pair ordinary and inverse rectangle count, admissible-column counts and zero late/exceptional calls. Any mismatch or workload cap stops the run. In particular an exceptional fixed-support call is an error, not authority to run another scope. A deterministic per-selector result digest asserts the complete recorded arithmetic counters independently of runtime.

Selector 11, the predicted heaviest, was run first and took 7.856s at 72,708 KiB peak RSS; its counts matched the plan. Since this was below the predeclared 30-second calibration threshold, the other twenty were run in one serial shell. All completed within the original 75-second wall, 96 MiB old-heap, and 150 MiB measured RSS caps. The longest observed time remained 7.856s and the maximum measured RSS remained 72,708 KiB. The sum of measured per-process times was 52.457s (not a wall-clock claim for another executor).

The [ordinary mixed routines](v2-five-three-odd-prime.md), [positive remainder cut](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic masks](periodic-exponent-mask.md), and [normalized modulo 32 mask](normalized-two-adic-mask.md) are unchanged. All groups matched the predicted ordinary and inverse rectangle counts; there were no late patterns or exceptional fixed-support tests.

| Selector | Pairs | Thin calls | Ordinary mixed | Inverse rectangle | Affine \(D\) | Ceiling divisions | Failed ordinary terminal | Failed inverse terminal |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12 | 48 | 1,950 | 2,101 | 2,101 | 257 | 0 | 0 |
| 2 | 12 | 120 | 7,485 | 9,914 | 8,607 | 1,777 | 0 | 5 |
| 3 | 12 | 168 | 17,803 | 18,429 | 13,829 | 3,378 | 1 | 2 |
| 4 | 12 | 328 | 56,756 | 29,915 | 24,152 | 6,934 | 1 | 5 |
| 5 | 12 | 360 | 97,018 | 52,730 | 43,995 | 11,542 | 3 | 5 |
| 6 | 12 | 584 | 256,799 | 85,788 | 74,752 | 19,932 | 11 | 3 |
| 7 | 12 | 744 | 469,699 | 131,766 | 116,708 | 30,272 | 21 | 7 |
| 8 | 12 | 744 | 686,520 | 234,779 | 216,168 | 52,828 | 28 | 11 |
| 9 | 9 | 1,006 | 1,555,222 | 268,726 | 250,545 | 65,750 | 108 | 10 |
| 10 | 8 | 1,008 | 1,948,907 | 346,591 | 324,536 | 84,795 | 93 | 10 |
| 11 | 8 | 1,008 | 2,523,786 | 519,908 | 493,428 | 128,473 | 97 | 14 |
| 12 | 12 | 660 | 1,879,278 | 450,703 | 431,293 | 113,409 | 70 | 9 |
| 13 | 12 | 136 | 17,551 | 10,506 | 9,878 | 2,242 | 1 | 1 |
| 14 | 12 | 392 | 132,493 | 63,694 | 58,176 | 15,226 | 9 | 16 |
| 15 | 12 | 880 | 1,573,669 | 441,378 | 427,538 | 120,144 | 52 | 62 |
| 16 | 12 | 112 | 15,101 | 10,154 | 9,746 | 2,659 | 0 | 4 |
| 17 | 12 | 456 | 237,112 | 102,724 | 96,701 | 24,290 | 11 | 17 |
| 18 | 12 | 560 | 1,500,982 | 489,625 | 482,375 | 131,707 | 57 | 36 |
| 19 | 12 | 568 | 966,727 | 295,419 | 290,272 | 73,218 | 32 | 34 |
| 20 | 12 | 456 | 717,901 | 204,418 | 202,097 | 50,826 | 23 | 31 |
| 21 | 12 | 664 | 1,367,056 | 414,387 | 413,792 | 101,476 | 47 | 72 |
| **Total** | **241** | **11,002** | **16,029,815** | **4,183,655** | **3,990,689** | **1,041,135** | **665** | **354** |

The masks skip 2,860,803 affine exponent values before division. All 1,019 terminal equality tests fail. Together with the pilot's 59, this completes the ordinary-positive scope without touching the fixed corner. The prior [prescribed](v2-thirtyfive-scoped.md), [negative-near](v2-thirtyfive-negative-near.md), and [positive-near](v2-thirtyfive-positive-thin.md) proofs plus this ordinary-positive result leave precisely the 31,000 fixed upper triples open in the a35 partition.
