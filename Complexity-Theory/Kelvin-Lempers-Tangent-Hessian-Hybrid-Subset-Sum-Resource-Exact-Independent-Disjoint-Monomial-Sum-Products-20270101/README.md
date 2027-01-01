# Tangent-Hessian resource bounds and exact independent product sizes

The earlier Hall–Hessian lower theorem is strengthened by evaluating each balanced-coordinate Hessian on the actual selected tangent hyperplane. A second, optional resource uses all subset sums of selected integer weights in factors satisfying a local rank floor. The capacities are never weaker than the unrestricted Hessian versions.

A concrete consequence: for a disjoint sum of r≥2 monomials with arbitrary positive lengths d_j and mutually independent variables, the exact ordinary and geometric border determinant size is

- r≥3: sum(d_j)−r+1;
- r=2: max(d_j).

These exact sizes add for arbitrary independent products, including mixtures with complete scalar iterated matrix multiplication of any positive widths, prior constant-term cores attaining the support-rank bound, and independent scalar gates. This holds in every characteristic; the subtle three-row, weight-three characteristic-two case is resolved by a Hessian-radical direction that is not tangent to the hypersurface. It does not assert general product additivity.

- paper.tex: full analytical proof, conditional hybrid capacity and explicit upper constructions.
- VERIFICATION.md: independent reviews and diagnostic scope.
- checker.js: run `node checker.js` with no dependencies; includes exact F4 arithmetic for the characteristic-two radical case.
- checker-output.txt: exact output.

Main immutable predecessor: https://github.com/blakestone-x/math/tree/1b125abbf3ecce955fe43022d9803409b03819a6/Complexity-Theory/Kelvin-Lempers-Complete-Scalar-IMM-All-Positive-Widths-Hall-Hessian-Resource-Exact-Border-Determinantal-Complexity-20270101

