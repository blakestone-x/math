# Complete exact p47 negative-mixed remainders at \(v_2=36\)

**Scope.** We exclude the fixed negative-mixed p47 remainder (2,300 prime supports) and the separate negative-near \(q=173\) remainder (1,237 supports), exactly three distinct odd primes. The earlier exact pilots at original zero-based ordinals 405 and 1036 were excluded physically from all replay packets and are not recomputed here. Together with those two pilots this closes all 2,301 fixed and 1,238 negative-near prime supports of the p47 census. Neither positive-near pair, \(q=163,167\), is excluded by this result; the ordinary-positive branch is handled independently.

## Authentication, owner regeneration, and ray tests

The exact support and exponent-cover lemmas are in the [p47 arithmetic preflight](../p47-preflight/README.md). The exact selector manifests in this directory partition the two physically pilot-excluding supports, in the complete original order. Each model authentication checks whole manifest SHA, exact packet length and SHA, immutable support rows, ordinals, branch membership, and exclusion of the relevant pilot before support-dependent calculation. It then reconstructs the raw and nominal strict inequalities, exact axis floors, a fresh support-dependent top/pair cutoff, harmonic alternatives, and the nonoverlapping first/second owner windows. It retains every zero-window support in model accounting. Every model is pinned by the complete ordered owner, per-support owner and accounting digest; the exact worker independently regenerates and checks this model before doing even one second slot. All 184 models passed before any terminal remainder mode was invoked.

For each finite owner slot of the second exponent, fix H, σ, and the target integer \(P,Q,W\) after incorporating the two known factors. For the remaining known prime \(v\), put \(w=v-1\), \(Z=wQ-P,\Theta=wW-vP\), \(B=d+1\), \(Y=v^d\). Any solution satisfies
\[
  (vY-1)Z=w B Y\Theta,\qquad Y\mid Z .
\]
Both coefficients cannot vanish, by the established nonvanishing argument: if \(\Theta=0\), the remaining prime divides a shifted fixed exponent, forcing \(P/Q>v-1\). One zero coefficient or opposite signs is impossible. Otherwise the only possible \(B\) is \(\lfloor vZ/(w\Theta)\rfloor\), since at a solution \(vZ/(w\Theta)-B=B/(v^B-1)\in(0,1)\). Enforce \(B\ge2\), the disjoint owner's last exponent floor, and \(B-1<\ell(|Z|)\) from divisibility. These tests occur before any possibly large symbolic recovered exponent can be materialized. Remaining cases require exact last power divisibility with guarded bit length. Even when a signed residual is reached, the worker must log both original and scaled residuals, and the collector independently recomputes both from explicit local divisor sums before proceeding. No case in this exact run reached this final branch.

The q173 packets 79–81 are analytically empty (194 original supports): their models reconstruct zero windows/slots; exact mode rejects empty packets and the runner emits only an analytic model receipt for them. Thus 181 nonempty packet runs account for all exact slots and three analytic-only rows close the unsplit empty-tail supports. No missing or synthetic pilot row appears.

| Exact remainder scope | Selectors | Windows | Slots | Outside owner | Valuation bit | Nondivisibility |
|:---|---:|---:|---:|---:|---:|---:|
| Fixed p47 (excludes original ordinal 405) | 103 | 170,440 | 5,255,680 | 34,465 | 767,659 | 4,453,556 |
| Negative173 (excludes original ordinal 1036) | 81 | 82,410 | 3,976,100 | 12,807 | 796,440 | 3,166,853 |
| **Total** | **184** | **252,850** | **9,231,780** | **47,272** | **1,564,099** | **7,620,409** |

All other gate counts, dual comparisons, independent signed-survivor checks and exact witnesses were zero. Each slot is accounted for exactly once. The fixed four-slot pilot and negative173 three-slot pilot extend these respective totals to 5,255,684 and 3,976,103 slots for the entire negative-mixed p47 cover.

## Reproduce, resume and verify

Regenerate the authenticated original row catalogs with the unchanged candidate-free preflight before replaying the exact worker. Its regenerated output is independently pinned by SHA-256 in this packet.

```sh
node negative-catalog.js fixed ../p47-preflight/fixed-preflight.js > fixed.catalog
node negative-catalog.js negative173 ../p47-preflight/fixed-preflight.js > negative173.catalog
```

Use those catalogs, the original selector manifests and the pinned sources. The runner supports the write-once raw and canonical receipt directory, stores failed stderr separately, reuses existing validated raw evidence on resume, and independently recomputes any logged residual before continuing. It refuses to run exact unless the entire saved two-branch model-pin set exists and verifies the specific freshly reconstructed model. If demanded, "--verbose" emits the exact owned raw capture alongside each compact per-selector record (JSON escaped), without needing writable local files.

    python3 runner-pinned.py --worker worker.js --branch fixed --catalog fixed.catalog --manifest fixed-selectors.ndjson --mode model --lo 1 --hi 103 --out ./p47-model
    python3 runner-pinned.py --worker worker.js --branch negative173 --catalog negative173.catalog --manifest negative173-selectors.ndjson --mode model --lo 1 --hi 81 --out ./p47-model
    python3 runner-pinned.py --worker worker.js --branch fixed --catalog fixed.catalog --manifest fixed-selectors.ndjson --mode exact --lo 1 --hi 103 --exact-scope p47-fixed:1-103 --out ./p47-exact
    python3 runner-pinned.py --worker worker.js --branch negative173 --catalog negative173.catalog --manifest negative173-selectors.ndjson --mode exact --lo 1 --hi 81 --exact-scope p47-negative173:1-81 --out ./p47-exact

The two exact runs can be partitioned into disjoint ranges with the same matching “exact scope” token. Each process uses external 45s, 64 MiB Node old heap and internal <44s/150 MiB RSS/<20,000 actual exponent. The archived audit used at most three sequentially advancing disjoint partitions: fixed 1–52, fixed 53–103, and negative173 1–81. Max actual exact child values were 2.256s/68,984 KiB/3,731 exponent fixed and 3.630s/68,860 KiB/4,874 exponent negative173; the analytic model may reach exponent 14,075, still strictly guarded. All historical metadata and guard branches are hashed deterministically; wall/RSS telemetry is separately recorded.

| Hash | SHA-256 |
|:---|:---|
| Combined fixed/negative worker | 387f8fdee8e7c89bc158e0d26ca2a1e48a091f0fd800c675863acc288672a09c |
| Final all-model pinned runner | 8dce1968916c45d47e9106f56d02227deb6f8700201aff50d674b6dce0eb9f89 |
| Fixed ordered model union | 01f90bc59903cc3ff0a3f8a7d69d36eb6145a9cf1f593687ff6887bd15e2e769 |
| Negative173 ordered model union | c83d2fc72e5b47c3223bde7a44e301df9ab7a4cd3eb6df3f9e026736a3ae9f0b |
| Fixed exact selector record union | 29b7a4b93ff3baf3a352a4742f0b3a40b270bfc9cfd0064a13659a58a872042c |
| Negative173 exact selector record union | d43ed65610245dffc271f62e86eda8770a35be3d8b25721fe4fe841e1d4348ec |
| Both exact unions concatenated fixed then negative173 | 540c9aaed56588b4a27ca51835390d78a8ad18343ad4159b9991f07b6e380fa2 |

The complete compact summary pins six archived branch union fragments and records the tranche-level hashes from the bounded replay. The full raw responses can be reproduced by the runner; they are not required to be checked into the repository. A branch's union concatenates its fragments in ascending selector order with no separator, preserving original final LFs. Every selector record retains both historical packet and reconstructed model SHA; each exact record also pins its complete raw canonical receipt, ordered rays, nonempty-support rays, and exact signed residual digest. The three analytic-only rows are explicitly identified with support count and owner digest, not terminal commitments.


An independent complete replay regenerated all 184 compact records, including the three analytic-empty records, byte-for-byte. It reproduced the combined SHA-256 above. The separate [ordinary-positive proof](../p47-ordinary-complete/README.md) closes its 22 pairs. Only the positive-near pairs at $q=163,167$ still need full terminal treatment in this least-prime-47 case.
