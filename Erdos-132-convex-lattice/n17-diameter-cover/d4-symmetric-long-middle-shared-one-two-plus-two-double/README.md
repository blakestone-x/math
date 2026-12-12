# Long-middle two-plus-two shared-one full-palette double contacts are excluded

**Theorem.** Let an ordinary seventeen-point planar set determine at most eight distances and have a degree-four diameter center with successive short-arc gaps (a,b,a), 0<a<b, span δ<π/3. A double-contact true crossing cannot reveal all three novel lengths with exactly two novel incidences per endpoint. Thus the two lists share exactly one novel value in the proposed, excluded case. This treats only the 2+2 incidence distribution.

Regenerate the long-middle affine ledger with three distinct novel tags and both contacts. There are 42 necessary radius-tagged rows with two novel incidences in each list. Number them as in the replay cohort; unit is the final slot in each near-to-far list. The earlier two-common-label lemma makes it impossible for a genuine asymmetric double-contact row also to share its old nonunit tag. The affine ledger already incorporates that elimination; all 42 rows are treated below. Regeneration with a/δ<=1/5 confirms that rows 1,2,3,6,7,10 cannot occur there. They can start in a>=1/10, because δ>1/2: in each list the known old nonunit angle is at most δ and its contracted difference to unit is strictly less than δ, so π/3<2δ.

## 1. Two-anchor support geometry with exact boundaries

Use O=0, A0=(1,0), and the other anchors at angles a,a+b,δ. Both endpoints have a known old nonunit incidence and a unit far contact, hence two known circle radii. For any chosen pair of anchors at angles e<f, put h=(f−e)/2, m=(e+f)/2 and use the frame whose first axis is the ray at m. The anchors are (cos h,−sin h),(cos h,sin h). If the two prescribed squared distances are r,R in this physical order, the proposed endpoint coordinates in that frame are
    Y=(r−R)/(4sin h),
    X=cos h−sqrt(r−(Y+sin h)²).
Only the negative branch can be physical. The true endpoint is strictly exterior to the anchor pair's angular wedge; its pair-midpoint polar angle lies within (−π/2,π/2) by the extreme-ray lens. Thus its radial coordinate is positive and |Y|>X tan h. If X>=cos h, then |Y|>sin h and its radius about O exceeds one. This proves the forced smaller horizontal root, regardless of which endpoint or known slot is used. If the denominator interval is not strictly positive, no division is made; subdivide or use a certified boundary guard.

Recover P and Q separately in this way, reversing the Q near-to-far list for physical anchor order. Test their exterior sides, both squared radii <1, radius sign from the affine row, and PQ=1. Their squared radial values can be enclosed by intersecting the direct norms with ρ_P=2P·A3 and ρ_Q=2Q·A0, valid by the opposite unit contacts. Likewise the P and Q squared anchor incidences can be computed as 1−2P·(A_i−A3), 1−2Q·(A_i−A0). Intersect the two enclosures for the shared novel value; the seven measured nonunit squares and unit then give the entire palette. Require both radial squares to match one of the seven (not unit), and all strict label orders. These are necessary tests throughout the phase boxes. No two-anchor denominator needs to be bounded below uniformly.

The initial boxes are a∈[0,.35] (or [1/10,.35] for the six scoped rows) and b∈[0,1.05]. The strict chamber has a<b, δ=a+a+b<π/3 and δ>1/2. If the old label is in the penultimate slot of either list, the affine ledger has it equal to δ, so contraction to unit gives δ+a>π/3. The exact unit angle enclosure uses Machin's identity π=16 arctan(1/5)−4 arctan(1/239), with alternating rational bounds. Indeed tan(4 arctan(1/5))=120/119, so subtracting arctan(1/239) gives tangent one at a positive angle below π/2. The verifier uses outward fixed point denominator 10^27, including exact alternating sine and cosine bounds plus monotone endpoint evaluation, integer square roots, and outward divisions. Both children contain the split. A phase with a=0 is not claimed physical, and no box crossing a=0 or δ=π/3 is discarded just for straddling that face.

## 2. Small-a, large-δ analytic guards

The following guards apply to cells with a<.005 and δ>1.04 unless stated otherwise. Write U=π/3 and ℓ_t=2sin(t/2), S_t=ℓ_t².

### Large old near label and radius conflict

If an endpoint's old tag b,a+b,or δ lies in one of its first two slots, its near angleified length is at least b−a>1.025 (use the first-gap contraction if needed). All its anchor lengths are therefore above .95. Its angular deviation from its own near extreme, on the exterior side, is less than π/2−δ, by the lens of the other extreme, so its radius r is below (1−S_(b−a))/(2sinδ−1). The numerator is below 2(U−1.025)<.046, and sinδ>.86, so r<.064. The other endpoint has radius >.936 by the unit crossing. To either of its first two near anchors its length is less than .064+ℓ_(π/2−δ+a)<.61, since its angular deviation from that anchor is less than π/2−δ+a. Thus if the common novel label is in the first two slots of this other endpoint, it cannot equal any incidence of the first. The code tests this label-only eligibility on each regenerated row before invoking the guard.

### Two short distances and three long-separated classes

Rows 0,4,5,9 have P=(a,N1,N2,U), except row9 has N3 at the third slot. Thus only the old a and N1 can be short: PA1<=2ℓ_a, whereas PA2>=ℓ_(a+b)−ℓ_a>.95 in the cap. In row0 Q's near tag is a+b, hence long; in row4 its second tag is δ, hence the first tag is long by contraction. In row5 its first tag N2 is the shared long one, and in row9 its second tag N3 is shared long, so its first is long by the same contraction. Thus all six other measured squares are greater than .51. Equality or a short incidence gives an equivalence relation, since two short lengths sum to less than every long length. The planar two-distance bound gives at most five points per class (exact certificate in the earlier same-anchor boundary proof). There are at most three classes: among four planar points there is an angle at least 90 degrees (by a convex quadrilateral, an interior point in a triangle, or collinearity), so if all its distances were greater than sqrt(.51) its diameter would exceed one by the cosine rule. This gives at most fifteen points.

### The third short label in row 8

Row 8 is P=(a,N1,N3,U), Q=(N1,N2,δ,U). Here require a<10^-4; terminal contraction at Q gives ε=U−δ<a. There are three short labels a,N1,N2: PA0=ℓ_a, N1=PA1<=2ℓ_a, and N2=QA2<=3ℓ_a via QA3=N1. Every other measured square is above .51, as PA2>=ℓ_(a+b)−ℓ_a>.95 and all non-a old lengths are long.

For their relative squares use O=0,A0=1, Q=1−exp(−iβ), 0<β<U, and Q0=exp(iU)=1−exp(−iU). Set t=U−β. The familiar rotor holds because QP=QA0=1 and P is below the first ray:
    P−A0=−i ℓ_a exp(−i(β+a/2)).
The opposite rotor sign would give positive imaginary part. Also
    ℓ_t=|Q−Q0|<=QA3+|A3−Q0|<=2ℓ_a+ℓ_ε<=3a,
so t<3.2a. The unit PA3 gives
    1−S_δ=S_a+2ℓ_δ ℓ_a cos(β+(a+δ)/2) < 10a²,
using |β+(a+δ)/2−π/2|<4.2a and ℓ_δ<1. Since the derivative of S_δ on this short interval up to U is >1.72, we obtain ε<6a².

Furthermore N1²/S_a=2+2cos(β+a) lies in [2.99936,3.00064], so N1/ℓ_a lies in [1.731,1.733]. Write Q−A3=(Q−Q0)+(Q0−A3). The latter displacement has norm divided by ℓ_a less than .00061. The former, of norm ℓ_t, has norm divided by ℓ_a between 1.73039 and 1.73361. Its angle with A3−A2 has cosine in [.4997,.5003]: their direction difference is π+δ−a/2+(β+U)/2, within .0003 of 5π/3. Dot-product expansion of
    N2²=|(Q−A3)+(A3−A2)|²
now bounds N2²/S_a in [5.71,5.75]. The exact normalized short squared bands are therefore 1, [2.99,3.01], [5.71,5.75]. The directed doubled four-point Gram check admits 66 local quadruple assignments; extending all compatible edge labels gives prefix counts 10,12,6,0 through order six. Hence there are at most five points within any short class. There are at most three primary classes from the long-square bound, so at most fifteen points.

## 3. Regular-pentagon terminal band

Some retained phases near merging old tags are instead certified to have only the old a short (<.01 squared), with all seven other measured squares in [.372,.392] or [.990,1.010]. The equivalence classes are equilateral of at most three points, and the two-band Gram check admits 25 local quadruple assignments and prefix counts 4,7,9,0 through order six. Thus at most five classes and fifteen points overall. No assumption that the limiting pentagon itself is an exact support is made. All these Gram tables test the determinant of the doubled Gram matrix for four points by integer intervals, then check all newly completed quadruples while extending the finite label pattern (the initial triangle's labels can be sorted by relabeling).

## Replay and scope

Run the standalone Node verifier against its receipt. It regenerates the exact 42-row cohort and the six rows with no small a/δ phase, then certifies all 42 directed covers including hard boundaries. The code refuses any unresolved work or depth limit. Some terminal size guards use seventeen points, so this is not a claim that all seven-point 2+2 supports are impossible. The [1+2 full-palette double-contact distribution](../d4-symmetric-long-middle-disjoint-three-one-plus-two/README.md) and other contact flags belong to separate packets. See the [combined no-five-cycle corollary](no-diameter-five-cycle.md).
