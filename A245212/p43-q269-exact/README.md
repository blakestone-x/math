# Exact closure of the q269 negative-near branch at \(v_2=36\)

**Theorem.** There is no solution of \(H(n)+\sigma(n)=2n\tau(n)\) with \(v_2(n)=36\) and exactly three distinct odd prime divisors \((43,269,r)\), \(r>269\) prime. This theorem is only for that ordered prime pair and dyadic exponent, not the other p43 branches or a broader number of prime factors.

The independently checked [candidate-free p43 model](../p43-preflight/README.md) gives the necessary ordered-support condition \(60r<416472\), with \(r\le 6941\), 833 prime supports and last actual prime 6917. The [frozen q269 remainder model and signed forecasts](../p43-q269-remainder/README.md) are prerequisites for the cover. The newly completed exact stage tests only the 67 previously open nonempty packets of original blocks 1 through 10, after physically omitting both already closed isolated ordinals 479 and 766. The prior analytic-only block11/1 was never passed to the terminal worker. All 67 packet receipts were independently checked from preserved literal stdout; no primary exact invocation was repeated.

## Exact arithmetic and independent comparison

For each two-exponent owner slot use the signed coefficient identity from the staging proof. At the last known odd prime \(v\), let \(w=v-1,\ d\ge1,\ B=d+1,\ Y=v^d\); for the fixed retained products \(P,Q,W\), put \(Z=wQ-P,\ \Theta=wW-vP\). Then
\[
 w^2(PH_v(d)+Q\sigma(v^d)-WU_v(d))=(vY-1)Z-wBY\Theta.
\]
The prefix products include the dyadic factor and the factor of two in \(W\). Both-zero coefficients are ruled out by the earlier fixed-ray nonvanishing argument. A possible equality with same-sign nonzero coefficients forces \(B=\lfloor vZ/(w\Theta)\rfloor\) and \(v^d\mid Z\). Enforce the exact last owner floor and both necessary bit inequalities, including \((\ell(v)-1)d<\ell(|Z|)\), before any last power. Each surviving term is tested first modulo \(v\), then modulo the exact \(v^d\) with the authenticated bit caps. A survivor of divisibility would be checked against both exact signed residuals. No final residual comparison was reached in this exact union.

The independent audit explicitly accumulates \(H_v(e)=\sum_{j=0}^e(j+1)v^j\) and \(\sigma(v^e)=\sum_{j=0}^e v^j\), rather than using the primary closed forms. It reconstructs every signed ray from the exact owner table, takes the quotient by an exact independent positive-denominator divmod, and checks prime-power divisibility by repeated prime division cross-checked against the full power modulus. It verifies all per-support signed ray hashes and per-owner gate streams, not only aggregate gate numbers. The independent source would also check both exact signed forms on a residual survivor.

| Block | Original ordinals | New exact packets | Supports | Windows | Exact slots | Compact summary SHA-256 |
|--:|:--|--:|--:|--:|--:|:--|
| 1 | [0,80) | 1 | 80 | 2,808 | 19,518 | `5f42ca68b1205a5440dbffa035406aec25d423fa53d40623abbbc9b25d9c3402` |
| 2 | [80,160) | 2 | 80 | 5,348 | 61,328 | `eac4597300ef715fed1d313b5af6f81329e5e50849a2eec811b1d574c53dc6ce` |
| 3 | [160,240) | 3 | 80 | 8,146 | 138,905 | `3f5211ba3a027f9b3df282726ab33389556bd7f22951240b76693f0c01e41e18` |
| 4 | [240,320) | 6 | 80 | 11,883 | 279,875 | `86db5d3be647aff5c95d00aa36464244c98e47aab268883f87014fadf1bca08e` |
| 5 | [320,400) | 8 | 80 | 11,823 | 406,681 | `0db2ac23312db09597dd562773447d8e5ea531897c7e87668dee603c1d834aae` |
| 6 | [400,479) | 12 | 79 | 11,300 | 615,689 | `72ad1d9cf630e726b3ea3ba6336f3615ca278c6055512968be68d8025cf573fa` |
| 7 | [480,560) | 16 | 80 | 7,506 | 745,742 | `63d646db993900f76c928c2b9f38b055bc1f71be4ec825befb9480aaf7d90f55` |
| 8 | [560,640) | 11 | 80 | 4,207 | 544,603 | `f90a2a71348ecf1d19bfad628fdb7bde74f7af22ce18e6914d70b47cecd994c9` |
| 9 | [640,720) | 7 | 80 | 3,191 | 340,042 | `2f927d44f15352ab96fbf3b260edb509299c5988cf48eb95bf8fe6d57bc5bdc4` |
| 10 | [720,800) except 766 | 1 | 79 | 767 | 44,061 | `3fa0b25d344d463631ec23a9b780c35e1f6dc2c9b5f0a5c6f5c85312471a098f` |
| **New union** | **[0,800) except 479 and 766** | **67** | **798** | **66,979** | **3,196,444** | `b3292fca8b5480ba55966907d9bef1d9ad96d8d5ac2d623decdfa3488cc65291` |

| New exact gate | Slots |
|:--|--:|
| Outside its last-axis owner floor | 13,130 |
| At or above the coefficient bit length | 614,680 |
| Sharper necessary prime-size inequality failed | 1,640,369 |
| Last prime did not divide the coefficient | 922,192 |
| Full forced prime power did not divide | 6,073 |
| All remaining gates, signed residual rows, and equality witnesses | 0 |
| **Total** | **3,196,444** |

## Full ordered q269 branch reconciliation

The new active union's 798 original ordinals are distinct. The isolated and analytic scopes below fill the exact gaps, not synthetic replacement rows:

| Scope | Original ordinals | Supports | Windows | Excluded slots |
|:--|:--|--:|--:|--:|
| This new exact active union | \([0,800)\setminus\{479,766\}\) | 798 | 66,979 | 3,196,444 |
| [Prior exact pilot](../p43-q269-pilot/README.md) \((43,269,3877)\), block6/13 | 479 | 1 | 122 | 9,004 |
| Prior exact isolated \((43,269,6329)\) | 766 | 1 | 1 | 1 |
| Prior analytic-only block11/1, no retained windows | \([800,833)\) | 33 | 0 | 0 |
| **Entire original q269 support census** | **[0,833)** | **833** | **67,102** | **3,205,449** |

The separately verified ordinal 479 exact receipt was `c056f49737d12286811f00415a2dd420dcc415d06fad38b719d7dbbaf5789178`; ordinal 766's was `4fc457c9ea1b6e59862c0667c5d4d555a7114764e30fdf2d979d3b21b9f8b5ea`. The analytic final packet is identified in the earlier candidate-free q269 report; its synchronous owner export SHA is `d74eacd398b5d1813f75e72c1f0b48ba1d5f5004205e4af57dfc720f51dc28b4` and has zero owners. Only after these scopes are combined does the conclusion cover all supports of this fixed prime pair.

## Preserved byte evidence and replay

Each `capture-B-K.ndjson` wrapper stores original exact stdout and stderr in separate gzip/base64 fields, both literal SHA-256 values and byte counts, exit code, and telemetry. It was durably saved **before** the audit. The corresponding `audit-B-K.ndjson` wrapper captures the complete independent stdout and stderr, also pinned separately and checked against the primary terminal receipt. `exact-transport-index.ndjson` lists all literal output hashes and actual-run telemetry. The stable compact summaries retain all ownership, scope, gate, raw stdout and exact receipt and independent audit digests, but intentionally omit stderr hashes because runtime telemetry can change across independent reruns. They are monotonically ordered by original block then packet and have no substituted rows.

The frozen exact source was SHA `dd3f7b9b4faa6874130134c0e08737fe53b3d4a041b4d5fc1aa5d7024a897594`, and the independent audit source SHA `0d2a11a85d13229ea0ac6787847bcf95371dc09e4b3789363efeab2eec616259`. The capture/audit driver was SHA `71fd29b4419ccdfe7473455a05af44bbcb05fb1b42b66b1fcf5aa36611d96375`. To independently repeat an audit **without** another primary invocation, pass the one exact owner-ledger JSON row for the named packet:
```bash
python3 capture-audit-run.py audit "$INPUT_DIR" audit.py "$B" "$K" "$OWNER_LEDGER_JSON_ROW" < "capture-$B-$K.ndjson"
```
This reauthenticates the original and model inputs, regenerates unchanged synchronous owner bytes, confirms the raw capture digests, and invokes only the independent replay on the preserved exact stdout.

Runtime used at most two simultaneous packet contexts per explicit wave, then waited for complete durable captures and independent audits before advancing. Initial inline audit transport for the first wave was too large and was detected before the affected audit launch. The respective primary exact results were already captured, so only the audit transport was corrected (streamed stdin for the larger first wrapper, then authenticated source files for remaining waves); neither exact was repeated. No solver or audit arithmetic guard, malformed solver result, dual-equation discrepancy or equality appeared. Peak child RSS was 72,040 KiB, maximum terminal time 2,020 ms and largest materialized exponent 1,112, all within the original per-packet guarded bounds.

| Frozen result artifact | SHA-256 |
|:--|:--|
| `exact-summary-1-6.ndjson` (30,547 bytes) | `50af37a8aef2961af5b425fd1ac817df678fed0e5b3553e5a1adeaf6647b59c1` |
| `exact-summary-7-10.ndjson` (33,297 bytes) | `0c319b7cb6f39794687602615bb2a46aeb83bca8be8011f2a9725f86734824a0` |
| Ordered concatenation (63,844 bytes) | `b3292fca8b5480ba55966907d9bef1d9ad96d8d5ac2d623decdfa3488cc65291` |
| `exact-transport-index.ndjson`, actual run | `73232d211f1ea1f3c2379c4dcb89759e38a669b416cadfb123c4dbc97a602263` |
| Preflight owner pin union (earlier 67-packet staging) | `a04953930f7cb720688d6a1c4ba34bafa7bb0cb89bbbae3e692fefc2624c81ba` |
| Independent candidate-free preflight union | `ded46aa690c154be081096eec0e15289f2d23bd8b3f0de1c8ee51b04347bb541` |

Individual compact block files are `exact-summary-blockB.ndjson`, and `exact-aggregate.ndjson` records the complete block and fragment pin set. No non-q269 or other v2 scope was included.

## Coverage replay

All three separately preserved raw samples (1/1, 4/6, and 10/1) were independently resumed; regenerated audit outputs were byte-identical to their original audit wrappers. The independent coverage check separately trial-divides the whole nominal prime range, verifies every ordered original row and owner/potential digest, and reconciles the two exact isolated receipts and the analytically empty final packet. The resulting `coverage.ndjson` has SHA-256 `f18d1d106bc403db572a4dcfb42f9d6a353456da0aa0f7f453b9ae611ce92f2b`. The three raw wrappers here are samples; all 67 packet summaries and literal output digest pairs are in the main compact files. Exact commands regenerate the other raw receipts if needed.

Following the [candidate-free staging instructions](../p43-q269-remainder/README.md), put the eleven original blocks and eleven model block manifests plus `manifests.ndjson` and `model-export.js` into `INPUT_DIR`. For coverage reconciliation from this folder:

```sh
python3 audit-coverage.py "$INPUT_DIR" . ../p43-q269-pilot/exact.ndjson old-ordinal766-exact.ndjson audit-1-1.ndjson audit-4-6.ndjson audit-10-1.ndjson | cmp - coverage.ndjson
```

The locked capture/audit driver, worker and audit each accept only the 67 remaining packets of this scope. The representative audit command above regenerates owners using the exact row in `owner-pins.ndjson` for its block and packet. To regenerate the corresponding raw exact capture instead, substitute `capture` for `audit`, pass `worker.js` instead of `audit.py`, and omit the stdin redirection.
