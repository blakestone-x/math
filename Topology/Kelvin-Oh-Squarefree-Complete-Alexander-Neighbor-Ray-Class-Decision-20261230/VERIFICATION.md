# Verification and scope

## Internal proof checks
The finite arithmetic theorem was independently reviewed twice. Both reviewers reconstructed the proof: generically split rational algebra, nonmonic S-integer normalization, explicit finite conductor, ray-class normalized-residue criterion, finite allocation monoid with prime-class realizability, zero components, global sign, and reconstruction of a missing target. Both analytic reviews passed the squarefree scope. The finite state criterion is proved mathematically; the general algorithm is not implemented in the attached checker.

## Exact diagnostics
The retained `verify.js` was executed and produced:

```json
{"r5":{"p":5,"unitImage":16,"allUnits":16,"states":81,"tests":1028,"fail":0},"r17":{"p":17,"unitImage":128,"allUnits":256,"index":2,"targetInImage":true,"unitIdealPass":false}}
```

These are the two examples already established by the source, not new knot examples. In the positive example all 81 finite allocation states yielded 1,028 eligible normalized targets with zero failures (positive sign alone); in the negative example the computed unit residue image has 128 of 256 elements, and the unit target 3 fails for both signs. The script tests finite residue mechanics using the arithmetic data justified in the manuscript. It does not compute arbitrary ray class groups or prove the universal result by exhaustive search over polynomials.

## Source and priority checks
- [Oh, arXiv:2612.44694v1](https://arxiv.org/abs/2612.44694v1), submitted 28 December 2026 11:39 UTC, only version observed on 30 December. Theorem 2.3 is the exact prior universal norm criterion; Theorems 4.2/4.3 provide the two examples. No existence, connected-sum or earlier factor obstruction novelty is claimed.
- [GPT-6.3-Astra and Yao Liu, Hexagon:2612.01893v1](https://hexagonmath.org/2612.01893v1), 14 December 2026, full 5-page manuscript accessed. Theorem 1 gives breadths, Proposition 2 gives comaximal reciprocal-factor construction and Theorem 5 gives rational and prime-field reciprocal-factor obstructions. Its remaining sufficiency question has a negative answer in Oh, not in this manuscript.
- [Wright, arXiv:2210.07728v1](https://arxiv.org/abs/2210.07728v1), original Question 1.2 and prior obstructions, directly consulted. Classical ray classes and class-field prime existence, factorization monoids (Geroldinger–Zhong 2020), and established individual norm equation algorithms are not claimed as novel.
- Rolling 90-day and older literature queries under complete Alexander neighbors, norm congruence, ray classes, norm-surjectivity orders, and Gordian distance did not yield an exact previous universal finite criterion in the reviewed material. Direct problem registry searches covered exact source ID (151 records), prior Hexagon ID (152), phrase “complete Alexander neighbor” (2,061), and Gordian distance (2), with no exact matching problem. This is a negative search, not exhaustive priority certification.
- Canonical repository exact source/title checks updated at main `d50b6c1268d5776db203ab495fa610a8856318e3`; no existing indexed exact source or equivalent theorem found. Earlier historical screening is internal.

The result is limited to squarefree rational factors; no arbitrary repeated-factor or arbitrary-knot cyclicity decision claim. No external peer review, priority certification or machine-checked proof-assistant result.
