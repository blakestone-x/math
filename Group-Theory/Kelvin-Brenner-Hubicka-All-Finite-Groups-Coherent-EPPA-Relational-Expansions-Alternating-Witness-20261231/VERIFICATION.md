# Verification

Two independent nonauthor analytic reconstructions passed the regular-action construction, exact restriction marginal and coherence, pairwise orthogonality of role monomials (including repeated group elements), orbit recovery, alternating simple witness and generated-subgroup operation corollary.

## Reproduce author diagnostic
Run `node role-bit-checker.js`. Exact actual V8 terminal:
```json
{"cases":7,"patterns":336704,"tupleDecodings":83,"subgroups":34,"cosetMarginals":96,"patternMarginals":341040}
```
Cases comprise cyclic groups, Klein four, S3 (both unary and binary), and D8. These counts were independently exactly reproduced by a nonauthor on unchanged source.

## Independent alternate diagnostic
Run `node independent-s3-checker.js`. Independent exact V8 execution checked 266,240 patterns, 42 recoveries, 268,184 restriction marginals, 1,599,324 subgroup-isomorphism reindexings, and 252 distinct monomials. All passed. These are separate diagnostic runs, with some group-instance overlap, not a summed count of distinct evidence.

The universal proof is analytic, not computational induction. No formal Lean verification or external peer-review acceptance is asserted. Hall and Siniora's bare group EPPA/coherent EPPA are credited; no priority guarantee beyond targeted searches. No unrestricted group-variety, functions, extra relation identity, or unrelated Fraïssé dynamics claim is made.

