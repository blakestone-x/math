# Verification record

The proof has received two independent internal analytical reviews. The counting identity, known-prefix subtraction, singleton isolation, strict normalized error bound, boundary cases, orientation, and polynomial bit complexity were reviewed. This is not a machine-formalized or externally peer-reviewed theorem.

## Exact finite diagnostics

Run from the publication folder with Node.js:

```sh
node checker.js
node independent-column-dp.js
```

Expected author checker result:

```json
{"shapes":889,"co":8877,"small":125}
```

This includes every partition with at most (N) cells for each (1\le N\le12); the lower antichains are literally enumerated and the decoder uses prefix dynamic programming. The 125 extra tests compare actual small rectangular headers with the coefficient formula.

Expected independent checker result:

```json
{"instances":3369,"heights":45738,"dpComparisons":3369,"direct":44}
```

This includes every partition with at most (N) cells for each (1\le N\le16). One column DP scans right-to-left, the other scans left-to-right; each uses a strict row inequality and old-column snapshots. The first generates the observed coefficients and the other independently computes the prefix contributions for decoding. Forty-four tests additionally compare actual padded-diagram counts with the predicted polynomial at the full prescribed padding size for (N\le5).

Both exact scripts use BigInt. The diagnostics overlap in part and are not added into one composite count. The finite tests substantiate the implementation; the theorem follows from the analytic proof for all (N).

## Source and scope review

The original [MO 519995](https://mathoverflow.net/questions/519995/can-one-hear-the-shape-of-a-young-diagram-from-rowmotion) concerns the orbit-polynomial multiset of an unmodified Ferrers diagram. It remains open in that generality. The earlier contextual probe in the research collection uses a disjoint union and individual orbit polynomials; the present approach uses a single ordinary padded Ferrers diagram and its global polynomial. Relevant current canonical paths and targeted prior literature were screened. No exact prior matching context and observation was identified, but the search does not certify absolute novelty. No novelty of the elementary binomial antichain counting formula or optimal padding size is claimed.

## Second independent literal-padded DP

```sh
python3 independent-literal-padding.py
```

A separate Python exact run used literal dynamic programming over all of the prescribed padded rows, rather than the binomial observation formula. All 74 shape/bound instances for (N=1,\ldots,6) passed, with 354 reconstructed heights. Its counts are reported separately because test families overlap. This reviewer also independently passed the analytic proof.

Root independently reconstructed the entire proof and reran all three scripts; each matched the stated counts. 3-page PDF compiled twice and visually inspected. Prior 90-day and older queries and exact current repository gate complete; external priority provisional.
