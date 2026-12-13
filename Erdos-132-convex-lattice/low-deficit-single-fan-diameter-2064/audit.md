# Internal nonauthor audit: low-deficit split diameter

**Verdict: PASS** on the following exact files (SHA-256):

* theorem.md: d8d2599646590a9ba3a51973e7d89780b4ab3840fc5451b86f24d0f02ac73468
* geometry.md: 78cb587f6d2f356cf6be5a9f8369584db4d7998ffc71163aee8b8e6d0a43554d
* check.py: ffb8c18d85d70f2331cd62a8c24e52e408e40955abd847de07ce3741f05afe64
* replay.txt: dd775e308b03c3377aeec2302fd9c1ca0917dbe113518fede9bdcfcbed59ea39

Cold python3 -IB check.py reproduced that replay digest. This
verdict is for the final one-sided EF comparison, not a version
assuming the pin is the corner of the two retained disks. The scope
is one fork and h−1 single-edge components with h≥4, any isolates,
δ≤p, under μ(1)>n for the sum inequality. This is internal analytic
review, not a formal or external verification.

## Geometry and scope of the local imports

I reconstructed the split as a leaf block opposite the pivot. On
retaining a facing leaf the active rays and cut ordering used locally
are unchanged at a nonsplit vertex, since its two incident jumps do
not both reach the split. Thresholds remain those of the original
set. Scale bounds follow by adding the transversal diameter vectors;
a unit witness for a leaf is the seam junction, not the (possibly
infeasible) unit step along its diameter. At the seam the common
witness in the exterior test is strict by the extra D²−1 term.
The remaining enlarged-polygon comparisons use the opposite
diameters of the two retained blocks. I did not need the sign or
junction-separation assertions of the high-deficit theorem 2025.

In G §2 the coefficient of BU² is H−1; its sign change genuinely
matters. Substituting d² in the nonnegative case gives the
negative bound −(D−1)²/2; dropping the term when H<1 still gives
a strict bound. The center point W₀ is not a cut endpoint. It
lies in the leaf triangle or behind its seam, whose endpoints
cannot straddle a cut. For the seam junction itself distance
increases from W₀ toward either end; a tie at W₀ excludes all
other actual U-positions and uses only the W₀ single. These facts
justify the open-half assignment and rule out duplicated flanks
between the two accounts.

G §3: equality of the two sine differences implies b=w by strict
increase before π/2. The frame yields
2Hb sin θ=p+b²(1−cos θ) and 1−k=2b sin θ/(A+H).
Ptolemy gives p≤b. Once b<.54, one has θ>π/2 and
sin θ>bA, hence 1−k>.92b². The sign of N's height is positive
by the polygon order. Subtracting WX² from WU² fixes the
abscissa, and the quadratic is negative at height one. Since
WP≤1, only the smaller root is possible. The two choices for PN
are ν=0 and ν=k, and subtracting WX² from WN² gives the two
right sides in (‡). I recomputed the interval bounds with exact
rational arithmetic, including both signs of the correction.
Both ν choices are excluded on all four intervals.

## Spares, receipts and both revisions

The vacancy and occupied accounts from 2029/2035/2040/2051/2055
are local ones. Marks at the seam are not transferred as ordinary
junctions. The path break is possible by the unit count. Assigning
marked junctions outward ensures no split-end junction debt and at
most one at every receiver. An opposite pair of demands on one E
is handled before the transfer step: the sender's two rays through
a flank and its own support rule out the crossing reciprocal, and
a sender on the diagonally placed support would intervene in the
acute scan. For the same-side pair of senders each rules out the
other special reading; both d-leg charges are absent, so there
are two distinct units to use. One debit is not reallocated twice.

For the EF use of 1981 §5(iii) the second extreme need not be the
retained leaf. I explicitly checked the final replacement. The pin
Y lies in the d-lens, not necessarily at the corner. In the local
trapezoid the exterior marked site has projection between the lens
ends. Its farthest distance in that lens is A₁−H+B₁, hence
A₁≥H+d−B₁>0. Since H²−B₁²=(2xy−x²)/4, squaring gives
δ≥xy/2+2(d−B₁)(H−B₁). Now xy=p+δ and
d−B₁=y²/[4(d+B₁)], so
p−δ≤x²y²/[4(d+B₁)(H+B₁)]<xy/8:
indeed H,B₁≥√3d/2 and x,y≤d. This forces δ>7p/9,
which is more than enough to exclude a full receipt. No equality
of the two retained extreme distances is used.

The new EE receipt angle test excludes a repeated transferred B
even with a marked junction as the other position. Two ties would
give w<.12, w<.621δ and δ>.85p. In bounding γ from below one
must keep δ in the positive term as well as in the negative term.
Using δ≤p after combining, the coefficient above π/6 is at least
(1/2.084+1/2)/1.733−.56·.621>.217 times p. For the upper estimate
the cleared square difference is
p(.07−.057p−.012789p²)>0 on 0<p<.172.
These estimates contradict each other. In the disjoint two-tie
row the free partner forced by an effective mark is distinct from
the incoming single. For two receipts there are no incident
junctions or effective marks; the r=3 repeats give two further
free participants. This covers opposite routing directions without
assuming the older one-direction convention.

## Split and final count

The only passing seam charge on the left is NQ with PN=1;
the additional mate cannot advance a regular slot past both
leaves. With two opposite ties the common U-position is a free
single, by the angular comparison at P or the third-intersection
contradiction. The potential lost unit when MJ=d and the seam
slot is used with no P-single is recovered by G §3. At E the
strict lens comparison applies to a single in the retained wing;
a receipt on the pivot that uses the other leaf as extreme is
excluded by the two-ray argument of 2025 §3b (9), which uses
neither the old deficit sign nor an extra flank equality.
For a saturated strip an unused slot is required locally. The
seam-frame growth bounds yield 0<M_y<.35p and M_y<.32b₁,
forcing M left of P and hence UM²>1 if MJ=d. This excludes
the last possible overcharge. Reciprocal, arm and saturation
savings are assigned to their own ends. The total allowance is
c−o+a+2t+g+2e+2h+2+s, equal to 2n−ℓ−μ(1).

Signed: independent flagship-lane analytic reviewer, 2026-12-13.
