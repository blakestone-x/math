# Independent proof audit: middle-phase topology on the cubic three-torus

**Date:** 2026-12-17. **Verdict:** PASS, conditional on the cited input
theorems. This is an internal mathematical proof review, not formal
verification or external peer review.

**Manuscript:** *One small chamber on the cubic three-torus: the middle
phase has cylinder-lens topology*, exact SHA-256
`8c7eef0b2de6a8505430c39a1039705d5aab814ae8d85f5fa02c42d3982e9f90`.

## What was checked

* **Scope.** The claim is ambient homeomorphism of the labeled partition
  for all sufficiently small third volumes, including middle minimizers
  at coexistence. It does not assert uniqueness or the exact geometry of
  the middle minimizer at positive volume. The connectedness conclusion
  is the small-volume edge case of [Carrión-Álvarez et al., Conjecture 3.2](https://genevieve.walsh.math.tufts.edu/papers/corneliproofs.pdf),
  not the unrestricted conjecture.
* **Inputs and §1.** I checked the pinned statements and relevant proofs
  in [3391](https://github.com/blakestone-x/math/blob/47ce69c60d1189ea7c580b58bce25ffcd34c0f0b/Square-Partitions/cubic-small-volume-edge-two-switches-3391/theorem.md),
  [3387, §5](https://github.com/blakestone-x/math/blob/18b8c91d7aa20c3927e8998bb305bd35645ddfa2/Square-Partitions/cubic-tube-slab-onset-3387/theorem.md),
  and [3382](https://github.com/blakestone-x/math/blob/7a209c53fa87f82d79380a39346fa6d1b8b3869f/Square-Partitions/cubic-three-torus-slab-lens-3382/theorem.md).
  The two-parameter normalized volume map in 3387 has a uniformly
  invertible limiting Jacobian along extracted sequences. The bounded
  second derivatives there apply equally when the second target is
  \(1+k\) instead of 1. With \(r=v^{1/3}\), comparison at \(k=\pm r^2\)
  gives a linear coefficient \(O(r^2)\); subdivision gives the required
  penalty \(O(1/r)\) for a change in small volume, but \(O(1)\) for
  large-label changes at fixed small volume. After rescaling the former
  is uniform. Relabeling a chamber inside a ball to its more extensive
  neighbor saves at least half the chamber's interior perimeter, which
  gives the stated uniform density bound after absorbing the small-ball
  volume penalty.
* **§2.** At the lens scale the cutting-sphere trace error can be made
  \(o(1)\) after extraction by slicing the convergent collar. Lower
  semicontinuity gives the correct sign in (5). The bulk profile changes
  by \(O(r^3)\), negligible against \(r^2\), also when the replacement
  erases the small label. Erasing a finite-volume union rules out a
  second finite label by the strict comparison of the ball and lens
  constants. With the small mass fixed, (5) is the compact comparison
  of [Bronsard–Novack, Definition 2.5](https://arxiv.org/pdf/2401.08063);
  both improper labels may change by arbitrary finite amounts. Their
  Theorem 2.9 applies at equal tensions in dimension three. For two
  radius-\(R\), height-\(R/2\) caps, volume is \(5\pi R^3/12\) and
  area saved by erasure is \(5\pi R^2/4\) after replacing the missing
  disk. Substitution in (5) forces the entire normalized mass into one
  lens. The density estimate excludes even remote vanishing satellites.
* **§3.** I read [Leonardi–Maggi, (1.1), (3.1), Theorems 3.1–3.2](https://arxiv.org/pdf/1505.06709).
  They apply locally to these unbounded clusters: the required inputs
  are common almost-minimality constants, local convergence on every
  ball and the smooth regular faces of the limiting lens. The bounded
  global diffeomorphism theorem is unnecessary. Matching triple points
  have the same density. Equations (3.8)–(3.10) control the whole
  boundary and triple set in a smaller ball, with uniform inverse
  bounds. Thus angular projection has one preimage per angle, not
  multiple strands converging to a single equator. Compactness and
  transverse vertical projection give constant face counts on each
  side of its projected circle. The mean height is continuous across
  the moving footprint and has vanishing Lipschitz norm locally by
  the matching traces and the opposite limiting cap gradients.
  Flattening, radial restoration of the sphere and fiber interpolation
  are continuous in both directions, including where the cap heights
  vanish at the footprint boundary.
* **§4.** The bulk density inequality starts at \(Rr\) with mass at
  least a constant times \(R^3r^3\). This absorbs the \(O(r^2)\)
  error uniformly above that radius when \(R\) is large. At every
  intermediate scale \(s\to0\), \(s/r\to\infty\), the patching
  penalty divided by \(s^2\) is \(O(s+(r/s)^2)=o(1)\). The entire
  two-phase minimizer is a half-space in dimension three, and the
  density bound puts the origin on its boundary. Away from the small
  chamber, local perimeter convergence and indicator derivative
  convergence give small oriented excess; [Cicalese–Leonardi–Maggi,
  Theorem 4.1](https://arxiv.org/pdf/1409.6652) is for sets in
  arbitrary dimension. The three possibilities for a bad radius
  (positive limit, bounded ratio to \(r\), or intermediate scale)
  exhaust the interval. Each contradicts single transverse circle
  convergence. This argument excludes hidden topology between scales
  without needing a common limiting normal at every scale.
* **§5.** Local collars of the transverse intersections give a product
  shell by finite subdivision. The outside normal graph can be cut off
  to a full small graph on the limiting tube without changing the
  partition outside the chosen ball. The divided-sphere gluing does
  not require a predetermined boundary parametrization: any label-
  preserving sphere map extends raywise through the centered convex
  lens by matching its positive continuous radial extent. The resulting
  homeomorphism gives exactly the two cap disks, punctured torus,
  single triple curve and connected chambers claimed.

No material gap was found in these steps. The previously established
profile and single-chamber classifications, infinite lens theorem,
two-phase regularity and entire-minimizer classification are inputs,
not independently reproved here.
