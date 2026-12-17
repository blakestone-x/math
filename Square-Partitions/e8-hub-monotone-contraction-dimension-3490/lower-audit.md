# Independent audit: monotone contractions of the E8 framework with hub

**December 17, 2026. PASS as scoped.** Reviewed the 15,740-byte
text with SHA-256
`9807f6f0fdfb56df4fd3d64650ee5d319e5f0948fadcf1baa2adcd8d1bac28ed`.
The argument is for nontrivial monotone contractions, including
the labeled hub. It gives a lower bound of fourteen for the
affine dimension, not sharpness, not a signed unit-bar result,
and not a Gaussian perimeter comparison. This is an internal
audit, not external peer review.

## Crosses and starting reduction

* In the integral normalization all shell rows have squared
  norm 16. The three possible absolute-coordinate patterns are
  the axial 4, four 2's, and a 3 with seven 1's. In the last
  case the sign parity is odd by the ordinary-plus-half
  decomposition. Reflecting in the indicated half root has
  scalar product \(-1/2\) in the normalized model and gives
  the signed axis. In the four-2 case the specified reflection
  has product \(1/2\) and gives the 3-and-1 pattern. These
  operations preserve the root set. Each axial supporting
  hyperplane contains exactly the fourteen indicated roots.
* The hub fixes all norms after centering. Seven orthogonal
  nonzero half-differences are perpendicular to a midpoint
  Gram matrix \(J/2+\operatorname{diag}(\delta_i)/2\). The
  rank is \(7+\min(k+1,7)\) for that family of vectors, so
  six changed pairs suffice. If no orthogonality has changed,
  the signed orthonormal-frame argument fixes the entire
  normalized configuration: half-sums saturate the four
  projections, and a one-sign flip forces the two realizations
  of a signed basis axis to be antipodal.
* The four cases for choosing two ordinary anchors cover
  every orthogonal pair. The common-neighbor projection
  subtracts their sum divided by three in both realizations;
  its squared radius is \(2/3\). The prior [27-label sign
  exclusion](https://github.com/blakestone-x/math/blob/67fbc41313c1aa6bdf9339479c3b2940c407eb8d/Square-Partitions/sharp-mixed-gosset-contraction-dimension-3480/theorem.md)
  uses a low-rank hypothesis only to force the at-most-three
  condition at each star. Here that condition is the proposed
  contradiction hypothesis, while the other clauses follow
  in every rank by unchanged midpoint sums and nonnegative
  changes. I reran the prior checker (675 symmetry checks,
  10,935 clauses, 28,741/42,949/50,001 nodes). The transfer
  of its conclusion to at least four changes in a single
  seven-cross is valid: the five unprojected sums all equal
  \(r+w-v\).

## Saturation and global count

The Bessel expansion (1) is in the orthogonal directions
\(M,q_i,D_j\), with no full-span assumption. Its constant
term after completing squares is
\(2(1/4+t/2)^2+(7/2)(1/2-t)^2=1-3t+4t^2\).
For \(t=0\) all error terms vanish and the projection has
full norm, giving (2). For \(t>0\) a vanishing \(t_i\)
costs at least \(2t\) before the factor \(1/2\); three
would exceed \(6t-8t^2\). Thus the claimed row counts
are valid.

A positive-first half root with even tail \(\sigma\) and
an index \(i\) gives exactly the nearest cross with tail
\(\tau\) obtained by flipping that sign. The paired ordinary
root is \(A_i^{-\sigma_i}\). Conversely that cross and
position recover both the even word and the index. All 448
entries are thus used exactly once. Capacity excludes a maximum
four by the two-flip unit contact, and a maximum five forces
every adjacent cross and every row to meet its capacity.
Connectivity by the three shell shapes propagates this
conclusion globally.

At a saturated nearest cross the two unchanged sums have equal
products with \(M\), forcing the two associated \(t\)'s equal.
Thus exactly two or zero shared roots are marked at both ends.
A good half root contributes two unchanged occurrences, both
in good neighboring crosses, and every good neighboring cross
accounts for exactly two. Expanding the sign-flip product gives
\(2v_p\cdot v_{p'}=1-3t'+\sum_{j\in J_0}t'_j\).
Flipping the two unchanged roles therefore preserves goodness.
The five-coordinate projections of the good words have minimum
distance at least three, as both possible parity completions
are available. Disjoint radius-one balls give at most ten good
neighbors.

For fixed constituent \(r\) the 126 orthogonal roots give
degree 32 as stated. More explicitly, if \(P\) is the
antipodal permutation then
\(K=I-P+(A-AP)/2\) and
\(K^{\circ2}=I+P+(A+AP)/4\).
Both are positive semidefinite and \(A\) commutes with \(P\).
This yields the common lower eigenvalue bound \(-4\).
The marked-edge bound is
\(2e_r\ge(36/126)N_r^2-4N_r\).
The mean marked count is 36. Since each good edge contributes
twice, the mean good degree is exactly \(\sum_r e_r/2160\),
at least \(88/7>10\). The contradiction is strict.

As a separate check, generating all integral root rows and
grouping every orthogonal pair by its sum reproduced 2,160
crosses, seven disjoint pairs per cross, 69,120 unoriented
nearest edges, exactly one common constituent per pair on
each such edge, the 448 distinct axial entries and degree
32 at every vertex of every 126-root graph. This check adds
no computational hypothesis beyond the earlier 27-label
exclusion.
