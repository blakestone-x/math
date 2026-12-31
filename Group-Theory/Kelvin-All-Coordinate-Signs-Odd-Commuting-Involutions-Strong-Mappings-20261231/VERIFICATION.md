# Verification

The proof is analytic: the mixed rank-two uniform certificate checks all four signed outputs by quotient-fiber arguments and bijectivity of the mapping itself by a six-case parity/third interval identity. The simultaneous quotient lift and rank induction preserve the same mapping across all signs. The determinant of the rank-three ternary base is computed explicitly for every diagonal sign pattern. The all-prime coordinate extension uses the ordinary abelian strong-admissibility theorem on the binary elementary and shortest-exponent bases.

## Exact supplementary executions

- `verify.js`: all n=1 through 11, 797,157 inputs and 3,985,785 exact permutation output tests across all five required maps; 265,719 direct affine interval triple checks; 14 determinant checks on the elementary binary-sign rank-two/rank-three ternary matrices. All passed in V8. This is an author diagnostic, not a proof assistant certification.
- `verify-narrower-independent.js`: an independent checker for the narrower fixed-involution source route, reconstructing Bagiński–Grzeszczuk–Zabielski's formulas (including Remark 2.3). 177,120 inputs and 708,480 exact outputs over n=2 through 9; 24 determinant comparisons. Also 537 uniform affine endpoint comparisons and 47 same-label interval disjointness tests for the source n≥4 formula. All passed. Scope is alternate source route only.
- Independently replayed narrower author checker `verify-narrower.js`: 59,040 rank-two inputs/236,160 outputs plus 54 elementary rank-three inputs/216 outputs, all passed. These are distinct diagnostics, not additive counts of unique tests.

The earlier ordinary abelian SCM and arbitrary-pair simultaneous mapping results, as well as standard normal-kernel methods, are credited. The common-map scope is explicitly limited to coordinate signs in a prescribed decomposition and to commuting involutions on odd groups. The proof does not rely on sampled exponent checks.

## Independent full theorem audits

Two nonauthors independently gave full analytic PASS on the complete all-sign construction, the rank-two/three bases, arbitrary-rank induction including the binary extension, and simultaneous ± eigenspace decomposition for odd-order commuting involutions. A reviewer replayed the author raw checker and reproduced all 797,157 inputs, 3,985,785 output tests, 265,719 interval triples and 14 matrix determinant checks. A separate reviewer wrote and executed `verify-independent.py`: 797,157 inputs and 3,985,785 output values on the uniform mixed base; 797,160 interval triples extending through n=12; and independent recursive sign lifts on 10 mixed group types, 5,184 inputs and 74,844 output values. All passed. Counts are separately reported replays/checks, not added as distinct evidence. The two analytic reviews cover the fixed coordinate theorem for all finite abelian groups and the odd arbitrary commuting-involution theorem, not a general even commuting-involution result.
