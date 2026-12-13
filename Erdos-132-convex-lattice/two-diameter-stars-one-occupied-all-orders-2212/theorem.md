# The one-occupied-jump third-rank bound without an order cutoff

**Theorem.** Drop the assumption n≥19 in [2210](../two-diameter-stars-one-occupied-jump-2210/theorem.md). In detail, let the diameter graph of a finite set of distinct planar sites consist of two nontrivial stars and arbitrary isolates, with at least one star having two or more leaves. Normalize the three largest distinct lengths to D>1>d. Assume exactly one of the two jumps between components has cuts (unit edges between isolates). If δ=1−d²≤p=D²−1 and μ(1)>n, then μ(d)≤n, counting unordered pairs in the original set.

This sharpens the identity of the rare witness at small orders, not just the existence of two rare lengths. We use 2210 throughout. Its only population-dependent deduction is the last subtraction of §6 for c=2. In particular the dismissal of a vanished d in §1 needs just 2u capped at four, while the hypotheses force at least five active sites and two cut endpoints.

## A singleton-list saving

Let c=2. The occupied jump has order R [X] S … L [Y] M …, with one cut between X and Y. If all four arms are present, τ=1 in 2210 (7), allowing two d-legs. If a leg is not at d we can save one from that bound. We show that if both legs are at d we can instead exclude a mixed candidate: **each selected seam junction is at distance different from d from the cut endpoint adjacent to either of its leaves**. This means an adjacent cut on the occupied jump, with the leaf and cut consecutive in the polygon. We require only one such candidate.

We adapt [2200 §4](../two-diameter-stars-both-jumps-2200/theorem.md) since one active base may now have length exactly one. The two bases RS, LM each have length at most one and at most one can be unit by the three rows of 2210 §1. The legs RM, SL are d, the diagonals RL, SM are D. Subtracting squares in coordinates on one base gives opposite projections about its midpoint for the ends of the other and equal positive heights. Thus this is an isosceles trapezoid. The singleton cut endpoints are exterior to their respective bases by strict polygon order, and equidistant at one from the opposite base endpoints by the arms. They lie on the common normal through the base midpoints.

For a fork leaf adjacent to one singleton use local letters P for this leaf, Q for its sibling, U for its pivot, M₀ for the adjacent singleton, N₀ for the other. Reflect and orient so the polygon runs M₀,P,Q,…,N₀,… counterclockwise. We have PN₀=UM₀=M₀N₀=1, QN₀≤d (Q has no arm there). Write the active base lengths on the P and U sides as 2 sin α, 2 sin β, respectively, with 0<α,β≤π/6 and α+β<π/3. Their separation is cos α+cos β−1 by M₀N₀=1. Thus

    x=PM₀=2 sin(α/2),    y=UN₀=2 sin(β/2),     0<x,y<.52,
    p=2xy cos((α−β)/2),     δ=2xy cos((α+β)/2),     p−δ=x²y²,

by expanding with horizontal offsets sin α±sin β. In particular δ>√3xy≥√3p/2, and 2p+3δ≤2 by 2210 (2), so D<1.2.

Use the seam frame P=(−a₀,0), Q=(a₀,0), U=(0,H₁), J=(0,H₀) of 2210 §1, with J selected. If JM₀=d then subtracting its square from UM₀² gives M₀ height

    0<h=(p−δ)(H₁+H₀)/(2p)<2.2p/6<.37p,
    h<2.2·.52 x/(2√3)<.34x.

Here p≥√3xy and H₁+H₀<2.2. Since PN₀=1>QN₀ and N₀ lies above PQ, the ray PN₀ is in the first quadrant. The ray PM₀ points left: otherwise its elevation is less than π/6, inconsistent with a clockwise turn from PM₀ to PN₀ through acos(x/2)>π/3 in the strict polygon. But then UM₀²≥D²−2H₁h>1 since .74·1.2<1. This proves the exclusion, including an active base at equality. No junction is assumed selected unless it supplies the actual mixed candidate.

## Certificate

Run **python3 -IB verify.py** with the sibling [2210 checker](../two-diameter-stars-one-occupied-jump-2210/verify.py) present. The supplement verifies its SHA-256 before reuse. Compare [replay.txt](replay.txt). The certificate is part of the proof.

For c≥3 the original checker is unchanged. For c=2 use only size (1,1), retaining all masks and all tests of 2210 except the population subtraction. Among 92,826 masks the pre-subtraction score is positive only 73 times. Each time it is exactly one, τ=1, and there is a mixed candidate (pin,s) in the surviving list pb[pin] with all these properties:

* pin is X for a leaf on RS or Y for a leaf on LM;
* s is an actual selected seam junction (PQ or AB), and the leaf is one of its two supports;
* pb[pin] has size at most two and (pin,s) is outside the already debited conflict pairs in paid.

If the two d-legs do not both occur, the internal saving applies. Otherwise the candidate is impossible by the preceding calculation. Since its list was not reduced by capping, and no previous mixed conflict paid the candidate, this saves one independently of all prior debits. The empty-unit-leg test of 2210 involves external polygon and E–E charges only, so it does not consume either saving. We subtract just one, bringing all scores to at most zero and proving the claim.
