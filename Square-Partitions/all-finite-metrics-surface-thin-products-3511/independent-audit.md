# Independent mathematical audit: thin products for every finite metric on a surface

**2026-12-17. Verdict: PASS for both theorems as written.**
Reviewed exact manuscript SHA-256
`223fdf207e15c111c095ded805a3dce6edf88d86fca52474e07c84962dfe1ac7`.
This is internal mathematical checking, not external peer review,
a formal proof or a priority finding.

## Scope and inputs

The base is a smooth compact connected surface, possibly with wall
and with no global orientation requirement. The metric on the labels
is finite, symmetric, positive off the diagonal and satisfies the
weak triangles. Its entire spatial dependence is a *common* positive
factor. All volumes tested for the conclusions range in a compact
positive family. I also checked [the pinned weighted comparison](https://github.com/blakestone-x/math/blob/651fa1307336084c7b256011bc2e3cf58eb34065/Square-Partitions/weighted-warped-product-isoperimetry-3491/theorem.md),
§§1, 2.1, 4.2 and 5 (SHA-256
`8cc4b81e0641dd8e6d7fbe0be38c025962366ce6ec92a09a4084ed8d250e0b6e`).
Its direct-contact assumption was not used for the steps imported
here. Interior isothermal charts require no wall or global theorem:
for example, in a small rescaled normal disk the harmonic function
with first-coordinate boundary data converges in interior first
derivatives to that coordinate as the coefficients tend smoothly to
the Euclidean ones, by interior elliptic estimates. Its differential
is nonzero near the center; its rotated differential is closed, so a
local primitive gives the other coordinate with equal length and
orthogonal gradient. This recovers the only local chart input from
the classical isothermal-coordinate theorem.

## Independent checks

1. **Base compactness and constants.** On an old interface \(b,c\)
the variation tested using label \(a\) has density proportional to
\(|\delta_{ab}-\delta_{ac}|\), bounded by \(\delta_{bc}\) and equal
for \(a=b\). Splitting the limiting variation by disjoint pairwise
interfaces therefore has the required inequality direction. Interior
divergences separate the volume tangent space even at a wetting
limit, by testing the distributional gradient of the corresponding
piecewise-constant function. The compactness used for common
corrections is compactness in measure, not a uniform regular patch
claim. In particular the original smooth basis fields and correction
neighborhoods may be fixed on a finite cover of the limiting family.

2. **Finite changes with tiny weights.** For \(u=As/M\), the penalty
in units \(M^2/A\) is \(u^2\) up to 1 and \(2u-1\) thereafter. It
dominates \(u-1/4\); its ratio to \(u^2\) decreases above 1 and its
slope is at most 2. First take any fixed \(M>C_0\).
The mean displacement is \(O_M(1/A)\); the lower profile estimate
on other members and \(\lambda_1\ge 1/r\) squeeze the anchor to
minimal cost. Thus the limiting family for mean correction is
independent of \(M\). If a replacement lowers the objective, its
cost *including the penalty* is already uniformly bounded. Common
correction multiplies disagreement by at most \(1+O(e)\) where
\(e\) is the weighted displacement, so multiplies each penalty by
at most \(1+O(e)\) with constant independent of \(M,A\). This proves
(6) with the stated order of quantifiers. In anchor substitution
the weighted displacement is \(\lambda_i d_i\le \bar d\). Division by
\(\lambda_i\) loses nothing; (3) and (5) give the independent \(C_3\).
Now choosing fixed \(M>C_3+C_0+1\) forces every \(Ad_i\) bounded.
On this bounded range the penalty controls \(A d_i^2\) even above
the knee. A general one-member change costs at most \(2M\) times
its weighted displacement in penalty unless it is the anchor,
when the extra factor is at most \(r\). Larger displacements use
the individual cost bound. This gives (8) without a minimum
member-weight assumption.

3. **Perimeter discrepancy and support.** Swapping inside each good
level in both directions bounds the absolute scalar discrepancy by
volume disagreement and the seam cost; the seam need only cover
the disagreement set, since almost every level misses all old
perimeter charges and the traces equal the bulk values there by
coarea. Layer cake gives the supremum-norm term of (9), coarea
the gradient term. The same argument applies to negative levels.
Filling a ball by any one label uses \(w'(t)\) for its disagreeing
seam; the perimeter of the discarded union in the plane is bounded
by this plus the interior cost times a chart constant. Planar
isoperimetry and \(w(t)\le\pi t^2\) yield
\((\sqrt w)'\ge c>0\) a.e. on small radii: \(w>0\) at a support
center. Thus the complement of the largest label and that label
itself both occupy positive fractions. Relative isoperimetry gives
linear lower density, hence (10) by the indicated packing, with no
binary or tangent-uniqueness assertion.

4. **Exact conformal strain.** I differentiated the recursion in §5:
\(\psi_j\chi_jg_j=\chi_jg_j\), so the only new error on the
closed set is \(-(\bar\partial\psi_j)u_j\). The tube area \(O(s_j)\)
bounds the Cauchy transform by \(O(\sqrt{s_j})\) times the input
supremum, splitting at \(\sqrt{s_j}\). On the derivative annulus
the kernel derivative of order \(k\) costs at most a constant times
\(b_j^{-1-k}\). With derivatives of \(\bar\partial\psi_j\)
the worst combined loss through order two is therefore
\(s_j b_j^{-4}\), not a negative power of \(s_j\). This yields
the product decay \(2^{-2j(j-1)}\) after reducing \(s_0'\).
For the whole correction the derivatives commute onto the smooth
compact input in convolution, costing at most \(s_j^{-2}\);
multiplication by \(\psi_j\) costs at most \(C b_j^{-2}\).
These exponential losses are summable against the product decay.
The limiting field is \(C^2\), supported a positive distance from
the disk boundary, uniformly close in value to the initial field,
and has *exactly* zero antiholomorphic derivative on the closed set.
No claim of holomorphic extension off that set is required.

5. **Flux and exact repairs.** The Cauchy–Riemann equations kill the
symmetric trace-free part of the metric derivative; the derivative
of the coordinate conformal factor is pure trace. The scalar
integrand in (13) is common to every label pair. Its Lipschitz norm
and that of the norm of the trace-free strain are uniformly bounded.
The latter norm has zero integral on the anchor, so (9) controls the
entire nonscalar term on other members. Gauss–Green bounds a volume
column's change under field replacement by the *value* error times
the bounded perimeter divided by minimum tension, regardless of
the derivative error. Hence invertibility and (15) are simultaneous.
Uniform \(C^2\) field bounds give the required quadratic \(C^1\)
flow remainders. The fixed-point ball in §7 realizes each correction
exactly; no mean-preserving assumption on the nonlinear times is
made. Summing the volume equations gives
\(B_1\sum_i\lambda_i t_i=O(\sum_i\lambda_i(d_i|t_i|+|t_i|^2))=O(D)\).
The same estimate controls the residual perimeter derivatives,
contradicting the lower penalty \(c_M A D\) when \(D>0\).
At \(D=0\) there was no strict violation.

6. **Consequences.** The volume columns fix the weight sum, so
extreme mixtures need at most \(r\) members. The resulting finite
convex infimum has bounded interior supporting slopes. In the
pinned fiber proof, subtracting \(1/2\) in the label coefficients,
then using the dual metric bound and minimum tension, gives the
variation estimate (17); the median and coarea estimates give
\((H_*-1)\mathbb E\Phi(w)\le5\mathcal R\), hence the claimed
factor 20 for two slices. The projected norm argument retains the
singular charge and is valid also for negative affine lower tests
by bounding the horizontal cost below by their positive part.
The slope vanishes on integration before averaging references.
Zero surplus forces a product by fiber connectedness. The warped
normalization is \(\epsilon^{\dim Y}|Y|\) for both measures.
Finally, for base minimizers, (15) and uniformly bounded inverses
give the pressure estimate as dual maps on the zero-sum space.
Opposite exact repairs at the two target volumes then give the
stated second estimate, including coincident volumes. No
uniqueness of pressure across distinct minimizers at a given
volume follows or is assumed.

I found no material gap. In particular, the proof does not need
a strict triangle, an unproved regularity assertion for wetting
contacts, or a uniform lower bound for the weights in a mixture.
