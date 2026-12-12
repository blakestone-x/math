
# Off-circle attachments to the compact eight-chord rectangle family

**Theorem (exact computation).** If the six anchors `{±1,t,u,±tu}` realize eight distances, then any set containing them and determining at most eight distances has at most four points off their circle. Therefore this rank-two template cannot occur in a 17-point #132 counterexample with no seven concyclic points.

Consider the six anchors `{±1,t,u,±tu}` with t,u on the unit circle and exactly eight distinct chords. After a rotation (choosing a square root of tu) and axis reflections, the anchors are the four rectangle corners (±A,±B) and the two points (C,±D), with

    A²+B²=C²+D²=1,
    A,B,C,D>0.

The rectangle is nondegenerate, D cannot vanish because the last two anchors are distinct, and C cannot vanish because their squared chord 4D² would then coincide with the rectangle's squared diameter 4. These conditions allow the positive signs. Put r=C/A, s=D/B, M=r²−s², a=1−s², b=r²−1. Then

    A²=a/M,   B²=b/M,   C=rA,   D=sB.

Here M≠0: if r=s, normalization forces r=s=1 and duplicate anchors. In particular a,b≠0. The eight old squared radii have common denominator M and numerators

    4M, 4a, 4b, 4s²b, 2M±2(ra+sb), 2M±2(ra−sb).

The sign of M need not be positive; all calculations retain the common denominator rather than comparing signs of the numerators.

Pin a possible outsider (X,Y) by choosing its three old distances to (A,B), (−A,B), (A,−B), with numerators v_i,v_j,v_k. Put P=v_j−v_i and R=v_k−v_i. Then 4AX=P/M and 4BY=R/M, and the first squared radius consistency equation is

    G = 8ab(2M−v_j−v_k) + bP² + aR² = 0.

At a viable point 1+X²+Y²=(v_j+v_k)/(2M). Thus the four remaining expressions below are respectively determinants of nonunit norm and the necessary radius comparisons to the remaining three anchors:

    U = bP²+aR²−16Mab
    v_j+v_k−v_i−v_l
    v_j+v_k−rP+sR−2v_l
    v_j+v_k−rP−sR−2v_l.

For an outside point U≠0, and in each of the last three equations one old label l makes its expression zero. The center is handled separately. These equations avoid angular conjugation or choice of square roots in the algebraic check.

For each of the 8³ pins, factor the nonzero G. If G is identically zero, instead factor alternatives from one radius guard having no identically zero comparison (the checker verifies such a guard exists for a noncentral, nonunit pin). Discard an irreducible factor if it forces a forbidden denominator, a vanishing old color, an old-color coincidence, or unit norm. A factor with all nonzero coefficients of one strict sign is also impossible at r,s>0. On each remaining factor f, a radius guard is automatic if one of its comparison polynomials is identically zero modulo f. If every guard is automatic, this is a continuous possible parameter curve.

Otherwise choose a nonautomatic guard. For a factor f degenerate only in r, its allowed first coordinates are already algebraic roots. For each other f, factor that guard's alternatives and take their resultants with f after eliminating s. Distinct irreducible f,g with f dependent on s cannot have zero resultant; exact resultant roots in r therefore cover every isolated viable parameter. For each irreducible r factor h admitting a positive root, specialize over the field Q[r]/h, then apply gcds and their lcms with all remaining guard alternatives in the polynomial variable s. Factor the resulting s polynomial and discard any forced forbidden denominator, unit norm, or palette coincidence. Keep nonphysical s roots if uncertain; this only enlarges candidate counts. Group by the pair of irreducible factors (h,g), using normalized coefficients over the same field. Every physical (r,s) determines a unique such factor pair, so its distinct pin assignments are all counted together, and each pin determines at most one actual point.

The only continuous noncentral curve is s=2, with exactly one supported pin. The point is (C,0): the requirement D=2B makes its squared radius to either of the last two points equal to 4B², an old rectangle side. Its existence on some physical part of the curve is not needed for the upper bound. Count it once, and the center once, in addition to each finite support count when giving a conservative overall attachment capacity.

The exact completed run has 13 trivially central or identically unit pins, and treats the other 499 pins. It finds 160 finite fibers, 152 supporting one pin and eight supporting two. There is just the one continuous curve and one profile on it. Even allowing the curve profile and center in every finite fiber gives at most 2+1+1=4 off-circle points. This bound does not assert that all three contributions can be simultaneous or that four is attainable.

Replay with standard SymPy:

    python verify_six_circle_rank_two_rectangle_geometry.py

The source asserts the continuous factor/profile, the full finite-fiber support histogram and profile totals. The characteristic-zero run completed, including all projected-factor fibers; the conclusion does not depend on the earlier exploratory larger stereographic parameter search.
