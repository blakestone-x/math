# 2333 independent nonauthor audit: PASS

Reviewer: left_0652. I previously audited 2327, and independently observed
a different minimum-graph shortcut in that predecessor's n=19 setting.
No contribution to this packet's common-turn ten-label or general-band
results. No held theorem used. The manuscript uses (L+7/2)theta<pi,
not merely (L+3)theta<pi. I verified the former as printed.

Exact author hashes, sorted-payload SHA-256, and byte-identical cold replay:

{'theorem.md': 'ff1c0559d768b9cb08d10f59c85d57c7d4628fb55731ca9634515c17f8ceff07', 'verify.py': 'b750e80c1f9c7cac432970da2d8d75da371bdff8f6260caf419e837cd4947177', 'replay.txt': '1dae5330c05e89c30bafc12bccef18fb138e2a4017a5ad1e91d25d7a13634e61'}
10571f59ee7066dbd698c942cb582b3ac12075613efc4dc0f68d2de20c966f9e
short_witness_choices 7 short_exact_samples 238
long_exact_samples 196 max_sample_loss 0
cross_band_sign_brackets 6
odd_integral_slot_cases 5546
count_endpoints 1000


* Every chain endpoint is exposed by its mate disk. In four successive
sites disjoint diameters cross; relative to the middle edge the two
other sites therefore have the same strict side, giving a single signed
turn. Direct rotation gives the chord formulas, z²=D(D−1) and
cos(theta)=(D+1)/(2D), without a winding assumption. The second
bisector solution exceeds D. For the allowed witness the scale gamma
is positive (>3/4); gamma D²=1−t² follows from the mixed unit chord.
Thus these witnesses are distinct both from the chain and each other.
* For sigma=D−1, t² < 4sigma²/3 < gamma² D sigma and
(1−gamma) z²=2 sigma t cos(phi)>t². This orders C,M,s strictly
for s≥z. Expanding the fifth chord gives 1−2sigma+sigma²/D and
D²(gamma−s5)=2sigma²+sigma³−t²>0. Since 4z²<9/16 and
4 gamma cos²(theta)>1, the fourth chord and mixed fourth are in
the required interval. The mixed third exceeds C1 by (1+gamma)t²
in squared distance and is strictly below one by gamma(D²−1).
The ten entries are actually attained: at L=7 deleting one of five
interior indices cannot delete either both extreme indices or both
pairs in any of the three displayed disjoint matchings. At L=6
the four interior indices already give all the separations used.
* An independent component gives a projective forbidden interval of
length 4 alpha by exchanging heads, with alpha=acos(1/D)>theta.
Consecutive edge directions cannot cross this omission; their actual
spread is (L−2)theta. At L≥6 we get alpha+theta≤pi/4. At 28/25
the cosine of this sum is (1325−sqrt(159·327))/1568<.7, and the sum
increases with D. Finally sin(alpha/2)=sqrt(2) sin(theta/2) and sinc
strictly decreases, proving alpha>sqrt(2) theta and hence the printed
strict angle budget including equality in the head bound.
* The angle range is [2phi,pi/2−3phi], with the even upper endpoint
strictly below pi/2−4.5phi and the odd lower endpoint above 4.5phi.
The ratio for a 2phi gap increases to cos(5phi)/cos(3phi)=s5<gamma.
The exceptional C1 lies inside the j=3 band but is distinct from
all its values. For even j the comparison follows by integrating
sin u on [4.5phi,5phi] and [phi,3phi] as stated: cos(5phi)>5/8 and
3phi<pi/6 give the strict factors 1+4phi² in opposite directions.
Indices 2 through floor(L/2)+1 thus give disjoint complete bands
for L≥7 and the short count works at L=6.
* Full raw count (L−2)+(L−3)+(L−4)−1+2=3L−8. In odd resonance Q,
a collision requires the sum exactly Q, same list. Reflection folds
each range 2..J precisely to 2..min(J,(Q−1)/2), never to 0 or 1.
Otherwise each of at most two odd sums fixes angular difference
d>0 and the larger parity. A collision requires sin x/sin(x+d)
≥gamma, one interval by differentiation. There the derivative ratio
is gamma^(i−j) sin(x+d)cos(x+d)/(sin x cos x)<1, for i>j.
Only three such pairs; at most six losses, with multiplicities safely
overcounted. The two sign-bracket examples preserve angle order by
monotonicity throughout and give separate roots, not simultaneous ones.
* Supporting projection counts at most 2N oriented diameters. The
pair budget difference is convex in N and at most 1 up to N=2b+4,
whereas the chain contributes at least 5 diameter pairs. Substitution
gives 24, 6h+6, and 6L−24 as claimed. For fixed L the small-turn
construction works by strict cross-distance continuity and distinct
radii. These are sufficient conditions, not general #132 closure.

Independent stress below uses signed direct edge recurrence (not the
author Chebyshev routine), a 112-bit dyadic enclosure from mixed unit
chords, and cycle residues rather than band formulas for odd Q.
It is corroborative only.
