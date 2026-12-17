# Independent audit: product isoperimetry under a Cheeger bound

**December 17, 2026. PASS, with the stated hypotheses.** I reviewed
the complete 40,179-byte manuscript whose SHA-256 is
`811056458976342601538e29947d4ed47abb0a96895171426fcbaf6338f5e502`.
This is an internal mathematical audit, not external peer review
or a formal proof. I found no material gap. Here are my checks of
the points most likely to affect the scope.

## 1. Constraint and tiny weights

For a positive labeled partition, the annihilator of the interior
volume derivative consists exactly of the constants: an annihilating
linear combination of the indicators has zero distributional
gradient and the interior is connected. A choice of \(r-1\) fields
remains nonsingular for nearby mean indicator vectors by continuity
in \(L^1\). Their composed Jacobian has uniform bounded derivatives
on a small parameter ball. The inverse function theorem gives
exact correction and quantitative bounds, without regularity of
the sets being moved. Surface Jacobians bound all the relative
perimeters and the *same* diffeomorphism multiplies each
disagreement volume by at most \(1+O(|a|)\), so its square has
the same order of relative error. Formula (4) follows by integrating
along the flow before passage to strict BV approximation. Only
compactly supported variation measures enter. Smooth walls cause
no boundary variation. For dimension one the jump count gives
the required mixture estimate independently.

In the contradiction for (6), the weighted objective is first
minimized at each fixed target and fixed finite list of positive
weights. Thus a tiny weight does not compromise existence, even
though the initial individual perimeter bounds need not be uniform.
I obtain \(AD\le C\bar d\le C\sqrt D\) and \(D>0\) from strict
violation and (5). The anchor has weight at least \(1/r\), giving
\(P_1=I(x)+O(A^{-1})\). Replacing member \(i>1\) by that anchor
removes exactly \(\lambda_i(P_i+A d_i^2-P_1)\) from the
objective. The replacement has bounded objective and changes
the mean target by \(O(\lambda_i d_i)\). The common correction
therefore costs \(O(\lambda_i d_i)\), including its effect on
the weighted penalty with coefficient \(A\). Dividing by the
actual positive weight, then applying (5), yields
\((A d_i)^2\le C(A d_i+1)\), not a bound deteriorating with
\(\lambda_i^{-1}\). This establishes (7) for the whole finite
family. Local lower semicontinuity and convergence of the total
perimeters identify all interior mass limits; there is no concealed
loss at a free wall.

## 2. First variations and the local regularity input

For a variation of a nonanchor, the penalty increase is bounded by
\(A\lambda_i(2d_i e+e^2)\) with \(e\) the displacement in measure.
For the anchor replace \(\lambda_i d_i\) in the linear term by
\(\bar d\); the loss on dividing by its own weight is at most a
factor \(r\). The common mean correction has cost \(O(\lambda_i e)\)
as above, since the objective after the first variation is bounded
as the time tends to zero at fixed \(A\). The quadratic-in-\(e\)
term divided by time vanishes in that order of limits. Both flow
signs and (4) thus give the uniform first-variation bound (8),
with no differentiability of the disagreement penalty required.

I checked the exact hypotheses of
[De Philippis, Gasparetto and Schulze, (2.1) and Theorem 2.1](https://arxiv.org/pdf/2306.02490v3#page=3).
The relative interface is a multiplicity-one rectifiable measure
of density one a.e.; (8) is the \(L^\infty\) mean-curvature
bound in their formulation. In a smooth local isometric embedding
the correction for the ambient normal part of a test field is
controlled by the bounded second fundamental form times its size,
not by its derivatives. The embedded estimate is on interior
balls, with no truncation edge in the tested region. At a
density-one limiting point a continuity radius supplies both
the required mass ratio and the small rescaled curvature.
Weak convergence supplies support points of all approximants
approaching that center; squeezing the moving balls gives the
same bound with the available margin. The theorem does not
require a priori regularity of these centers. Uniform graph
bounds, subsequences of the rotations and \(C^1\) compactness
on smaller neighborhoods give common coordinates. In the
graph convergence step the mass limit identifies the sheet:
every approximating sheet is multiplicity one, and the
limiting minimizer also obeys the interior variation estimate.

The limiting adjacency graph is connected since otherwise
a proper positive-volume union of graph components has zero
interior perimeter. Only finitely many density-one points
on the tree edges are required. In a small graph box each
side is connected and has zero perimeter in its interior;
its constant label agrees with the limiting one by convergence
in measure. The two labels differ, as the chosen interface
has nonzero measure. No statement about regularity at other
points, including possible singular junctions, is needed.

## 3. Simultaneous smoothing and exact repair

Flattening the volume form in the vertical variable is legitimate
by strict positivity of its smooth density. The interpolation
toward the weighted mean graph preserves the weighted volumes
column by column, and every disagreement with member 1 weakly
decreases. Consequently minimality requires weighted perimeter
not to decrease. No top, bottom or lateral mismatch is introduced
because of the margin and the compact support.

I rederived (11). On the bounded original segments the Hessian
bound is \(c|\delta p|^2-C|\delta z|^2\) by uniform positive
definiteness in the slope variables and absorption of mixed
terms. The two weighted convexity estimates combine with
factor \(\chi+\chi(1-\chi)\), between \(\chi\) and \(2\chi\).
The remaining slope increment \(-w_i\nabla\chi\) may be large;
the upper bound on \(F_{pp}\) for **all** slopes follows from
the norm formula and uniform ellipticity, with \(|(-p,1)|\ge1\).
The linear term cancels at the common gradient of the integrand
evaluated at the mean graph. Young's inequality on its residual
uses exactly \(|\nabla\chi|^2\le C\chi/(R-r')^2\).
This proves the stated cutoff inequality uniformly in the
weights. Cube Poincaré bounds the fluctuation term by a multiple
of \(\kappa^2 T(R)\) after division by the squared radius gap;
the squared averages are paid by (9). The radius sequence has
halving gaps, and the chosen coefficient times \(2^{b+2}\)
is strictly below one. Bounded slopes kill the terminal term.
Thus (10) holds.

The tree incidence inverse makes the final bump amplitudes
linear in \(x-v_i\), with weighted sum zero, weighted square
sum \(O(D)\), and maximum \(O(A^{-1})\). These are exact volume
transfers, not first-order corrections. By (9)–(10) the first
area derivative discrepancies have weighted square sum \(O(D)\).
Cauchy–Schwarz pays the mixed term; the common derivative term
cancels and Taylor remainders are \(O(D)\) in total. This
contradicts strict violation for the extracted sequence. Constants
selected after subsequence extraction suffice in this contradiction
argument; no global regularity, a uniform atlas over all minimizers
in advance, or effective threshold has been silently assumed.

## 4. Support, pressures and fiber estimate

The anchored error is bounded by \(2(1+r)\) times the weighted
squared distance to an arbitrary reference. Minimizing the
linear objective in the weights at prescribed mean reduces a
finite mixture to at most \(r\) nonzero weights, since total
mass is already fixed by the label equations. The resulting
finite bounded convex envelope has a relative supporting slope
at each interior target. Testing on a relative ball gives
uniform boundedness on a compact positive set, and the bound
extends to boundary arguments by a segment. This proves (2).
Two-sided flow comparison at a minimizer and surjectivity
identify its unique zero-sum pressure. The corrected families
have quadratic area remainders bounded by their original
perimeters times the smooth Jacobian bounds. Applying (2) to a
correction of the other minimizer and choosing its volume change
of size \(d_0\) parallel to the pressure difference gives (3).
Nothing here asserts a single pressure at a tie of different
partitions.

For the normalized fiber measure, subtracting \(1/2\) from
the coefficients in the derivative of \(w\) accounts for
the factor \(1/2\) in the interface measure. Fiber slicing
and Cheeger give \(\mathbb Ew\le2\nu(Y)/h\). For a median
the initial charge is at most \(4\mathcal R/h\) by convexity,
Jensen and the Lipschitz bound on the singular part. Applying
Cheeger to the positive part above the median, the BV chain
rule and the displayed Young inequality give
\((h-1)\mathbb E\Phi(w)\le5\mathcal R\).
Averaging the triangle inequality through a third slice and
using \(\Phi(2a)\le4\Phi(a)\) proves (13), including its
constant 20. The two absolute normal components give (14)
without discarding singular changes. For \(S\le M\) the
minimal increment at \(\max(0,S)\) is bounded below by
\(\Phi(g)/M\), by rationalizing at \(M\ge1\). The supporting
slope is integrated out before averaging in the reference,
so there is no measurability premise on slope choices. This
proves (1) with a strictly positive coefficient for sufficiently
large \(h\). Vanishing of the fiber variation and connectedness
give exactly the product equality cases.

## 5. Scope and sources

* In §8 the cut competitor has exactly the indicated fractions
  and normalized cost at most \(r(1-\theta)+LC\theta<r\),
  also when \(\theta=1/2\) and the first interval disappears.
  This proves necessity for the **universal** property, not
  for every given base separately.
* In §9 a bounded perimeter-to-volume ratio along tiny
  normalized volumes would force all levels in \([1/4,3/4]\)
  of the projected fractions to have volume \(w_j+o(w_j)\)
  uniformly. Coarea and the relative small-volume bound on
  the fixed component contradict \(O(w_j)\), also in dimension
  one. Inactive-label mergers save more than any fixed multiple
  of their volume for large indices. The fixed limiting table
  balances each connected active-support block. The spanning-tree
  repair stays positive on that support and changes the sum of
  base minima by \(O(w)\) using the connected theorem and
  interior Lipschitz bounds. A compact manifold has finitely
  many components. This yields the asserted fixed-vector extension,
  not uniformity across support changes.
* Interior slicing and BV compactness apply with relative
  perimeter; product corners carry no charged wall term.
  A disconnected shrinking factor is not covered. The homothetic
  claim matches [Morgan, Conjecture 3.13 and reference H](https://arxiv.org/pdf/math/0404357v3#page=12)
  with the connected shrinking-factor convention.
  [Vernadakis, Theorem 4.2](https://arxiv.org/pdf/2512.09490v1#page=12)
  does impose the stated smoothness hypothesis on unscaled
  isoperimetric boundaries. I found no conflicting newer general
  theorem in a focused literature screen; this does not establish
  historical priority.
* The scaling in §10 gives \(\lambda^{-n}\) after multiplication
  by the rescaled fiber volume. I also checked the implication
  from the cited [rectangular-base estimate (9) and its averaging step](https://github.com/blakestone-x/math/blob/7e05888cb8f8d4733f7b7682198875948011617b/Square-Partitions/thin-flat-products-all-phases-and-exact-slab-law-3481/theorem.md).
  The two constants there are \(3+A\) for the slice support
  and \(4A\) for the expected error; replacing that paper's
  short-flat-factor estimate by (13) indeed gives uniformity
  in the long period. This last implication takes the rectangular
  estimate as a prior theorem and is not an independent audit
  of that paper's entire phase classification.
