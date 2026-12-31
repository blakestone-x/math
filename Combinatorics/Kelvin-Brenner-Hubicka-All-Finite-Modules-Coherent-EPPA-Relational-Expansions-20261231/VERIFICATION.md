# Verification

The theorem has independently reconstructed analytic reviews of the all-ring construction, including reduction to a finite quotient, the dual regular module identification and character extension, exact restriction marginals, coherent enumeration matching, anchored disjoint character orbits and color recovery, induced global orbit relations, and binary matroid flat and tag lifting. Two completed independent receipts and a third analytic review reported PASS; the proof is not based on the diagnostic.

## Reproduce the author diagnostic
Run `node module-ramanujan-checker.js` (no dependencies). The actual V8 run returned:
```json
{"cases":9,"weights":101241,"tupleDecodings":133,"marginalFibers":119160,"subgroups":35}
```
The nine cyclic/product abelian-group fixtures use exponents 2, 3, 4, 6 and unary/binary tuple colors. They check positive integer weights, total weight, Ramanujan histogram decodings and all restriction fibers over each subgroup. The exact diagnostic does not enumerate all finite modules or all noncommutative rings; the general proof is analytic.

The earlier independent finite-field trace-frame diagnostic is not needed for this paper, and is not included in its counts.

## Claim limits
No formal Lean verification or external peer-review acceptance is asserted. Prior work credits Hall and Siniora's group EPPA, general relational/unary-function EPPA, BANANA bilinear EPPA, and Poljak–Turzík's ordinary binary matroid amalgamation. No priority guarantee beyond the source and targeted prior-art searches. No claim that arbitrary extra identities, e.g. bilinearity or order axioms, survive our orbit-defined relations.


Independent noncommutative upper triangular 2 by 2 F2 ring diagnostic: run node independent-noncommutative-checker.js. Actual root replay: 65,536 character-identity checks, 33,792 weight checks, 38,720 marginals, 20 recoveries and 528,384 tuple checks, zero failures.
