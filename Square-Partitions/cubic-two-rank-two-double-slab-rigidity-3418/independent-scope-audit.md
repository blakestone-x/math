# Independent delta audit: two rank-two filled pairs, enlarged volume range

**2026-12-17. Verdict: PASS** for the change from version 2
`19e840e38a2cabcb77b778968343bf7761786a55cf46d78356d4bd8ceaca1d8e`
to version 3
`fffc85a6a493f4093e6190adebeef58f1f02e99f201f62c065f025c63ab0925a`.
This is an internal mathematical delta review, not a second standalone
audit of every unchanged calculation, formal verification or external
peer review.

I compared the exact texts. The mathematical change is the weaker
volume hypothesis and the replacement of the argument excluding
nonunit covolumes. The previous scalar cubic comparison is no longer
needed. The analytic lens argument and its rectangular enlargement
are unchanged.

1. The common normal follows from the disjointly supported closed
   representatives: independent constant covectors on a three-torus
   would have nonzero product on some coordinate two-torus. For either
   ordering \(i,j\), the support of \(\alpha_j\) is compactly inside
   \(U_i\). Choosing one lift per component preserves the integral of
   its wedge with the constant unit plane-area form, since the lift
   projects once on that support. Extension by zero is therefore
   legitimate and the integral is nonzero by the common normal.
   Along the perpendicular lines in the cover the integrals are
   constant by Stokes and compact support. Each such line meets
   the lifted interior, while both ends are empty. This gives the two
   bounds \(P_A\ge2\operatorname{covol}K_A\) and
   \(P_B\ge2\operatorname{covol}K_B\) simultaneously. The two covers
   need not agree; these are inequalities for perimeters back on
   the original torus.

2. I checked the endpoint use of the unchanged plateau against
   [Deng–Li–Liu, Theorem 1.2](https://arxiv.org/pdf/2610.08644v3).
   With the two short periods \(1/\sqrt2\) the physical smaller volume
   is \(\min(q,1-q)/2\). Three half-period cuts and the relative
   formula give a cylinder term at least 1 at and above
   \(q_{\min}=1/(\sqrt2\pi)\), and the ball term reaches 1 earlier,
   at \(1/(3\sqrt\pi)\). The slab term is 1. At equality of the
   anisotropic price the cofactor comparison is strict away from
   axial normals, including when the scalar prices tie. This does
   not assume a full-torus characterization from one octant.

3. Apply that plateau in any coordinate direction to the third
   chamber first. Since \(h_K\le1\), one has \(P_E\ge1\), with no
   assumption on the other two masses beyond positivity. If the
   common primitive integer normal is oblique, both rank-two
   covolumes are at least \(\sqrt2\), since each integer cross
   product is a nonzero integer multiple of the primitive normal.
   Thus the half-sum of the three perimeters is at least
   \(2\sqrt2+1/2>3\). For a coordinate normal, an index at least
   two on either side gives at least \((4+2+1)/2>3\). Both
   contradict the universal three-slab competitor.

4. With that coordinate normal the two cohomology classes give
   nonzero integrals on every parallel fiber, so both labels occur
   in positive length there. Variation of their half-difference
   costs at least 2. The remaining support inequality gives another
   1 from \(E\), now using the same coordinate direction. Equality
   forces \(E\) to be an axial slab and forces axial normals also
   on \(AB\); three positive one-dimensional labels at cost 3
   occupy exactly three consecutive intervals. The all-volumes
   quarter corollary and the indicated candidate fractions lie in
   the new range. This is a conditional winding-rank result, not
   an unconditional phase selection.
