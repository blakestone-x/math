# Six distinct anchor lengths: every large exception lies on an explicit event curve

**Theorem (computer-assisted).** Let a planar set of at least 17 points and at most eight distinct positive distances contain four points on one line whose consecutive gaps are proportional to 1:u:v and whose six pairwise distances are distinct. Then (u,v) lies on at least one of the 676 explicit factors from the [six-line finite-locus proof](six-line-finite-locus.md). Its isolated possibilities away from all 676 curves are excluded. This does not classify the isolated points **on** these curves or settle Erdős–Pach #132.

## Why there are only two kinds of off-event profiles

Use the earlier normalized four anchors and let the six squared line lengths be the old colors. A profile of a point is its ordered tuple of four squared distances to the anchors, from six old colors and two extra colors X,Y. Each profile represents at most two points. A color cannot occur at three anchors. The coefficient vectors of a color occupying exactly one position in its two affine equations are

    (u,u+v), (−1−u,−1−u−v), (1,0), (0,1).

They sum to zero and are pairwise independent for u,v>0. If the two extra colors both occur and at most one repeats, their two column vectors are independent: if one repeats, its column is minus the other two singleton columns. If both repeat, the point would have two disjoint equal-distance anchor pairs with identical horizontal midpoint. Of the three disjoint pairings of four sorted anchors, the outside–inside pairing is the only one that can have the same midpoint; it forces equality of the outer gaps, 1=v. That contradicts six distinct line lengths. Thus a geometrically feasible rank-one profile has exactly one extra color, and a rank-zero profile uses only old colors.

For a rank-one profile with one extra color its single-variable coefficient is nonzero at positive gaps, and one of its augmented 2×2 minors is identically zero. Therefore a nongeneric rank-one consistency condition is a single polynomial; every possible parameter pair lies on its factored event curves. The eight generically consistent rank-one profiles force an extra color to be zero, already invalid. Away from all event curves there are accordingly only (i) rank-zero profiles with four old colors and (ii) valid rank-two profiles. The latter fix the two extra palette values. Distinct such profiles from one set must agree on those values.

## Isolated projection and exact counting

For each of the 1,170 old-only profile assignments, take its two augmented constants as residuals. For every pair among the 552 valid generic rank-two origins, evaluate the second profile in the first Cramer palette and clear its nonvanishing determinant, giving two residual polynomials. To describe common zeros away from event curves, remove their polynomial gcd. If either residual is identically zero, all common zeros are already on event curves, so the isolated branch is empty. As in the event proof, degree-preserving modular specializations in both variables can certify a gcd of one; otherwise calculate the gcd exactly.

The polynomial resultant eliminating v of the coprime residuals is nonzero, and any remaining common zero requires u to be a root. Factor the resultant, omitting u=0, u=1 and factors with all nonnegative coefficients. The data record which old tuples, and which pairs of rank-two origins, each u factor might support. An actual common palette makes its rank-two origins a *clique* in the graph of possibly agreeing pairs. Adding all possible old tuples is a safe upper bound. If only one rank-two origin might be needed, permit one without testing the graph; if none is needed, the old tuple count is already sufficient for the relaxed cap.

| Stage | Count |
|---|---:|
| Distinct u factors from old-only constraints | 238 |
| Distinct u factors from 152,076 rank-two-origin pair tests | 26,512 |
| Union | 26,634 |
| Factors with possible total profile count at least seven | 14 |

Projection can merge unrelated v branches. For each of these 14 factors, work in the exact number field Q(u) specified by that irreducible factor. Recover the compatible v polynomials by exact gcd of the two isolated residuals after evaluation in Q(u)[v]. Squarefree the gcds and make a pairwise coprime partition by repeated gcd splitting. This records exactly which old profiles and origin-pair edges can be simultaneously present at a root of each partition polynomial, without choosing any approximate root or embedding. Test the same clique upper bound on each v block. A palette's true set of active profiles maps to one such block; profile assignments are never combined across disjoint blocks in this step.

Exactly 30 surviving v blocks remain, each linear. Every one forces a coincidence of two of the six old squared lengths (the congruence test is exact in Q(u)[v]); thus no surviving positive six-distinct pair remains. This is only the branch away from all event curves. Intersections and extra specializations within those curves require their own analysis.

## Replay

This uses the earlier symbolic module `verify_six_guard_curves.py` in the same directory and Python 3.11+ with SymPy 1.14:

    for j in 0 1 2 3; do
      python verify_six_isolated_projection.py "$j" 4 &
    done
    wait
    python verify_six_isolated_caps.py

The projection shards generate the exact ledgers; the final checker verifies projection coverage, graph upper caps and the exact old-distance coincidence tests.