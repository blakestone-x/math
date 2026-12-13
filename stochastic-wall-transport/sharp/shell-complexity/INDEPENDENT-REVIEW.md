# Independent reconstruction and objection review

**Status:** internal review, 13 December 2026. An initial draft overextended
the statement to arbitrary radius sets, where finite attainment and physical
periodic realization need not hold. The released statement is restricted to
the horizontal lattice radii. The reviewer reconstructed
the central estimate, shifted Gram matrix, finite-band analytic inverse and
fixed-budget normalization. No blocking issue was found. There is no
proof-assistant or external review.

## Lower bound

For an exact action minimizer, adding a new squared profile gives a
nonnegative tangent defect, while scaling an active squared profile in both
directions gives zero defect. Subtracting this tangent from the reciprocal
produces exactly

\[
 {1\over a}-{1\over a_*}+{a-a_*\over a_*^2}
 = {(a-a_*)^2\over a a_*^2}.
\]

The exponential interior theorem and half-line Hardy gap control the middle
component defects by the action excess. On a central interval this gives
\(\int|Q-1|\lesssim\sqrt{T(\epsilon+e^{-cT})}\).

At spacing \(d\), the sampled Gram matrix is

\[
G_{ij}=\operatorname{sech}^3((i-j)d/2)\,
Q\!\left(-\log{(s_i+s_j)\over2}\right).
\]

The transform
\(\widehat{\operatorname{sech}^3(\cdot/2)}(\xi)
=\pi(1+4\xi^2)/\cosh(\pi\xi)\)
gives a least eigenvalue at least
\(\pi d^{-1}e^{-\pi^2/d}\). Projecting onto the sampled Gram nullspace
contributes a factor proportional to the number of samples. Averaging the
grid shift uses disjoint cells along every matrix diagonal and requires no
pointwise regularity of the competitor. Choosing
\(d\asymp1/\min\{T,\log(T/\epsilon)\}\) proves the rank lower bound.

## Upper bound

In a fixed logarithmic frequency band, impose finitely many point traces on
\(H^2_0(0,1)\). The clamped estimate near the walls, the mass term far from
them, and Poincare on the middle mesh give a subspace of uniformly bounded
codimension on which the potential form is at most half the reference
energy. The compressed Euler operator consequently has a holomorphic
inverse on a fixed complex disk, uniformly in the band and in \(T\).

Every active solution is recovered from its coordinates in the finite
orthogonal complement. Taylor expansion through degree \(N\), followed by
positive conic Caratheodory elimination, retains \(O(N+1)\) original
profiles per band while preserving energy and the needed mixed moments.
The density error is \(O(2^{-N})\). Since every retained active profile has
zero tangent defect, the exact reciprocal identity improves the resistance
error to \(O(T4^{-N})\); the weaker \(O(T2^{-N})\) estimate already proves
the theorem. There are \(O(T)\) bands.

## Physical normalization and limitations

The scalar budget is \(b=B^2/2\). Scalar vertical coefficients are physical
real orthonormal Fourier coefficients divided by \(\sqrt2\); phase-paired
incompressible modes recover the covariance and cost. A supporting slope of
the convex resistance is \(-e^{-2T}/8\). With \(u=be^{-T}\), the leading
law gives \(T\asymp\log B\) and \(e^TF(b)\asymp T\). Relative flux loss
\(\delta\) therefore means action excess \(O(\delta T)\).

The proof does not lower-bound approximate driver count, optimize constants,
or determine exact finite-budget support. The analytic compression is the
weakest infinite-dimensional step and deserves formal or external review.
