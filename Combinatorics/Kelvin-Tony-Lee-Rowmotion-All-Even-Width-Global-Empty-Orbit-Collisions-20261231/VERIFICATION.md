# Verification

## Mathematical scope
The theorem covers all integers r≥2, b≥3r without a numerical assumption. Equal global antichain polynomials follow from deleting corners with isomorphic incomparable rectangles. The seven-phase ideal-row-length trajectory proves equality of the empty-orbit polynomial, with an explicit common coefficient formula. Every listed noninitial state has positive first coordinate, and rowmotion is bijective, so the closing zero is the first return. Neither the full orbit polynomial multiset nor the multiset of orbit length/size-sum pairs is asserted equal. The original width-three question is unresolved.

## Author diagnostic
Running `node checker.js` checks the seven explicit phases against literal rowmotion recurrence, cap admissibility, no repeated state, closing zero, and predicted histogram. Actual exact V8 execution on r=2..100, b=3r..3r+20 and both diagrams: 4,158 shapes and 2,665,278 transitions; all pass. The script uses integer-valued arithmetic at these bounded inputs.

## Independent reviews
Two nonauthor analytical reviewers independently reconstructed the full seven-phase proof and all cap contacts and phase histogram contributions, including the smallest admissible parameters. Both passed. 
- Independent literal-cell-poset and global-antichain DP checker: 28 pairs / 56 shapes, 4,198 orbit states, plus 58 global-polynomial pair checks through r=25. Actual exact execution passed; see `cold-checker.py`.
- Separate literal cell-set reviewer: 42 shapes, 2,946 executed orbit steps and 21 global antichain pair checks using independent BigInt counting, all passed.
These finite diagnostics are supplemental, not the reason the unrestricted symbolic theorem holds.

## Prior-art and overlap
Direct source: Tony Lee, [MO519995](https://mathoverflow.net/questions/519995/can-one-hear-the-shape-of-a-young-diagram-from-rowmotion), December 25, 2026, with December 30 update. The source already gives the width-four pair (10,9,5,5), (10,10,5,4), and the corner-deletion mechanism for global-polynomial collisions. No priority claim is made for either. The manuscript generalizes the weaker F+E obstruction to all even widths ≥4. Elementary rowmotion recurrence and the existing toggle theory of [Striker–Williams](https://arxiv.org/abs/1108.1172) and past repository width-three work are credited. Exact canonical tree at bda4cf6772b342823b4ae722ff234835119b79fa, plus targeted recent/older searches, found no matching all-even-width family; this is not exhaustive priority certification.

Internal analytical reviews only. No external acceptance, Lean formalization, or unrestricted reconstruction resolution is claimed.

The second reviewer also independently replayed the unchanged author checker (4,158 cases and 2,665,278 exact transitions), with the same PASS result. Counts are not added together as if distinct.
