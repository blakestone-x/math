# Dyadic exponent thirty-five: one ordinary-positive pilot

**Scope.** This exact pilot excludes only the four ordinary positive mixed pairs \((p,q)=(37,797),(37,809),(37,811),(37,821)\) in the [a35 ordered support partition](v2-thirtyfive-scoped.md). It is a separate increment after the [positive-near completion](v2-thirtyfive-positive-thin.md), not a full exclusion at dyadic exponent 35.

These are the four largest ordinary positive mixed second primes at \(p=37\) before the near threshold \(q=823\). For each, exact arithmetic verifies that \(\alpha L_pL_q>A\), that \(\alpha h_p(32)h_q(32)\le A\), and that \(\alpha h_p(64)h_q(64)>A\). Consequently at least one of \(b,c\) is below \(E_0=64\). Both orientations with first fixed exponent 1 through 63 are replayed, giving 126 calls per pair, or 504 altogether. Since the last prime exceeds \(q\ge797\), it cannot divide the fixed prefix's \(2U\): its prime factors can only come from \(2\), \(A=36\), the fixed odd prime, or the fixed exponent factor at most 64.

## Predeclared workload and run

The scope was declared before any candidate equality checks. The [checker](verify_v2_thirtyfive_ordinary_pilot.js) has two modes: `bounds` and `pilot`. The `bounds` mode only accumulates conservative rectangle widths from the finite mixed exponent bounds. In the late case it counts widths without processing pairs; in the bounded inverse case it stops at the rectangular count; on the positive side it counts the widths before modular rejection. It performs no candidate exponent equality tests. It reported 1,771,022 ordinary pairs, 492,018 inverse-rectangle points, zero late patterns and zero exceptional calls in 0.20s.

For the exact run use Node.js 18+ with one worker, e.g. `timeout 75 node --max-old-space-size=96 verify_v2_thirtyfive_ordinary_pilot.js pilot`. The declared arithmetic caps were 10,000,000 ordinary pairs, 30,000,000 affine rectangle entries, 20,000,000 late patterns and the previous per-row prime/exponent guards. The actual peak RSS was 72,476 KiB, under the 150 MiB check. The single exact run took 5.994 seconds. The final source asserts all deterministic preflight and replay counters; elapsed time and RSS are not frozen assumptions.

| \(q\) | Thin calls | Ordinary pairs | Initial inverse rectangle | Affine \(D\) | Ceiling divisions | Exact terminal tests |
|---:|---:|---:|---:|---:|---:|---:|
| 797 | 126 | 422,734 | 110,196 | 106,490 | 28,346 | 13 |
| 809 | 126 | 447,668 | 119,483 | 115,430 | 31,373 | 12 |
| 811 | 126 | 443,408 | 125,700 | 121,572 | 34,386 | 18 |
| 821 | 126 | 457,212 | 136,639 | 132,172 | 35,480 | 16 |
| **Total** | **504** | **1,771,022** | **492,018** | **475,664** | **129,585** | **59** |

The [ordinary mixed](v2-five-three-odd-prime.md), [positive-prefix freeze](v2-eighteen-other.md), [surrogate ceiling](surrogate-ceiling.md), [periodic masks](periodic-exponent-mask.md), and [normalized modulo 32](normalized-two-adic-mask.md) routines are unchanged. They produced 50 ordinary and nine inverse terminal equalities to test; all fail. The inverse masks reject 342,806 affine \(D\) values before division.

## Residual and feasibility

The **241 other ordinary positive pairs** and **31,000 fixed upper prime triples** are untouched. The entire ordinary-positive partition has 11,506 thin calls by its exact \(E_0\) counts, so 11,002 remain after this pilot. The measured pilot suggests a bounded completion is practical; an extrapolation from the pilot is not a coverage argument or a per-shard cap. A next step would separately preflight the other 241 pairs without equality tests, then declare disjoint shards using those measured rectangle bounds.
