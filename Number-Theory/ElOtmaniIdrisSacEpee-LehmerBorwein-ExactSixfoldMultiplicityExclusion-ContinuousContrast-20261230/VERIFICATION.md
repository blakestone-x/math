# Verification

Independent mathematical reconstructions checked the Euler-moment formulation, finite-prefix separating inequality, centered Taylor interval bound, geometric tail and complete ternary tree. The 75 witnesses were replayed exactly by two independent implementations, including a BigInt-based verifier. The continuous comparison was reconstructed independently and its strict inequalities checked on the exact reciprocal-root bracket.

The supplied standalone verifier uses Python's standard library and exact rational arithmetic. Run:

```sh
python3 check.py certificate.json
```

All 75 leaves are covered, with no survivors at depth 23. Both the discrete exclusion and the continuous witness pass. No numerical optimization results are required for verification.

The result is a uniform local interval exclusion, not a statement about every smaller radius. The existence or nonexistence of Borwein multiples of the fifth Lehmer power remains unresolved here. Current and historical focused searches found no matching exact discrete sixfold exclusion; the related continuous coefficient theory of Beaucoup–Borwein–Boyd–Pinner and Pinner, and classical Bombieri–Vaaler height-one existence, are credited.
