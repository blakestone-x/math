# Verification

Two nonauthor analytical reviews passed both the abundant-parity theorem and the single-plane boundary theorem. They independently checked the admissibility of re-pairings and simultaneous swaps, generator pinning, exact weight arithmetic, defect elimination, invariant-factor rank obstruction, and boundary representative differences. The earlier cyclic index-one parity factorization and nonuniform-unit compensation argument were also reviewed and are repeated in the present manuscript.

## Supplementary exact arithmetic

Run:

```sh
node independent-checker.js
```

Expected output:

```json
{"tuples":312,"baseFibers":8200,"boundaryCases":4728,"covered":178024,"weightCases":6372,"invariantCases":500}
```

- 6,372 exact no-wrap defect-weight checks, for d=15 through 250.
- 500 rank-factor integer divisibility checks through d=1,000.
- 312 synthetic split-group reserve-lift tuples, c=6 through 12 and m up to 4, with the no-h-subset condition.
- 8,200 complete base projected fibers verified to have two distinct lifts; 4,728 pair-parity or negative-singleton exterior cases and 178,024 target membership checks.

The last groups are direct restricted whole-pair/reserve calculations checking the boundary-lift mechanism. They are not exhaustive classification of the full zero-free sequences, and the proof does not depend on these finite runs. No overlapping test totals are combined with earlier diagnostics.

## Source and limitations

The [primary rank-three question](https://arxiv.org/abs/2609.17127v2) and exact odd-half rank-four Davenport case are credited. The original long-atom and prior complement-matching and common-layer results are also credited. The abundant-pair criterion uses actual rank at most three and independent exterior parities. The boundary criterion uses the single-plane common-double structure, uniform actual pairs and no-h-subset condition. Pair-parity and negative-singleton exterior cases allow arbitrary individual pair endpoint projections. In the positive-singleton exterior case, both exterior values reduce to the corresponding reserved actual terms; the proof then requires common-layer pair endpoints and invokes the earlier exact common-layer theorem. No outside-layer positive-singleton mode is claimed.

These are new sufficient structural criteria beyond the cited prior full complement-matching threshold, not the full rank-three or general arbitrary-deficiency theorem. The current source and relevant prior papers were checked; the earlier quotient hypotheses are retained. No external referee acceptance or machine formalization asserted.

Root executed independent-checker.js and matched all six exact diagnostic totals.

Root compiled final LaTeX twice and inspected all 6 pages. PDF SHA256 `45962b92104e974c49a468b11ded6f95d35599155ee080a441fd3ea84f8b0ebc`.
