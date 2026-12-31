# Verification

Two independent nonauthor mathematical reviews passed the structural reduction, finite bases, both uniform one-long mechanisms, elementary-cube case, both nonabelian order-27 constructions, and full nilpotent classification. The earlier published Sylow 2-, Sylow 3-, and prime-at-least-five results were checked against the immutable canonical sources. The proof does not depend on the prior unverified ProofXiv two-test result.

## Exact executable certificates

Run the following files with Node.js; each prints terminal counts or raises an error if an asserted check fails:

```sh
node check-square.js
node check-one-long-cube.js
node check-pooled.js
node check-H3-L3.js
node check-colored-H3-L3.js
node check-independent-one-long-cube.js
node check-independent-normal-lift.js
node check-independent-H3-L3.js
```

| File | Scope and observed exact checks |
|---|---|
| check-square.js | Two unrestricted and two restricted order-72 SCMs; separate dihedral-permutation and signed-quaternion models; 288 inputs and 864 output values |
| check-one-long-cube.js | Both exceptional groups, elementary cube, abelian one-long and modular long families; 32 cases, 2,833,920 inputs, 8,501,760 output values, 192 template values, 39,360 array identities |
| check-pooled.js | Independent pooled orthomorphism mechanism for both one-long families; 30 accepted instances, 2,833,488 inputs, 8,500,464 output values; two deliberately excluded modular-rank-three trials fail and are not counted as positive |
| check-H3-L3.js | Corrected nonlinear input-table template for H₃ and L₃, both exceptional groups; 54 array checks, 864 inputs, 2,592 output values |
| check-colored-H3-L3.js | Other finite colored SCM mechanism for H₃ and L₃, both exceptional groups; 39,366 odd-group associativity triples, 864 inputs, 2,592 output values |
| check-independent-one-long-cube.js | Independent implementation of both one-long mechanisms and cube, actual 1,885,680 output values |
| check-independent-normal-lift.js | Independent square and normal-fiber lift replay, actual 8,208 output checks |
| check-independent-H3-L3.js | Independent coordinate-isomorphism and both finite certificate mechanisms, 1,458 coordinate-pair isomorphism checks, 54 array checks, 108 color conditions, eight group maps, 1,728 inputs, 5,184 output values |

No finite extrapolation is used: the template conditions and finite arrays establish the needed local bijections, the Evans arrays hold in all the stated long families, and the minimal-counterexample argument applies the proved extension mechanism. The independent checker tests the actual long-exponent semidirect group operations, not merely the formal high-coordinate equations.

## Prior and precise scope

- [Evans 2012](https://doi.org/10.37236/2038) and [Evans 2016](https://combinatorialpress.com/jcmcc-articles/volume-098/the-strong-admissibility-of-finite-groups-an-update/) supply the cyclic obstructions, order-eight negatives, and underlying arrays and extension principles.
- [Akhtar–Gagola 2022](https://doi.org/10.1016/j.disc.2021.112643), Proposition 2.4 and Lemmas 2.5 and 2.7, supply the twisted normal-subgroup mechanism and structural reduction. The extension to E×P follows because E acts trivially on the normal ternary subgroup.
- [Two-group classification](https://github.com/blakestone-x/math/tree/d681e1724bd2155a8dc2df93d29e4b7b9cb279dc/Group-Theory/Kelvin-Semidihedral-Two-Groups-Full-Strong-Admissibility-Finite-Two-Group-Classification-20261231), [three-group classification](https://github.com/blakestone-x/math/tree/2ca4d2ab4672aaca1d5bf09a216a8e49633828f9/Group-Theory/Kelvin-Akhtar-Gagola-Grzeszczuk-All-Three-Groups-Strong-Complete-Mappings-Colouring-20261231), and [universal odd-cyclic rescue](https://github.com/blakestone-x/math/tree/c6dda6aad601498302e96aeb41b54f19493600b9/Group-Theory/Kelvin-Nilpotent-Strong-Complete-Mappings-Nontrivial-Five-Part-20261231/Universal-Odd-Cyclic-Rescue-All-Prime-At-Least-Five-Nilpotent-Classification) are previously established components, not new results of this packet.
- Earlier work on pairs of orthogonal orthomorphisms of nilpotent groups is a different, weaker problem and is not conflated with the SCM criterion. No exact prior mixed ternary rescue was located in the searched literature and registries; Evans's inaccessible 2018 book remains a priority-search limitation. No absolute priority guarantee is given.

The result is exactly the finite nilpotent SCM classification. It does not settle SCM existence on arbitrary nonnilpotent finite groups. No claim of a mechanically verified Lean proof or external peer-reviewed acceptance is made.

Root executed all eight unchanged checkers, with the accepted scopes passing exactly as described. The pooled checker explicitly reports two excluded failed L3 trials; the separate finite H3/L3 correct constructions pass. PDF compiled twice, all nine pages visually inspected, SHA-256 `02ececb738c7b3a4a8582c87c4e40a7200803977352d176e297648b1db3f0b88`. [Evans 2013 survey](https://doi.org/10.1016/j.disc.2011.11.040), Conjectures 1–2, gives the broader finite-group direction; the present result is its corrected nilpotent classification with already-known D8/Q8 negatives. Rolling 90-day and older prior checks refreshed December 31, 2026; inaccessible Evans 2018 and bounded registry coverage remain limitations.
