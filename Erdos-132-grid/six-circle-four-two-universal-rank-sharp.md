
# The four-plus-two template restricted to universal angular rank two

**Sharp additional statement.** If the six anchors `{1,t,u,tu,t²u,t³u}` realize eight distances and their *universal angular difference group* has rank two, then any eight-distance set containing them has at most **one** point off their circle. This is sharp. It is stronger than restricting to multiplicatively independent t,u modulo torsion.

The complete trace/Gram scan in the prior standalone geometry checker produced 19 noncentral finite fibers, each with a unique profile. It allows a second outside point only if the center is old-radius compatible and its distance to that noncentral point is also one of the eight old lengths. The displayed 19-fiber ledger checks these two conditions in each exact factor field. Exactly four fibers satisfy both. In all four (a=1), and the only old label with squared radius 4 is index 2, the (t³) chord. This index occurs only for the pair (u,t³u) in the template. Hence each such configuration has exactly one antipodal pair.

The [complete six-anchor angular rank-two classification](https://github.com/blakestone-x/math/blob/316cf66a341f6fe347c2d86bebc6e3868bed7f63/notes/Fathom-proof-batch-2026-12-08-52utc.md) permits zero antipodal pairs in a singleton mask, two in its four-position half-turn template, or three in its three-position half-turn template. It does not permit exactly one. Thus every center+noncentral joint extension found by the exact audit is outside the universal-rank-two hypothesis.

The independent-parameter witness of the [previous rank-scope note](six-circle-four-two-rank-scope.md) has actual multiplicative rank two and hence universal rank two, and realizes one outside point. This attains the restricted upper bound. The earlier two-point witness remains sharp only for the whole algebraic template, where angular rank is not prescribed.

Quick exact audit of the exhibited ledger:

    python verify_six_circle_four_two_universal_rank_audit.py

For an end-to-end reproduction that also recomputes the complete 19-fiber list and compares it to the fast ledger, place the untouched previous geometry checker beside it and run:

    python verify_six_circle_four_two_universal_rank_audit.py --complete

The ledger comes from the complete geometry replay and an independent narrow replay of the last pin row to collect all 19 printed entries. The quick audit passes all polynomial equalities and all four diameter/center checks. The optional full comparison is provided for reproducibility.
