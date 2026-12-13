# Review checklist

This checklist records the obligations used by the two internal reviews in
`review-a.md` and `review-b.md`. Unchecked boxes remain useful for external
review; they do not indicate that the internal reviews were skipped.

## Mathematical reconstruction

- [ ] Verify the normalization from
  \(F_t\cdot F_s=a_t\delta_{ts}\) to pointwise orthonormal maps.
- [ ] Reprove that a single-pair field occupies a real two-plane.
- [ ] Reprove that two distinct single-pair fields have orthogonal
  coefficient planes.
- [ ] Check the highest-shell sum-of-squares lemma and the conclusion that
  at most two of five fields are single-pair in \(\mathbb R^6\).
- [ ] Reprove that an exact two-pair constant-norm field has a
  four-dimensional coefficient space.
- [ ] Reprove that an exact three-pair constant-norm field has a
  six-dimensional coefficient space.
- [ ] Reprove the square-frame obstruction on distinct positive shells.
- [ ] Check the no-sum condition for
  \(\{32,33,441,2466,2467\}\).
- [ ] Independently reconstruct the eight-pair obstruction, including the
  local two-one split and gradient-energy identity.

## Collision lemma

- [ ] Starting only from signed Fourier sums, prove
  \(a_1+b_1=a_2+b_2\) iff
  \(a_1-a_2=b_2-b_1\).
- [ ] Check that unoriented difference keys lose no sign information
  because the signed supports and their difference sets are symmetric.
- [ ] Confirm that disjoint difference sets isolate every cross Gram
  product and force coefficient-space orthogonality.
- [ ] Explicitly test the previously missed collision
  \(p+q=-p+u\).

## Code audit

- [ ] Reimplement the shell enumerator independently.
- [ ] Confirm antipodal-pair counts \(6,24,135,360,84\).
- [ ] Confirm two-support counts \(15,276,9045,64620,3486\).
- [ ] Compare direct sum multiplicities with difference-set intersection.
- [ ] Run the 1,161,405 exhaustive shell-32 comparisons.
- [ ] Independently reproduce all zero clique/survivor counts.
- [ ] Inspect recursion for accidental pruning or reuse of mutable sets.
- [ ] Check that every support assignment required by each multiplicity
  pattern is included.
- [ ] Confirm that nonzero computational candidates would be only necessary,
  not sufficient, evidence for a frame.

## Pattern accounting

- [ ] Verify that fewer than eight pairs contradict the multiwave theorem.
- [ ] Verify that exactly eight forces \((2,2,2,1,1)\).
- [ ] Verify that exactly nine permits only
  \((2,2,2,2,1)\) and \((3,2,2,1,1)\).
- [ ] Verify that exactly ten permits only
  \((4,2,2,1,1)\), \((3,3,2,1,1)\),
  \((3,2,2,2,1)\), and \((2,2,2,2,2)\).
- [ ] Check the exclusion of the last three patterns and that the first is
  separately handled by the four-pair census.
- [ ] Independently regenerate all internally colliding four-line supports:
  \(3,54,2013,11409,393\).
- [ ] Reproduce the three surviving shell-role rows and labeled counts
  \(2016,1008,1008\).
- [ ] Reconstruct the energy-polygon lemma from skew connection
  coefficients.
- [ ] Check \(2466>32+33+441=506\) and its application to the fixed
  four-dimensional complement.

## Integrity and publication gates

- [ ] Preserve the correction history prominently.
- [ ] Distinguish exact enumeration from formal proof and external review.
- [ ] Search current primary literature before an originality claim.
- [ ] Obtain two signed independent referee reports.
- [ ] Do not claim \(M\ge7\); the result is a support lower bound in \(M=6\).
- [ ] Do not publish code or manuscript until the owner authorizes release.
