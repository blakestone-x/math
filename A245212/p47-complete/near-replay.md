# Positive-near replay inputs

From this directory, regenerate the pinned catalogue and expand the ASCII-compressed q167 manifest:

```sh
node positive-near-catalog.js ../p47-preflight/positive-preflight.js > positive-near.catalog
base64 -d positive-near-q167-selectors.ndjson.gz.b64 | gzip -dc > positive-near-q167-selectors.ndjson
```

# P47 positive-near complements: authenticated models and replay protocol

Exact scope is limited to q163 selectors 2–22 and q167 selectors 2–209 of the already proved candidate-free allocation, with known smallest odd prime 47, exact \(v_2=36\), and exactly three distinct odd prime divisors. Both selector-1 pilots are physically outside this runner: the worker rejects their IDs, their original ordinal ranges, and their frozen prefixes before local coefficient arithmetic. Each allowed packet has the preflight's unique q-local ordinal owner, at most 55,000 prospective slots and maximum last-power guard 6,734 bits globally. This does not run another branch of the support partition.

The runner authenticates the full combined catalog SHA, one complete q manifest SHA and exact source bytes before reading an owned packet. It independently asserts whole manifest count, disjoint original coverage and correct exclusion of selector 1. Every packet authenticates full bytes and exact width. A model process reconstructs frozen coefficients, affine endpoints, maximal bit size envelopes and the independent convex quotient-run cap. Exact requires that live model with the correct recorded hash. The final pinned runner carries the complete pre-executed model hash array for both q values and does not allow exact mode without both arrays. All 229 model processes completed before the first complementary terminal run. Ordered model digests, over canonical q-local records starting at ID 2:
- q163: d06e272b9d9d0178033717ea0b13a7cc1e8c53847ff7d236f5dbaa616969ecd3 (21 selectors, 16,657 columns, 1,141,347 slots).
- q167: ff85c86e0ef15a26ab87454956a5b256cf974f3bbfecf81527b8270e526cbce2 (208 selectors, 81,405 columns, 11,389,435 slots).

The grouped exact worker jumps to the greatest next D with the same last-base ceiling, verifying exact positive/strict ceiling slacks at both run endpoints and the first next D, if present. Pure proper factors and the identity \(Z\equiv -(P+Q)\pmod r\) can retire a whole run at once. For remaining nonzero Z, the necessary \(r^d\mid Z\) gives the leading binary-size cutoff and a truncated exact valuation. Any remaining rows must have signed original and scaled residuals with exact multiplier \((r-1)^2\); any equality or disagreement stops the run and prints the complete evidence.

In addition to the grouped worker, the Python collector independently traverses **every original D slot** without grouping and recomputes that integer ceiling by quotient and remainder. It validates each gate on the original slot: a proper small factor, the coefficient congruence, the proved zero-coefficient obstruction, the bit-length obstruction, or direct exact \(Z\bmod r^d\) (independent of the grouped repeated division). It reconciles total widths, all gate counts, and the actual distinct consecutive quotient-run counts. Every signed survivor is checked independently by explicit local divisor sums and both signs. Independently recovered sequence digests bind the scalar slot keys/last integer/gate, separate from the grouped runs and exact receipts. Failed stdout/stderr and any potentially zero residual are saved with independent direct cross-check where possible before stopping. No wider scopes are substituted or silently skipped.

## Exact scope keys and resumability

    python3 near-runner-pinned.py --worker near-worker.js --catalog positive-near.catalog --manifest positive-near-q163-selectors.ndjson --q 163 --mode model --lo 2 --hi 22 --out ./p47-near-model
    python3 near-runner-pinned.py --worker near-worker.js --catalog positive-near.catalog --manifest positive-near-q167-selectors.ndjson --q 167 --mode model --lo 2 --hi 209 --out ./p47-near-model
    python3 near-runner-pinned.py --worker near-worker.js --catalog positive-near.catalog --manifest positive-near-q163-selectors.ndjson --q 163 --mode exact --lo 2 --hi 22 --exact-scope p47-near-q163:2-22 --out ./p47-near-exact
    python3 near-runner-pinned.py --worker near-worker.js --catalog positive-near.catalog --manifest positive-near-q167-selectors.ndjson --q 167 --mode exact --lo 2 --hi 209 --exact-scope p47-near-q167:2-209 --out ./p47-near-exact

Every child is bounded by 45s / 64 MiB Node old heap, plus internal time <44s and peak RSS ≤150 MiB, and all actual exponents <20,000. Independent scalar replay is separately guarded at the same internal bounds. With a write-once output directory the runner atomically stores unmodified raw proof receipts and refuses to overwrite existing data, verifying retained raw receipts when resumed. Without writable local files, "--verbose" yields exact raw proof bytes alongside each canonical digest for atomic capture by a supervising checker. The runner processes one child at a time; disjoint subranges can run in at most three such processes, replacing the explicit scope token with that exact range.

- Worker SHA-256 dedc642b8b152aec41ef60eacd7ddc8213017860a7f9918b798932993dc207f7.
- Final runner SHA-256 2babe687b2c022e8b8a666722f49d003f2ebe60813e052fc108eb9d2a6c455d1.
- Candidate-free catalog SHA e524906fe0f6cf24e1aeea9e3822bdcbf9f9e686c6ec9b903fc8a8dabc93b241 and q163/q167 selector manifest hashes from the allocation proof (744aaff4… / a0e4d723…).

This note defines the approved scope, model proof and terminal verification algorithm. Terminal outcomes are presented in the separate exact union receipt/proof, not inferred here from arithmetic feasibility.
