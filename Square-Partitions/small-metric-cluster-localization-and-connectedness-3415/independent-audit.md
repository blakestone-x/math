# Independent proof audit: small clusters with metric surface tensions

**Date:** 2026-12-17. **Verdict:** PASS, internal mathematical review of
the supplied manuscript, SHA-256
`4c0b1ee25b7779c1cd95f92330b74762803053dec23849b381015f3c470e6dda`.
This is neither external peer review nor machine formalization.

## Localization and profile

* The field test for lower semicontinuity uses only the metric inequalities:
  \(|\sigma_{kj}-\sigma_{\ell j}|\le\sigma_{k\ell}\). On a compact patch
  of the \(ij\)-interface it realizes the prescribed \(ij\)-flux in the
  limit. Disjoint patches make the local construction simultaneous;
  individual interface measures need not converge.
* Joint restoration is valid even if deletion eliminates some labels.
  The average exterior mass furnishes a ball containing at least the
  total deficit, and interpolation in radius gives equality. Refilling
  the ball with its **previous** finite masses plus their deficits
  avoids any vacant-ball assumption. The sphere seam is paid. Linear
  restoration, by contrast, is used only at a fixed positive active
  vector or a fixed limiting template. The connected-open-set rank
  argument and bounded smooth-flow derivatives suffice for it.
* For a separated part, its relative boundary in the density ball is
  charged against exterior, even when the ball meets other separated
  parts. Deleting only this part pays at most the selected cut. The
  positive gap between the orders \(\varepsilon^\alpha\) and
  \(\varepsilon\) gives (3). For \(N\) simultaneous disjoint cuts
  at comparable radii, the saving scales as \(N\), restoration as
  \(N^\alpha\); thus the packing number in each dyadic class is
  uniformly bounded. The positive lower cutoff for the radii can
  depend on each minimizer, which is harmless in the geometric sum.
  The finite cover also contains the closed support. Splitting a
  disconnected compact set into two compact parts gives positive
  separation and, here, positive mass for each. Arbitrarily many
  such parts would permit entire-part deletion at cost gain
  \(c u^\alpha\) versus linear restoration \(O(u)\) at a fixed
  partition. This proves finiteness and justifies the subcollection
  version of the argument.
* Grouping intersecting covering balls gives pieces with genuine
  gaps; their enclosing radii have the required sum. Moving pieces
  does not glue an artificial seam. The expanding-flat-torus
  existence argument uses compact-manifold minimizers only and
  recovers bounded Euclidean competitors by sphere truncation and
  disjoint volume repairs. There is no presupposed Euclidean
  existence. In (4) the triangular Jacobian is exactly the volume
  density, and horizontal derivatives in the last row are
  \(O(s^2)\) since \(Dg=O(s)\). The map is strictly monotone on
  vertical intervals. This establishes (5) and the matching upper
  comparison, giving absolute error
  \(O(V^{(n-1)/n}V^{2/n})\) including at faces of the simplex.
  On flat manifolds the chosen moves are exact isometries on each
  piece. Packed limits and continuity at disappearing labels follow
  from bounded support, fixed-active-label repair and added balls.

## Connectedness

* In the exposed-point argument (7), the radial test gives
  \(sH'=D+O(s)\) with the positive sign shown. Bounded \(H\)
  therefore controls the integral of \(D\) against \(ds/s\).
  The axial test bounds the one-sided nonnegative moment by
  \(O(s)+O(\sqrt D)\), since \(-\phi'/t\) is bounded. On compact
  subsets of the occupied open half-ball the weight is strictly
  positive. Vanishing perimeter there forces a single label, and
  the density lower bound rules out exterior. Summing finitely many
  nonnegative defects gives common scales.
* Positive-area contact saves cost directly by the strict exterior
  inequalities (or the zero diagonal). At zero-area contact the
  two original prices must be bounded below **separately**, as done
  in §5. Slicing on a further subsequence yields negligible seam
  cost, with a gain of order \(s^{n-1}\) against \(O(s^n)\) repair.
  In the one-sided template the correcting fields can be fixed in
  a connected upper half-box with spare exterior. This keeps the
  lower layer unchanged, even when the contacting labels coincide.
  The size of the improvement is required only after the layer
  thickness and the template have been fixed.
* The defect (8) is nonnegative even at internal triangle ties.
  It controls horizontal variation by Cauchy–Schwarz, and counts
  all upward reentries from exterior after projection onto the
  base. The mesoscopic cubes in (9) can be chosen by a slow
  diagonal limit at a typical exterior interface point. Averaging
  on base tiles controls all three errors simultaneously at the
  prescribed smaller scale. The height integral and BV Poincaré
  give \(o(\theta_j^n)\) volume error on good lines; on the other
  lines only the small observation height is charged. Cutoff testing
  of (8) bounds the rescaled **aggregate** perimeter. Thus the limit
  has only horizontal layers, with a positive-thickness top finite
  layer by local one-dimensional finite variation. No exclusion of
  intervening tied coatings is needed.
* Two positive limiting fractions packed a fixed distance apart
  would contradict Euclidean connectedness. For a vanishing tail
  the proof instead uses its entire mass \(u_j\) as the insertion
  scale and its entire price in the savings. Equation (4) preserves
  volumes exactly at this second scale. Distortion is paid only
  inside the replacement box; there is no whole-cluster chart error
  to compare with \(u_j^\alpha\). Slicing before insertion ensures
  trace mismatch tends to zero. The template volumes equal limiting
  main-box volumes plus limiting tail fractions. Absent labels need
  only positive corrections, made in the reserved exterior room;
  the other corrections use the fixed template and fields avoiding
  that room. Connectedness of its complement uses \(n\ge2\).
  This proves the strict gain in physical units even for arbitrarily
  small ratios.
* Necessity is correctly confined to the assertion over the closed
  simplex on Euclidean and compact flat spaces. At an exterior tie,
  with only the tied two finite labels prescribed, the energy is the
  sum of the two weighted single perimeters. Separated small balls
  attain both minima. No conclusion about each individual curved
  manifold or all-positive vectors is inferred.

## Source scope

Checked the contextual statements against Nardulli–Pratelli
[Theorems A, B, 1.1 and Corollary 2.2](https://arxiv.org/pdf/2504.20587v2),
Andrade et al. [Lemma 3.24 and Corollary 3.28](https://arxiv.org/pdf/2203.05034v2),
and Carrión-Álvarez et al.
[Theorem 4.1](https://arxiv.org/pdf/math/0208120). The distinction
between ordinary Riemannian cluster perimeter, pair-dependent metric
costs, and a fixed-ratio flat double-bubble classification is maintained.
The proof does not require a classification of Euclidean minimizers.
No priority finding is made.
