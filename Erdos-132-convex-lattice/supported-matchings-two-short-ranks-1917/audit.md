# 1917 independent audit — PASS

Files general_132_persistent_2125/match8_v1:
theorem.md a93bdf77cae8589680b0fe4301d2a2a65b93982d0e05ba09925a73c4d856beae
verify.py 2bc06f914fd9052923f3a6ff6ff2def495e9dcfb040ea0137408af373b0504e1
replay.txt a9a7afbd40a50e3f83f2af20e2ff5b8e7a3b3d33112287209a7c222e988bb86b

The exact cold python3 -B verify.py output matched replay.txt.
I checked the short-chord inputs of 1910 and the matching dichotomy
1871/critical support 1894. The normal half-period and cross bounds
supply D≤sec(π/8) and m<1/2. A rich minimum forces the critical
identity, at least a+1 mixed minima at distinct B endpoints, hence
both ends of some diameter are used. In particular b≥9. The actual
second shortest d is ≤sqrt(2+sqrt(3)) m; a third distance between d
and 2m does not invalidate any step.

Inside B only consecutive m,m skips can give a short chord: if a
leg is at least d the convex quadratic gap is at least m²−2dm/5>0.
Total skip-turn equality would give a regular polygon of diameter
<4m<D−2m. Common active neighbors lie on one side pair by 1910.
For g≤2d its positive weight cannot coexist with positive opposite
weight since 4d²<p, so the sum of paid turns is at most π.

Re-derived the inward tilt estimate: from a horizontal side, ray
toward the mate has angle −π/2+α, a ray of elevation δ≥0 to an
upper neighbor needs α≥δ+asin((p+s²)/(2Ds)); their directed
difference cannot wrap to acute since it is <3π/2. A minimum leg
therefore precludes the upper half; two d legs do too if a second
neighbor is present, by the reflected circle separation or the
g≤m+d cut, with the q≤5/4 endpoint valid. Inward half-lens gives
strict distance <d between distinct common neighbors, forcing m.
A triangle would not fit the minimum cycle on b≥9. Thus L≤2,
and L=2 requires a minimum leg.

For T≥8 I reconstructed the coordinates in units of m. In the
perpendicular-bisector case the mate of the m,m end is on x=1/2
and opposite it, since it is unit to both common neighbors and
at D>1 from that end; the other active point is either ≤m away or
strictly between endpoint and mate. In the remaining case the
blocked normal direction has y−t_i coordinates
m(1+cos β,−sin β)+D u_i, with x<−.77 and absolute y<.29.
The positive x projection of v_y and |w_y−t_i|≤1 contradict
2v_y·(y−t_i)≥|y−t_i|². For the d,d second end the upper sign
violates exposure (angle difference <90°); the lower sign gives
unwrapped angle difference in (150°,195°), hence tilt >60°,
with g>d. For split minimum legs the simultaneous reflection
places the two normals antipodally only in the prohibited
opposite-side case; the admissible case has turn 2π/3−2β,
length (1+2 cos β)m>d.

Checked the formulas for every T. For T≤7 the uniform strict
cost >π/11 per weight gives W≤10. For T=8,9,10,11 the strict
costs >π/10,π/9,π/8,π/7 give W≤9,8,7,6, respectively.
The finite ledger's multiplicity cap of eight per tested type
does not truncate a feasible type: the lowest individual side
cost exceeds π/7. Thus T+W≤17 and 2b+17≤2n+1 suffice.
Scope is two shortest ranks for matchings of ≥4 edges with unit
support on every remaining site, not arbitrary isolated sites.
