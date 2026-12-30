# Negative rational element-order moments: finite abelian p-group collisions in Lean

`NegativeMoment.all_rational_exponents_at_most_minus_two` states that at every prescribed prime p and every rational exponent s ≤ −2 there are two finite abelian p-groups of the same order that are not isomorphic, but whose sums of element orders raised to s are equal. The witnesses are actual finite ZMod product groups and the moment uses real powers of `addOrderOf`. Nonisomorphism is proved from torsion counts. The separately credited s = −3/2 example is also formalized.

This is the collision theorem of the [companion mathematical paper](../../README.md), not a formalization of its entire negative-rational recognition classification.

[Lean source](NegativeMoment.lean) · [Build script](build.sh) · [Supporting records](VERIFICATION.md)
