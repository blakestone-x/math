
# Exact trace chart for the four-plus-two angular row family (complete)

**Theorem (exact; sharp).** If the six anchors `{1,t,u,tu,t²u,t³u}` realize eight distances, a planar set determining at most eight distances and containing these anchors has at most two points off their circle. The bound is attained in a torsion specialization. If the two steps are multiplicatively independent modulo torsion, the [sharp bound is one](six-circle-four-two-rank-scope.md).

This note concerns only the rank-two singleton eight-chord family of six anchors `{1,t,u,tu,t²u,t³u}`, not the other three singleton masks or the earlier rectangle. Every anchor lies on the unit circle; write (a=t+t^{-1}, b=u+u^{-1}, c=tu+(tu)^{-1}). The trace relation is

    a²+b²+c²−abc=4.

Since the anchors are distinct, (-2<a<2) and b≠2 (u≠1). Set q=(c−a)/(b−2). Then, with D=1+q²−aq>0,

    b=(2D+a²−4)/D,     c=(aD+q(a²−4))/D.

Indeed substituting b=2+h,c=a+qh in the trace relation gives h(4−a²)+D h²=0, and h≠0. Use D as common denominator for the eight old squared colors. Their traces are (a,a²−2,a³−3a,ab−c,b,c,ac−b,(a²−1)c−ab). Subtract each from 2. The resulting old-color numerators are polynomials in a,q, each of degree at most two in q.

Use the three consecutive anchors (p_0=u,p_1=tu,p_2=t²u) to pin an outside candidate w. Set J=2−a, K=4−a² and H=KJ². If (v_i,v_j,v_k) are the three chosen old squared-radius numerators, form

    h0=JD+v_i−v_j,         h1=KD+v_i−v_k
    P=2Kh0−Kh1,           R=2Jh1−Kh0
    G=h0P+h1R−2HDv_i,     U=Hv_i−JP−KR.

The doubled Gram matrix of the two difference vectors has rows `(2J, K)` and `(K, 2K)`, so its determinant is `H > 0`. The coefficients of `w−p₀` in this basis are `P/(HD)` and `R/(HD)`. The first absolute squared radius requires `G=0`. The two differences have doubled inner products `−J` and `−K` with `p₀`, so `U≠0` is exactly the condition that `w` is off the circle.

The fourth row anchor (t³u) gives a particularly low-degree additional guard: for its old radius numerator v_l,

    v_l = v_i+(a+1)(v_k−v_j).

This follows directly from (p_3=(a+1)p_2−(a+1)p_1+p_0) and the fact that all four anchor norms equal one. For each of the other two anchors having old squared distance numerators E0,E1,E2 to p0,p1,p2, the possible extra old radius v_l imposes

    HD(v_i+E0−v_l)−P(JD+E0−E1)−R(KD+E0−E2)=0.

For the lower anchors (1,t) their triples (E0,E1,E2) have palette indices (4,5,6) and (3,4,5) in the ordering displayed above, with indices based at zero.

Enumerate all 512 pins. Factor G if nonzero; if G is formally zero choose an unpinned anchor whose eight comparison polynomials are nonzero and factor those alternatives instead. Any viable special parameter must lie on one of the retained characteristic-zero irreducible factors. Strip factors forcing unit norm or a forbidden denominator or old-color coincidence. A continuous factor survives only when one comparison for each remaining anchor vanishes identically on the factor. In this chart all such continuous factors are central: unique pin (i=j=k) with (v_i=D) on the factor. Three circle-centered squared radii of 1 force exactly the origin by uniqueness of the three-anchor pin. No noncentral continuum is claimed even on complex parameter charts.

For each other factor f, choose the least-total-degree remaining radius guard having no identity on f. Factor each of its eight alternatives, and take its resultant with f eliminating q. The resultants are nonzero if f depends on q because the chosen alternative never contains f; otherwise zero of f already gives a polynomial only in a. Retain irreducible a-projections having some root in ((-2,2)), and for each specialize in the exact number field `Q[a]/(h)`. A gcd for each alternative and lcm across that guard's alternatives impose the full remaining radii in q. Factor the resulting polynomial in q and reject forced unit norm, color coincidence, or the center. No floating-point root tests are used; retaining nonphysical q-roots only makes the upper estimate conservative.

Group noncentral pins by their pair of irreducible parameter factors (h,g). Any actual physical (a,q) determines a unique such pair, so its compatible pins are counted together. Three-anchor pinning is injective because their three squared radii fix a unique planar point. Finally allow the center separately.

## Completed exact counts and sharp witness

The exact scan has 8 identically unit profiles and 504 remaining pins. Its eight continuous factors are central only, with exactly one repeated-label pin each and the label equal to 1. There are 19 finite noncentral fibers and each supports at most one distinct pin, even before physical q tests. Thus at most one noncentral point plus the center can lie off the circle.

For sharpness take (a=1, q=sqrt2-1), so (q²+2q-1=0). Take (t=(1+isqrt3)/2); use the displayed trace chart for b,c and set

    u=b/2+i(b/2−c)/√3.

The trace relation at a=1 shows |u|=1 and (tu+(tu)^{-1}=c). The old chord labels are all nonzero and distinct, checked in the quadratic q field. In the zero-based old color ordering above, the pin (7,0,5) gives an off-circle, noncentral point w by the displayed Gram formula. The remaining three radius labels (fourth upper, lower 1, lower t) are (3,3,5), checked modulo q²+2q−1. The exact unit-norm test is nonzero. The old color at index 0 is 1, so the center also attaches; its squared distance to w equals old color 6. These eight points therefore still use just the eight old distances.

Exact complete replay with standard SymPy:

    python verify_six_circle_rank_two_four_two_geometry.py

The exact projection run exited zero, and the separate exact witness check verified all old-chord and additional-pair equalities. The hardened replay asserts the support counts, the center-only character of all continuous factors, and the quadratic witness.
