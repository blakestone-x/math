
# The last singleton eight-chord rank-two angular family

**Theorem.** Any planar set containing the displayed six-anchor template and using its eight old distances has at most ten points off the anchor circle. This is not asserted sharp.

The anchor set `{1,u,tu,t²u,tu²,t²u²}` becomes `{1,t,t⁻¹,v,v⁻¹,v/t}` after rotating by (tu)⁻¹, with v=tu. This note considers configurations where the six anchors realize all eight available distances.

Write t=(A,B), v=(C,D) in Cartesian coordinates. Both have norm one, B,D≠0, and t and v are not equal up to inversion, by anchor distinctness. Define r=(1−C)/(1−A)>0 and s=D/B. Swapping t,v is realized by reflecting the whole configuration (the first five anchors are preserved and v/t is sent to t/v), so it suffices to consider r<1. At r=1 the equality C=A would give D=±B and a duplicate anchor. Unit norm gives

    M=s²−r²,     A=(2r−r²−s²)/M,     C=1−r+rA.
    1−A=2(s²−r)/M,     1+A=2r(1−r)/M.

The case M=0 forces r=1, which is forbidden. For 0<r<1, one has M>0 and s²>r because both 1±A are positive. Write α=s²−r, β=r(1−r), W=M², A₀=MA and C₀=MC. Divide every squared distance by the positive common scale 2(1−A). The eight old scaled colors are

    1,  2(1+A),  r,  2s²(1+A),
    1+Ar−s(1+A),  1+Ar+s(1+A),
    r+2(1+A)(C−sA),  1+2(1+A)s(sA−C).

They respectively include the 1–t chord, the t–t⁻¹ chord, the 1–v chord, the v–v⁻¹ chord, the two t-v sign choices, and the remaining edges from v/t. Use W as a common denominator and call their polynomial numerators v₀,…,v₇.

Pin an outsider at the anchors 1,t,t⁻¹ with old indices i,j,k. Set E=v_j+v_k−2v_i and F=v_k−v_j. The Cartesian coordinates (x,y) of the point are (x=E/(2W)) and (y=(1-A)F/(2BW)), by subtracting the squared-radius equations. The first absolute radius and the nonunit-norm test are, respectively,

    G = 16 αβ v_i M − β(E−2W)² − α F² = 0,
    U = β E² + α F² − 4 β W² ≠ 0.

For the three remaining anchors v,v⁻¹,v/t the exact old-label guards are the following equations, with an independently chosen old label l in each:

    2(v_i−v_l)+rE−sF=0,
    2(v_i−v_l)+rE+sF=0,
    2M(v_i−v_l)+[(1−s)M+A₀(r−s)]E−(A₀s−C₀)F=0.

These follow from elementary coordinate subtraction; in the third equation the extra anchor has coordinates (AC+BD,AD−BC). The center is separately possible only if an old color equals the scaled squared radius (1/(2(1-A))). A pin with E=F=0 is identically central and can be skipped. No actual outside radius is allowed to be new, because the anchors already use all eight distances.

For each 3-pin label assignment, the projection and lifting follow the earlier exact real-coordinate resultants: factor the nonzero first radius equation G, or one nonidentical guard row if G vanishes identically, then remove forced degeneracies and unit norm. Select a least-degree remaining guard having no identity along a surviving irreducible factor f. Record the projection resultants of f with all eligible factors of that guard's alternative polynomials (or use f itself if independent of s). Retain only irreducible projected r-factors admitting a real root in (0,1). Every physical parameter appears on one recorded projection branch. Successive exact checking in the field Q[r]/h uses gcd/lcm in s for every remaining guard, groups by the pair of irreducible factors, and discards forced coincidences or unit radius. Each distinct pin contributes at most one point; the grouped support is a conservative upper bound even for nonphysical residual fibers.

## Complete filtered count

The 512 possible pins give 12 formally central or unit profiles, and 500 remaining profiles. The exact curve check gives no continuous noncentral curve. The projection collects 2,155 distinct irreducible r-factors. For 2,132 of them, at most nine distinct pin assignments appear in the projected ledger, so there are at most nine noncentral outsiders on each of those fibers. This is an upper bound already, without any need to check pair distances or isolate the second parameter. Every one of the remaining 23 r-factors is fully lifted, checking the complete s-fiber exactly. They produce just one finite fiber supporting one noncentral pin, before any additional physical tests, so this high-support branch has at most two outsiders even with the center. Consequently the overall off-circle upper bound is ten. This count does not assert that low-support candidates coexist or the upper bound is attained.

The exact replay command is

    python verify_six_circle_rank_two_last_singleton_geometry.py

with standard SymPy. The assertions check all projected/high-support counts, the exact lifted count, and the global bound. No floating-point geometry is used.

## Relation to the six-circle rank-two branch

The result closes the last of the four eight-old rank-two angular templates from the [angular classification](https://github.com/blakestone-x/math/blob/316cf66a341f6fe347c2d86bebc6e3868bed7f63/notes/Fathom-proof-batch-2026-12-08-52utc.md); the other three templates already have smaller exact bounds. A 17-point #132 counterexample has no seven concyclic points by the prior complete result. Thus a six-anchor circle in such a counterexample would require eleven off-circle points, impossible in all rank-two eight-old templates. The two rank-two seven-old templates and rank≤1 six-circle templates are not excluded by this argument.
