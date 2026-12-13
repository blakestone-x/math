# Independent internal mathematical audit: separated forks (2076)

**Verdict: PASS** on theorem.md SHA-256
9d5b8ae50d60ce9f42f2a955a0e346f8a7aed1b6e26889db26522dfbd7bcd297.
This verdict uses the final single-fork theorem A,
d8d2599646590a9ba3a51973e7d89780b4ab3840fc5451b86f24d0f02ac73468,
and its geometry G,
78cb587f6d2f356cf6be5a9f8369584db4d7998ffc71163aee8b8e6d0a43554d.
It is for separated two-edge paths and singleton edges with h ≥ 4,
δ ≤ p and μ(1) > n, not adjacent forks or all diameter graphs.

## Reconstructed new inequality

Projection on UN gives opposite abscissas at T and P; their heights
agree by the two squared distances and the common half-plane. The
exterior sign at X gives A₀ > H. The upper solution for Y fails
already on vertical separation from U. The lower gives
l² = 8dρ − 4ρ² and r² = 2dρ. Subtraction gives
p − δ = 4ρ(d − A₀), hence A₀ ≤ d and 0 < ρ < A₀.

I checked the weighted segment identity for W* and independently
expanded the polynomial in (1), substituting δ = 1 − d². It equals
(1 + d)g plus 2ρ times the displayed bracket. Since
1 + d − 2A₀d > 1 + d² − 2A₀d ≥ 1 − d² > 0
and A₀ > ρ, the bracket is negative even if δ = p. Thus g > 0
and r² < p. The exterior angle UXP is obtuse; PXW is acute
since PW ≤ d = XW. For an actual competing tie the bisector at
P is internal (the other gives XW > 1), putting U,W on the same
open side of PX. Hence UW < UW* < 1. This proof really uses both
extremes and is not used on the pivot-supported junction.

## Seam and charge routing

At an E with the marked junction on the pivot side the T flank
on P-singles is suppressed by exteriority, independently of which
leaf is extreme. The seam junction is strictly closer to T than U
is. The reverse junction is absent. Thus no L₁ remains and S₀
uses only genuine singles. An active leaf mark empties its list,
so that both marks fit if needed.

At the leaf-side X, both supports have unique mates. The marker
therefore has exactly the extremes required above. The opposite
junction and a leaf mark are impossible, and L₂ is zero. If the
usual bound falls short, two ties use the sole U-single; one must
be X by strict angular comparison on C_P. The other can be the
seam end: even that ray lies strictly between PU and PX by
clipping. With at most one d-leg the X tie is paid locally, using
the other end for any surviving special. With two d-legs the new
inequality excludes the two ties. Thus this side saves precisely
the needed unit. Separate sides do not reuse the central position,
any single, or a flank; the shared seam junction is not itself a
credit.

## Simultaneous and alternating cases

In the lifted order the two neighboring forks of a regular vertex
are different whenever both are present, including the alternating
four-component cycle. One transversal retains both facing ends,
both adjacent jumps and all four ordinary ends of the regular
arcs. At the split, both neighbors are regular; retain both leaves
there. No counting theorem is inherited on deletion. A's local
rules use unchanged numerical thresholds, and its EF correction
uses only containment in the lens when a pivot's other leaf is an
extreme. The occupied-strip and one-slot seam rules require just
the two bounding components and their local ends. Thus two forks
with the same neighbors still have distinct lifted slots.

Every regular-regular marked junction can be sent forward; every
junction mark incident to a fork can be sent to that side of the
fork. Consequently a regular EE overrun still requires a marked
flank-paying single. The transfer is along a jump without selected
junctions. The crossing and visibility tests in A exclude simultaneous
reciprocal or diagonal demands. Two same-side demands suppress
both legs and, from opposite directions, both special readings,
leaving two different units. No two-sided choice assumes consistent
transfer direction. The split recipient has A's two tests, one
for either possible extreme. Its side cannot simultaneously send.
At a regular recipient two incoming singles are distinct by tilt
if on the same arc, and neither can be the repeated participant
by A's final angle argument. With one receipt the remaining
junction mark is allowed there, and the angle argument still uses
only the sender, recipient and the retained pair, not uniqueness
of the neighboring pivot's mate.

Finally, subtracting μ(1) from 2n − ℓ cancels both kinds of
junction counts and yields 2h + 2z + c − o + a + 2t + g + 2e + s,
exactly the stated total. This is a nonauthor internal analytic
check, not formal verification or external peer review.

Signed: independent flagship reviewer, 2026-12-13.
